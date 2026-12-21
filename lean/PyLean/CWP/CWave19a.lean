import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:6163-6174` (`getitemdata`). -/
def c_Objects_typeobject_c_getitemdata_L6163_fn : CFunc :=
  { name := "getitemdata"
    pyFile := "Objects/typeobject.c"
    lineStart := 6163
    lineEnd := 6174
    params := ["obj", "raise"]
    body := (.seq (.ifElse (.unop .not (.call "_PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 23))])) (.seq (.ifElse (.var "raise") (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "type '%T' does not have Py_TPFLAGS_ITEMS_AT_END"), (.var "obj")])) .nop) (.ret (.int 0))) .nop) (.ret (.binop .add (.var "obj") (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_basicsize")))) }

def c_Objects_typeobject_c_getitemdata_L6163_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_raise : CVal),
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 23))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = true → (a_raise).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_getitemdata_L6163_fn [a_obj, a_raise] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_getitemdata_L6163_fn [a_obj, a_raise] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 23))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = true → (a_raise).truthy = false → (callCFuncRet c_Objects_typeobject_c_getitemdata_L6163_fn [a_obj, a_raise] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 23))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_getitemdata_L6163_fn [a_obj, a_raise] h = (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 23))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 23))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).1 "tp_basicsize"))))

theorem c_Objects_typeobject_c_getitemdata_L6163_thm : c_Objects_typeobject_c_getitemdata_L6163_spec := by unfold c_Objects_typeobject_c_getitemdata_L6163_spec c_Objects_typeobject_c_getitemdata_L6163_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:6248-6261` (`is_dunder_name`). -/
def c_Objects_typeobject_c_is_dunder_name_L6248_fn : CFunc :=
  { name := "is_dunder_name"
    pyFile := "Objects/typeobject.c"
    lineStart := 6248
    lineEnd := 6261
    params := ["name"]
    body := (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "name")]) (.seq (.assignLocal "kind" (.field (.field (.var "name") "state") "kind")) (.seq (.ifElse (.binop .and (.binop .gt (.var "length") (.int 4)) (.binop .eq (.var "kind") (.int 1))) (.seq (.callAssign "characters" "_PyUnicode_DATA" [(.var "name")]) (.ret (.binop .and (.binop .and (.binop .eq (.index (.var "characters") (.binop .sub (.var "length") (.int 2))) (.int 95)) (.binop .eq (.index (.var "characters") (.binop .sub (.var "length") (.int 1))) (.int 95))) (.binop .and (.binop .eq (.index (.var "characters") (.int 0)) (.int 95)) (.binop .eq (.index (.var "characters") (.int 1)) (.int 95)))))) .nop) (.ret (.int 0))))) }

def c_Objects_typeobject_c_is_dunder_name_L6248_spec : Prop :=
  ∀ (h : CHeap) (o_name : Nat),
    (((evalBinOp .and (evalBinOp .gt (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).1 (CVal.int 4)) (evalBinOp .eq (fieldVal (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2 ((defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2.fields o_name "state") "kind") (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_is_dunder_name_L6248_fn [(CVal.ptr o_name)] h).fields = ((defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_name)] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_is_dunder_name_L6248_fn [(CVal.ptr o_name)] h).exc = ((defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_name)] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2).2).exc)) ∧
    (((evalBinOp .and (evalBinOp .gt (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).1 (CVal.int 4)) (evalBinOp .eq (fieldVal (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2 ((defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_name)] h).2.fields o_name "state") "kind") (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_is_dunder_name_L6248_fn [(CVal.ptr o_name)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_is_dunder_name_L6248_thm : c_Objects_typeobject_c_is_dunder_name_L6248_spec := by unfold c_Objects_typeobject_c_is_dunder_name_L6248_spec c_Objects_typeobject_c_is_dunder_name_L6248_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:6332-6343` (`_PyType_LookupRefAndVersion`). -/
def c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn : CFunc :=
  { name := "_PyType_LookupRefAndVersion"
    pyFile := "Objects/typeobject.c"
    lineStart := 6332
    lineEnd := 6343
    params := ["type", "name", "version"]
    body := (.seq (.callAssign "ver" "_PyType_LookupStackRefAndVersion" [(.var "type"), (.var "name"), (.unop .addr (.var "out"))]) (.seq (.ifElse (.var "version") (.exprStmt (.var "ver")) .nop) (.seq (.ifElse (.binop .eq (.field (.var "out") "bits") (.int 1)) (.ret (.int 0)) .nop) (.ret (.call "PyStackRef_AsPyObjectSteal" [(.var "out")]))))) }

def c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_version : CVal),
    ((a_version).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2 CVal.null "bits") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn [a_type, a_name, a_version] h = (CVal.int 0))) ∧
    ((a_version).truthy = true → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2 CVal.null "bits") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn [a_type, a_name, a_version] h = (defaultCEnv "PyStackRef_AsPyObjectSteal" [CVal.null] (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    ((a_version).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2 CVal.null "bits") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn [a_type, a_name, a_version] h = (CVal.int 0))) ∧
    ((a_version).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2 CVal.null "bits") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn [a_type, a_name, a_version] h = (defaultCEnv "PyStackRef_AsPyObjectSteal" [CVal.null] (defaultCEnv "_PyType_LookupStackRefAndVersion" [a_type, a_name, (evalUnOp .addr CVal.null)] h).2).1))

theorem c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_thm : c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_spec := by unfold c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_spec c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:6501-6510` (`_PyType_SetFlags`). -/
def c_Objects_typeobject_c__PyType_SetFlags_L6501_fn : CFunc :=
  { name := "_PyType_SetFlags"
    pyFile := "Objects/typeobject.c"
    lineStart := 6501
    lineEnd := 6510
    params := ["self", "mask", "flags"]
    body := (.seq (.assignLocal "new_flags" (.binop .bor (.binop .band (.field (.var "self") "tp_flags") (.unop .bnot (.var "mask"))) (.var "flags"))) (.ifElse (.binop .ne (.var "new_flags") (.field (.var "self") "tp_flags")) (.assignField (.var "self") "tp_flags" (.binop .bor (.binop .band (.field (.var "self") "tp_flags") (.unop .bnot (.var "mask"))) (.var "flags"))) .nop)) }

def c_Objects_typeobject_c__PyType_SetFlags_L6501_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_mask : CVal) (a_flags : CVal),
    (((evalBinOp .ne (evalBinOp .bor (evalBinOp .band (h.fields o_self "tp_flags") (evalUnOp .bnot a_mask)) a_flags) (h.fields o_self "tp_flags"))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyType_SetFlags_L6501_fn [(CVal.ptr o_self), a_mask, a_flags] h).fields o_self "tp_flags" = (evalBinOp .bor (evalBinOp .band (h.fields o_self "tp_flags") (evalUnOp .bnot a_mask)) a_flags) ∧ (∀ f' : String, f' ≠ "tp_flags" → (callCFuncHeap c_Objects_typeobject_c__PyType_SetFlags_L6501_fn [(CVal.ptr o_self), a_mask, a_flags] h).fields o_self f' = h.fields o_self f'))) ∧
    (((evalBinOp .ne (evalBinOp .bor (evalBinOp .band (h.fields o_self "tp_flags") (evalUnOp .bnot a_mask)) a_flags) (h.fields o_self "tp_flags"))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c__PyType_SetFlags_L6501_fn [(CVal.ptr o_self), a_mask, a_flags] h) = h))

theorem c_Objects_typeobject_c__PyType_SetFlags_L6501_thm : c_Objects_typeobject_c__PyType_SetFlags_L6501_spec := by unfold c_Objects_typeobject_c__PyType_SetFlags_L6501_spec c_Objects_typeobject_c__PyType_SetFlags_L6501_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:6743-6772` (`type_update_dict`). -/
def c_Objects_typeobject_c_type_update_dict_L6743_fn : CFunc :=
  { name := "type_update_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 6743
    lineEnd := 6772
    params := ["type", "dict", "name", "value", "old_value"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyDict_GetItemRef_Unicode_LockHeld" [(.var "dict"), (.var "name"), (.var "old_value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "type_modified_unlocked" [(.var "type")])) (.seq (.ifElse (.binop .lt (.call "_PyDict_SetItem_LockHeld" [(.var "dict"), (.var "name"), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "type object '%.50s' has no attribute '%U'"), (.field (.var "type") "tp_name"), (.var "name")])) (.seq (.exprStmt (.call "_PyObject_SetAttributeErrorContext" [(.var "type"), (.var "name")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_update_dict_L6743_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_dict : CVal) (a_name : CVal) (a_value : CVal) (a_old_value : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_dict, a_name, a_old_value] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_update_dict_L6743_fn [(CVal.ptr o_type), a_dict, a_name, a_value, a_old_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_dict, a_name, a_old_value] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyDict_SetItem_LockHeld" [a_dict, a_name, a_value] (defaultCEnv "type_modified_unlocked" [(CVal.ptr o_type)] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_dict, a_name, a_old_value] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_update_dict_L6743_fn [(CVal.ptr o_type), a_dict, a_name, a_value, a_old_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_update_dict_L6743_fn [(CVal.ptr o_type), a_dict, a_name, a_value, a_old_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_dict, a_name, a_old_value] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyDict_SetItem_LockHeld" [a_dict, a_name, a_value] (defaultCEnv "type_modified_unlocked" [(CVal.ptr o_type)] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_dict, a_name, a_old_value] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_update_dict_L6743_fn [(CVal.ptr o_type), a_dict, a_name, a_value, a_old_value] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_update_dict_L6743_thm : c_Objects_typeobject_c_type_update_dict_L6743_spec := by unfold c_Objects_typeobject_c_type_update_dict_L6743_spec c_Objects_typeobject_c_type_update_dict_L6743_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:7633-7641` (`compatible_with_tp_base`). -/
def c_Objects_typeobject_c_compatible_with_tp_base_L7633_fn : CFunc :=
  { name := "compatible_with_tp_base"
    pyFile := "Objects/typeobject.c"
    lineStart := 7633
    lineEnd := 7641
    params := ["child"]
    body := (.seq (.assignLocal "parent" (.field (.var "child") "tp_base")) (.ret (.binop .and (.binop .and (.binop .and (.binop .ne (.var "parent") (.int 0)) (.binop .eq (.field (.var "child") "tp_basicsize") (.field (.var "parent") "tp_basicsize"))) (.binop .eq (.field (.var "child") "tp_itemsize") (.field (.var "parent") "tp_itemsize"))) (.binop .or (.binop .eq (.field (.var "child") "tp_dealloc") (.var "subtype_dealloc")) (.binop .eq (.field (.var "child") "tp_dealloc") (.field (.var "parent") "tp_dealloc")))))) }

def c_Objects_typeobject_c_compatible_with_tp_base_L7633_spec : Prop :=
  ∀ (h : CHeap) (o_child : Nat),
    callCFuncRet c_Objects_typeobject_c_compatible_with_tp_base_L7633_fn [(CVal.ptr o_child)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (h.fields o_child "tp_base") (CVal.int 0)) (evalBinOp .eq (h.fields o_child "tp_basicsize") (fieldVal h (h.fields o_child "tp_base") "tp_basicsize"))) (evalBinOp .eq (h.fields o_child "tp_itemsize") (fieldVal h (h.fields o_child "tp_base") "tp_itemsize"))) (evalBinOp .or (evalBinOp .eq (h.fields o_child "tp_dealloc") CVal.null) (evalBinOp .eq (h.fields o_child "tp_dealloc") (fieldVal h (h.fields o_child "tp_base") "tp_dealloc"))))

theorem c_Objects_typeobject_c_compatible_with_tp_base_L7633_thm : c_Objects_typeobject_c_compatible_with_tp_base_L7633_spec := by unfold c_Objects_typeobject_c_compatible_with_tp_base_L7633_spec c_Objects_typeobject_c_compatible_with_tp_base_L7633_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:8522-8537` (`object___sizeof___impl`). -/
def c_Objects_typeobject_c_object___sizeof___impl_L8522_fn : CFunc :=
  { name := "object___sizeof___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 8522
    lineEnd := 8537
    params := ["self"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "isize" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_itemsize")) (.seq (.ifElse (.binop .gt (.var "isize") (.int 0)) (.assignLocal "res" (.binop .mul (.field (.var "self") "ob_size") (.var "isize"))) .nop) (.seq (.assignLocal "res" (.binop .add (.var "res") (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_basicsize"))) (.ret (.call "PyLong_FromSsize_t" [(.var "res")])))))) }

def c_Objects_typeobject_c_object___sizeof___impl_L8522_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .gt (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1 "tp_itemsize") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object___sizeof___impl_L8522_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .add (evalBinOp .mul ((defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2.fields o_self "ob_size") (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1 "tp_itemsize")) (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).1 "tp_basicsize"))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2).1)) ∧
    (((evalBinOp .gt (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1 "tp_itemsize") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_object___sizeof___impl_L8522_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .add (CVal.int 0) (fieldVal (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2 (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).1 "tp_basicsize"))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2).1))

theorem c_Objects_typeobject_c_object___sizeof___impl_L8522_thm : c_Objects_typeobject_c_object___sizeof___impl_L8522_spec := by unfold c_Objects_typeobject_c_object___sizeof___impl_L8522_spec c_Objects_typeobject_c_object___sizeof___impl_L8522_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9079-9105` (`type_ready_pre_checks`). -/
def c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn : CFunc :=
  { name := "type_ready_pre_checks"
    pyFile := "Objects/typeobject.c"
    lineStart := 9079
    lineEnd := 9105
    params := ["type"]
    body := (.seq (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 17))) .nop .nop) (.seq (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 11))) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "type") "tp_name") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "Type does not define the tp_name field.")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_ready_pre_checks_L9079_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = true → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = true → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = true → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = true → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = true → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = false → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = true → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = false → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = true → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = true → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = false → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 17)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 11)))).truthy = false → ((evalBinOp .eq (h.fields o_type "tp_name") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn [(CVal.ptr o_type)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_ready_pre_checks_L9079_thm : c_Objects_typeobject_c_type_ready_pre_checks_L9079_spec := by unfold c_Objects_typeobject_c_type_ready_pre_checks_L9079_spec c_Objects_typeobject_c_type_ready_pre_checks_L9079_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9370-9374` (`inherit_patma_flags`). -/
def c_Objects_typeobject_c_inherit_patma_flags_L9370_fn : CFunc :=
  { name := "inherit_patma_flags"
    pyFile := "Objects/typeobject.c"
    lineStart := 9370
    lineEnd := 9374
    params := ["type", "base"]
    body := (.ifElse (.binop .eq (.binop .band (.field (.var "type") "tp_flags") (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6)))) (.int 0)) (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .band (.field (.var "base") "tp_flags") (.binop .bor (.binop .shl (.int 1) (.int 5)) (.binop .shl (.int 1) (.int 6))))])) .nop) }

def c_Objects_typeobject_c_inherit_patma_flags_L9370_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (o_base : Nat),
    (((evalBinOp .eq (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 5)) (evalBinOp .shl (CVal.int 1) (CVal.int 6)))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_inherit_patma_flags_L9370_fn [(CVal.ptr o_type), (CVal.ptr o_base)] h).fields = ((defaultCEnv "type_add_flags" [(CVal.ptr o_type), (evalBinOp .band (h.fields o_base "tp_flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 5)) (evalBinOp .shl (CVal.int 1) (CVal.int 6))))] h).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_inherit_patma_flags_L9370_fn [(CVal.ptr o_type), (CVal.ptr o_base)] h).exc = ((defaultCEnv "type_add_flags" [(CVal.ptr o_type), (evalBinOp .band (h.fields o_base "tp_flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 5)) (evalBinOp .shl (CVal.int 1) (CVal.int 6))))] h).2).exc)) ∧
    (((evalBinOp .eq (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 5)) (evalBinOp .shl (CVal.int 1) (CVal.int 6)))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_inherit_patma_flags_L9370_fn [(CVal.ptr o_type), (CVal.ptr o_base)] h) = h))

theorem c_Objects_typeobject_c_inherit_patma_flags_L9370_thm : c_Objects_typeobject_c_inherit_patma_flags_L9370_spec := by unfold c_Objects_typeobject_c_inherit_patma_flags_L9370_spec c_Objects_typeobject_c_inherit_patma_flags_L9370_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9549-9580` (`type_ready_post_checks`). -/
def c_Objects_typeobject_c_type_ready_post_checks_L9549_fn : CFunc :=
  { name := "type_ready_post_checks"
    pyFile := "Objects/typeobject.c"
    lineStart := 9549
    lineEnd := 9580
    params := ["type"]
    body := (.seq (.ifElse (.binop .and (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 14))) (.binop .eq (.field (.var "type") "tp_traverse") (.int 0))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "type %s has the Py_TPFLAGS_HAVE_GC flag but has no traverse function"), (.field (.var "type") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 4))) (.ifElse (.binop .ne (.field (.var "type") "tp_dictoffset") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "type %s has the Py_TPFLAGS_MANAGED_DICT flag but tp_dictoffset is set to incompa"), (.field (.var "type") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .lt (.field (.var "type") "tp_dictoffset") (.opaque "sizeof_PyObject" [])) (.ifElse (.binop .le (.binop .add (.field (.var "type") "tp_dictoffset") (.field (.var "type") "tp_basicsize")) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "type %s has a tp_dictoffset that is too small"), (.field (.var "type") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) .nop)) (.ret (.int 0)))) }

def c_Objects_typeobject_c_type_ready_post_checks_L9549_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = true → ((evalBinOp .ne (h.fields o_type "tp_dictoffset") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = true → ((evalBinOp .ne (h.fields o_type "tp_dictoffset") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → ((evalBinOp .lt (h.fields o_type "tp_dictoffset") (CVal.opaque "sizeof_PyObject" []))).truthy = true → ((evalBinOp .le (evalBinOp .add (h.fields o_type "tp_dictoffset") (h.fields o_type "tp_basicsize")) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → ((evalBinOp .lt (h.fields o_type "tp_dictoffset") (CVal.opaque "sizeof_PyObject" []))).truthy = true → ((evalBinOp .le (evalBinOp .add (h.fields o_type "tp_dictoffset") (h.fields o_type "tp_basicsize")) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 14))) (evalBinOp .eq (h.fields o_type "tp_traverse") (CVal.int 0)))).truthy = false → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4)))).truthy = false → ((evalBinOp .lt (h.fields o_type "tp_dictoffset") (CVal.opaque "sizeof_PyObject" []))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_post_checks_L9549_fn [(CVal.ptr o_type)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_ready_post_checks_L9549_thm : c_Objects_typeobject_c_type_ready_post_checks_L9549_spec := by unfold c_Objects_typeobject_c_type_ready_post_checks_L9549_spec c_Objects_typeobject_c_type_ready_post_checks_L9549_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9671-9708` (`type_ready_publish`). -/
def c_Objects_typeobject_c_type_ready_publish_L9671_fn : CFunc :=
  { name := "type_ready_publish"
    pyFile := "Objects/typeobject.c"
    lineStart := 9671
    lineEnd := 9708
    params := ["type", "fix_slots"]
    body := (.seq (.callAssign "res" "type_ready" [(.var "type"), (.int 1), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "fix_slots") (.exprStmt (.call "fixup_slot_dispatchers" [(.var "type")])) .nop) (.seq (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .shl (.int 1) (.int 12))])) (.seq (.callAssign "res" "type_ready_add_subclasses" [(.var "type")]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) .nop)))))) .nop) (.ret (.var "res")))) }

def c_Objects_typeobject_c_type_ready_publish_L9671_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_fix_slots : CVal),
    (((evalBinOp .eq (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (a_fix_slots).truthy = true → ((evalBinOp .eq (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "fixup_slot_dispatchers" [a_type] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_publish_L9671_fn [a_type, a_fix_slots] h = (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "fixup_slot_dispatchers" [a_type] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (a_fix_slots).truthy = true → ((evalBinOp .eq (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "fixup_slot_dispatchers" [a_type] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_publish_L9671_fn [a_type, a_fix_slots] h = (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "fixup_slot_dispatchers" [a_type] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (a_fix_slots).truthy = false → ((evalBinOp .eq (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_publish_L9671_fn [a_type, a_fix_slots] h = (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (a_fix_slots).truthy = false → ((evalBinOp .eq (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_publish_L9671_fn [a_type, a_fix_slots] h = (defaultCEnv "type_ready_add_subclasses" [a_type] (defaultCEnv "type_add_flags" [a_type, (evalBinOp .shl (CVal.int 1) (CVal.int 12))] (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_publish_L9671_fn [a_type, a_fix_slots] h = (defaultCEnv "type_ready" [a_type, (CVal.int 1), (CVal.int 0)] h).1))

theorem c_Objects_typeobject_c_type_ready_publish_L9671_thm : c_Objects_typeobject_c_type_ready_publish_L9671_spec := by unfold c_Objects_typeobject_c_type_ready_publish_L9671_spec c_Objects_typeobject_c_type_ready_publish_L9671_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9912-9925` (`check_num_args`). -/
def c_Objects_typeobject_c_check_num_args_L9912_fn : CFunc :=
  { name := "check_num_args"
    pyFile := "Objects/typeobject.c"
    lineStart := 9912
    lineEnd := 9925
    params := ["ob", "n"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "ob"), (.unop .addr (.var "PyTuple_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyArg_UnpackTuple() argument list is not a tuple")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "n") (.call "PyTuple_GET_SIZE" [(.var "ob")])) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected %d argument%s, got %zd"), (.var "n"), (.ite (.binop .eq (.var "n") (.int 1)) (.str "") (.str "s")), (.call "PyTuple_GET_SIZE" [(.var "ob")])])) (.ret (.int 0))))) }

def c_Objects_typeobject_c_check_num_args_L9912_spec : Prop :=
  ∀ (h : CHeap) (a_ob : CVal) (a_n : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_check_num_args_L9912_fn [a_ob, a_n] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_num_args_L9912_fn [a_ob, a_n] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .eq a_n (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_check_num_args_L9912_fn [a_ob, a_n] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .eq a_n (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_check_num_args_L9912_fn [a_ob, a_n] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_num_args_L9912_fn [a_ob, a_n] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_check_num_args_L9912_thm : c_Objects_typeobject_c_check_num_args_L9912_spec := by unfold c_Objects_typeobject_c_check_num_args_L9912_spec c_Objects_typeobject_c_check_num_args_L9912_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:97-101` (`types_world_is_stopped`). -/
def c_Objects_typeobject_c_types_world_is_stopped_L97_fn : CFunc :=
  { name := "types_world_is_stopped"
    pyFile := "Objects/typeobject.c"
    lineStart := 97
    lineEnd := 101
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.field (.field (.var "interp") "stoptheworld") "world_stopped"))) }

def c_Objects_typeobject_c_types_world_is_stopped_L97_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_typeobject_c_types_world_is_stopped_L97_fn [] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "stoptheworld") "world_stopped")

theorem c_Objects_typeobject_c_types_world_is_stopped_L97_thm : c_Objects_typeobject_c_types_world_is_stopped_L97_spec := by unfold c_Objects_typeobject_c_types_world_is_stopped_L97_spec c_Objects_typeobject_c_types_world_is_stopped_L97_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:182-197` (`type_lock_allow_release`). -/
def c_Objects_typeobject_c_type_lock_allow_release_L182_fn : CFunc :=
  { name := "type_lock_allow_release"
    pyFile := "Objects/typeobject.c"
    lineStart := 182
    lineEnd := 197
    params := ["pinned"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "tag" (.field (.var "tstate") "critical_section")) (.seq (.assignLocal "c" (.binop .band (.var "tag") (.unop .bnot (.int 3)))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "c") "_cs_mutex" (.field (.var "pinned") "mutex1")) (.ifElse (.binop .ne (.binop .band (.var "tag") (.int 2)) (.int 0)) (.seq (.assignLocal "c2" (.var "c")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "c2") "_cs_mutex2" (.field (.var "pinned") "mutex2")))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))))) }

def c_Objects_typeobject_c_type_lock_allow_release_L182_spec : Prop :=
  ∀ (h : CHeap) (o_pinned : Nat),
    (((evalBinOp .ne (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (CVal.int 2)) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_lock_allow_release_L182_fn [(CVal.ptr o_pinned)] h).fields = ((setFieldVal (setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1")) (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex2" ((setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1")).fields o_pinned "mutex2"))).fields ∧ (callCFuncHeap c_Objects_typeobject_c_type_lock_allow_release_L182_fn [(CVal.ptr o_pinned)] h).exc = ((setFieldVal (setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1")) (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex2" ((setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1")).fields o_pinned "mutex2"))).exc)) ∧
    (((evalBinOp .ne (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (CVal.int 2)) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_type_lock_allow_release_L182_fn [(CVal.ptr o_pinned)] h).fields = ((setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1"))).fields ∧ (callCFuncHeap c_Objects_typeobject_c_type_lock_allow_release_L182_fn [(CVal.ptr o_pinned)] h).exc = ((setFieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "critical_section") (evalUnOp .bnot (CVal.int 3))) "_cs_mutex" ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_pinned "mutex1"))).exc))

theorem c_Objects_typeobject_c_type_lock_allow_release_L182_thm : c_Objects_typeobject_c_type_lock_allow_release_L182_spec := by unfold c_Objects_typeobject_c_type_lock_allow_release_L182_spec c_Objects_typeobject_c_type_lock_allow_release_L182_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:961-979` (`signature_from_flags`). -/
def c_Objects_typeobject_c_signature_from_flags_L961_fn : CFunc :=
  { name := "signature_from_flags"
    pyFile := "Objects/typeobject.c"
    lineStart := 961
    lineEnd := 979
    params := ["flags"]
    body := (.switch (.binop .band (.var "flags") (.unop .bnot (.int 64))) [(4, (.ret (.str "($self, /)"))), (8, (.ret (.str "($self, object, /)")))] (.ret (.int 0))) }

def c_Objects_typeobject_c_signature_from_flags_L961_spec : Prop :=
  ∀ (h : CHeap) (a_flags : CVal),
    ((evalBinOp .band a_flags (evalUnOp .bnot (CVal.int 64))) = CVal.int 4 → (callCFuncRet c_Objects_typeobject_c_signature_from_flags_L961_fn [a_flags] h = (CVal.str "($self, /)"))) ∧
    ((evalBinOp .band a_flags (evalUnOp .bnot (CVal.int 64))) = CVal.int 8 → (callCFuncRet c_Objects_typeobject_c_signature_from_flags_L961_fn [a_flags] h = (CVal.str "($self, object, /)"))) ∧
    ((∀ k ∈ [4, 8], (evalBinOp .band a_flags (evalUnOp .bnot (CVal.int 64))) ≠ CVal.int k) → (callCFuncRet c_Objects_typeobject_c_signature_from_flags_L961_fn [a_flags] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_signature_from_flags_L961_thm : c_Objects_typeobject_c_signature_from_flags_L961_spec := by unfold c_Objects_typeobject_c_signature_from_flags_L961_spec c_Objects_typeobject_c_signature_from_flags_L961_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:1107-1118` (`validate_watcher_id`). -/
def c_Objects_typeobject_c_validate_watcher_id_L1107_fn : CFunc :=
  { name := "validate_watcher_id"
    pyFile := "Objects/typeobject.c"
    lineStart := 1107
    lineEnd := 1118
    params := ["interp", "watcher_id"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "watcher_id") (.int 0)) (.binop .ge (.var "watcher_id") (.int 8))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid type watcher ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "type_watchers") (.var "watcher_id"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "No type watcher set for ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Objects_typeobject_c_validate_watcher_id_L1107_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (i_watcher_id : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_validate_watcher_id_L1107_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_validate_watcher_id_L1107_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal h (h.fields o_interp "type_watchers") (CVal.int i_watcher_id)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_validate_watcher_id_L1107_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_validate_watcher_id_L1107_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal h (h.fields o_interp "type_watchers") (CVal.int i_watcher_id)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_validate_watcher_id_L1107_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_validate_watcher_id_L1107_thm : c_Objects_typeobject_c_validate_watcher_id_L1107_spec := by unfold c_Objects_typeobject_c_validate_watcher_id_L1107_spec c_Objects_typeobject_c_validate_watcher_id_L1107_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:1121-1129` (`PyType_ClearWatcher`). -/
def c_Objects_typeobject_c_PyType_ClearWatcher_L1121_fn : CFunc :=
  { name := "PyType_ClearWatcher"
    pyFile := "Objects/typeobject.c"
    lineStart := 1121
    lineEnd := 1129
    params := ["watcher_id"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .lt (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignIndex (.field (.var "interp") "type_watchers") (.var "watcher_id") (.int 0)) (.ret (.int 0))))) }

def c_Objects_typeobject_c_PyType_ClearWatcher_L1121_spec : Prop :=
  ∀ (h : CHeap) (i_watcher_id : Int),
    (((evalBinOp .lt (defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_watcher_id)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_ClearWatcher_L1121_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_watcher_id)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_ClearWatcher_L1121_fn [(CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_PyType_ClearWatcher_L1121_thm : c_Objects_typeobject_c_PyType_ClearWatcher_L1121_spec := by unfold c_Objects_typeobject_c_PyType_ClearWatcher_L1121_spec c_Objects_typeobject_c_PyType_ClearWatcher_L1121_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:3876-3886` (`slot_update_new_chunk`). -/
def c_Objects_typeobject_c_slot_update_new_chunk_L3876_fn : CFunc :=
  { name := "slot_update_new_chunk"
    pyFile := "Objects/typeobject.c"
    lineStart := 3876
    lineEnd := 3886
    params := []
    body := (.seq (.callAssign "chunk" "PyMem_Malloc" [(.opaque "sizeof_slot_update_chunk_t" [])]) (.seq (.ifElse (.binop .eq (.var "chunk") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "chunk") "prev" (.int 0)) (.seq (.assignField (.var "chunk") "n" (.int 0)) (.ret (.var "chunk")))))) }

def c_Objects_typeobject_c_slot_update_new_chunk_L3876_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_slot_update_chunk_t" [])] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_slot_update_new_chunk_L3876_fn [] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_slot_update_new_chunk_L3876_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_slot_update_chunk_t" [])] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_update_new_chunk_L3876_fn [] h = (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_slot_update_chunk_t" [])] h).1))

theorem c_Objects_typeobject_c_slot_update_new_chunk_L3876_thm : c_Objects_typeobject_c_slot_update_new_chunk_L3876_spec := by unfold c_Objects_typeobject_c_slot_update_new_chunk_L3876_spec c_Objects_typeobject_c_slot_update_new_chunk_L3876_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:3942-3973` (`apply_type_slot_updates`). -/
def c_Objects_typeobject_c_apply_type_slot_updates_L3942_fn : CFunc :=
  { name := "apply_type_slot_updates"
    pyFile := "Objects/typeobject.c"
    lineStart := 3942
    lineEnd := 3973
    params := ["updates"]
    body := (.seq (.exprStmt (.call "type_lock_prevent_release" [(.unop .addr (.var "pinned"))])) (.seq (.exprStmt (.call "types_stop_world" [])) (.seq (.exprStmt (.call "apply_slot_updates" [(.var "updates")])) (.seq (.exprStmt (.call "types_start_world" [])) (.exprStmt (.call "type_lock_allow_release" [(.unop .addr (.var "pinned"))])))))) }

def c_Objects_typeobject_c_apply_type_slot_updates_L3942_spec : Prop :=
  ∀ (h : CHeap) (a_updates : CVal),
    (callCFuncHeap c_Objects_typeobject_c_apply_type_slot_updates_L3942_fn [a_updates] h).fields = ((defaultCEnv "type_lock_allow_release" [(evalUnOp .addr CVal.null)] (defaultCEnv "types_start_world" [] (defaultCEnv "apply_slot_updates" [a_updates] (defaultCEnv "types_stop_world" [] (defaultCEnv "type_lock_prevent_release" [(evalUnOp .addr CVal.null)] h).2).2).2).2).2).fields ∧
    (callCFuncHeap c_Objects_typeobject_c_apply_type_slot_updates_L3942_fn [a_updates] h).exc = ((defaultCEnv "type_lock_allow_release" [(evalUnOp .addr CVal.null)] (defaultCEnv "types_start_world" [] (defaultCEnv "apply_slot_updates" [a_updates] (defaultCEnv "types_stop_world" [] (defaultCEnv "type_lock_prevent_release" [(evalUnOp .addr CVal.null)] h).2).2).2).2).2).exc

theorem c_Objects_typeobject_c_apply_type_slot_updates_L3942_thm : c_Objects_typeobject_c_apply_type_slot_updates_L3942_spec := by unfold c_Objects_typeobject_c_apply_type_slot_updates_L3942_spec c_Objects_typeobject_c_apply_type_slot_updates_L3942_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:4109-4144` (`subtype_getweakref`). -/
def c_Objects_typeobject_c_subtype_getweakref_L4109_fn : CFunc :=
  { name := "subtype_getweakref"
    pyFile := "Objects/typeobject.c"
    lineStart := 4109
    lineEnd := 4144
    params := ["obj", "context"]
    body := (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.field (.var "type") "tp_weaklistoffset") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "This object has no __weakref__")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "weaklistptr" (.binop .add (.var "obj") (.field (.var "type") "tp_weaklistoffset"))) (.seq (.ifElse (.binop .eq (.unop .deref (.var "weaklistptr")) (.int 0)) (.callAssign "result" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.ifElse (.call "_Py_TryIncref" [(.unop .deref (.var "weaklistptr"))]) (.assignLocal "result" (.unop .deref (.var "weaklistptr"))) (.callAssign "result" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]))) (.ret (.var "result")))))) }

def c_Objects_typeobject_c_subtype_getweakref_L4109_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_context : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_subtype_getweakref_L4109_fn [a_obj, a_context] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_subtype_getweakref_L4109_fn [a_obj, a_context] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_getweakref_L4109_fn [a_obj, a_context] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset"))) (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_TryIncref" [(evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset")))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c_subtype_getweakref_L4109_fn [a_obj, a_context] h = (evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset"))))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset"))) (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_TryIncref" [(evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset")))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c_subtype_getweakref_L4109_fn [a_obj, a_context] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "_Py_TryIncref" [(evalUnOp .deref (evalBinOp .add a_obj (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_weaklistoffset")))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).1))

theorem c_Objects_typeobject_c_subtype_getweakref_L4109_thm : c_Objects_typeobject_c_subtype_getweakref_L4109_spec := by unfold c_Objects_typeobject_c_subtype_getweakref_L4109_spec c_Objects_typeobject_c_subtype_getweakref_L4109_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:4158-4172` (`valid_identifier`). -/
def c_Objects_typeobject_c_valid_identifier_L4158_fn : CFunc :=
  { name := "valid_identifier"
    pyFile := "Objects/typeobject.c"
    lineStart := 4158
    lineEnd := 4172
    params := ["s"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "s")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "__slots__ items must be strings, not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyUnicode_IsIdentifier" [(.var "s")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__slots__ must be identifiers")])) (.ret (.int 0))) .nop) (.ret (.int 1)))) }

def c_Objects_typeobject_c_valid_identifier_L4158_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_valid_identifier_L4158_fn [a_s] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_valid_identifier_L4158_fn [a_s] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_IsIdentifier" [a_s] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).2).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_valid_identifier_L4158_fn [a_s] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_valid_identifier_L4158_fn [a_s] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_IsIdentifier" [a_s] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_valid_identifier_L4158_fn [a_s] h = (CVal.int 1)))

theorem c_Objects_typeobject_c_valid_identifier_L4158_thm : c_Objects_typeobject_c_valid_identifier_L4158_spec := by unfold c_Objects_typeobject_c_valid_identifier_L4158_spec c_Objects_typeobject_c_valid_identifier_L4158_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:4684-4707` (`type_add_common_descriptor`). -/
def c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn : CFunc :=
  { name := "type_add_common_descriptor"
    pyFile := "Objects/typeobject.c"
    lineStart := 4684
    lineEnd := 4707
    params := ["interp", "cache", "getset_def", "dict"]
    body := (.seq (.assignLocal "descr" (.unop .deref (.var "cache"))) (.seq (.ifElse (.unop .not (.var "descr")) (.seq (.callAssign "descr" "PyDescr_NewGetSet" [(.unop .addr (.var "PyBaseObject_Type")), (.var "getset_def")]) (.exprStmt (.var "descr"))) .nop) (.seq (.ifElse (.unop .not (.var "descr")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetDefaultRef" [(.var "dict"), (.field (.var "descr") "d_name"), (.var "descr"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_add_common_descriptor_L4684_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_cache : CVal) (a_getset_def : CVal) (a_dict : CVal),
    (((evalUnOp .not (evalUnOp .deref a_cache))).truthy = true → ((evalUnOp .not (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn [a_interp, a_cache, a_getset_def, a_dict] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalUnOp .deref a_cache))).truthy = true → ((evalUnOp .not (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetDefaultRef" [a_dict, (fieldVal (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).2 (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1 "d_name"), (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1, (CVal.int 0)] (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn [a_interp, a_cache, a_getset_def, a_dict] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalUnOp .deref a_cache))).truthy = true → ((evalUnOp .not (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetDefaultRef" [a_dict, (fieldVal (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).2 (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1 "d_name"), (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).1, (CVal.int 0)] (defaultCEnv "PyDescr_NewGetSet" [(evalUnOp .addr CVal.null), a_getset_def] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn [a_interp, a_cache, a_getset_def, a_dict] h = (CVal.int 0))) ∧
    (((evalUnOp .not (evalUnOp .deref a_cache))).truthy = false → ((evalUnOp .not (evalUnOp .deref a_cache))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetDefaultRef" [a_dict, (fieldVal h (evalUnOp .deref a_cache) "d_name"), (evalUnOp .deref a_cache), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn [a_interp, a_cache, a_getset_def, a_dict] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalUnOp .deref a_cache))).truthy = false → ((evalUnOp .not (evalUnOp .deref a_cache))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetDefaultRef" [a_dict, (fieldVal h (evalUnOp .deref a_cache) "d_name"), (evalUnOp .deref a_cache), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn [a_interp, a_cache, a_getset_def, a_dict] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_add_common_descriptor_L4684_thm : c_Objects_typeobject_c_type_add_common_descriptor_L4684_spec := by unfold c_Objects_typeobject_c_type_add_common_descriptor_L4684_spec c_Objects_typeobject_c_type_add_common_descriptor_L4684_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:5268-5297` (`special_offset_from_member`). -/
def c_Objects_typeobject_c_special_offset_from_member_L5268_fn : CFunc :=
  { name := "special_offset_from_member"
    pyFile := "Objects/typeobject.c"
    lineStart := 5268
    lineEnd := 5297
    params := ["memb", "type_data_offset", "dest"]
    body := (.seq (.ifElse (.binop .eq (.var "memb") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "memb") "type") (.int 19)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "type of %s must be Py_T_PYSSIZET"), (.field (.var "memb") "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "memb") "flags") (.binop .shl (.int 1) (.int 0))) (.seq (.exprStmt (.field (.var "memb") "offset")) (.ret (.int 0))) (.ifElse (.binop .eq (.field (.var "memb") "flags") (.binop .bor (.binop .shl (.int 1) (.int 0)) (.binop .shl (.int 1) (.int 3)))) (.seq (.exprStmt (.binop .add (.field (.var "memb") "offset") (.var "type_data_offset"))) (.ret (.int 0))) .nop)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "flags for %s must be Py_READONLY or (Py_READONLY | Py_RELATIVE_OFFSET)"), (.field (.var "memb") "name")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_typeobject_c_special_offset_from_member_L5268_spec : Prop :=
  ∀ (h : CHeap) (o_memb : Nat) (a_type_data_offset : CVal) (a_dest : CVal),
    (((evalBinOp .eq (CVal.ptr o_memb) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_memb) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_memb "type") (CVal.int 19))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_memb) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_memb "type") (CVal.int 19))).truthy = false → ((evalBinOp .eq (h.fields o_memb "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_memb) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_memb "type") (CVal.int 19))).truthy = false → ((evalBinOp .eq (h.fields o_memb "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (h.fields o_memb "flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 0)) (evalBinOp .shl (CVal.int 1) (CVal.int 3))))).truthy = true → (callCFuncRet c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_memb) (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_memb "type") (CVal.int 19))).truthy = false → ((evalBinOp .eq (h.fields o_memb "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (h.fields o_memb "flags") (evalBinOp .bor (evalBinOp .shl (CVal.int 1) (CVal.int 0)) (evalBinOp .shl (CVal.int 1) (CVal.int 3))))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_special_offset_from_member_L5268_fn [(CVal.ptr o_memb), a_type_data_offset, a_dest] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_typeobject_c_special_offset_from_member_L5268_thm : c_Objects_typeobject_c_special_offset_from_member_L5268_spec := by unfold c_Objects_typeobject_c_special_offset_from_member_L5268_spec c_Objects_typeobject_c_special_offset_from_member_L5268_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:9985-9994` (`wrap_binaryfunc`). -/
def c_Objects_typeobject_c_wrap_binaryfunc_L9985_fn : CFunc :=
  { name := "wrap_binaryfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 9985
    lineEnd := 9994
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "other" (.index (.field (.var "args") "ob_item") (.int 0))) (.ret (.call "indirect_call" [(.var "self"), (.var "other")]))))) }

def c_Objects_typeobject_c_wrap_binaryfunc_L9985_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_binaryfunc_L9985_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_binaryfunc_L9985_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2 ((defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2.fields o_args "ob_item") (CVal.int 0))] (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2).1))

theorem c_Objects_typeobject_c_wrap_binaryfunc_L9985_thm : c_Objects_typeobject_c_wrap_binaryfunc_L9985_spec := by unfold c_Objects_typeobject_c_wrap_binaryfunc_L9985_spec c_Objects_typeobject_c_wrap_binaryfunc_L9985_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10021-10039` (`wrap_ternaryfunc`). -/
def c_Objects_typeobject_c_wrap_ternaryfunc_L10021_fn : CFunc :=
  { name := "wrap_ternaryfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10021
    lineEnd := 10039
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.assignLocal "third" (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "size" "check_pow_args" [(.var "args")]) (.seq (.ifElse (.binop .eq (.var "size") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "other" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.ifElse (.binop .eq (.var "size") (.int 2)) (.assignLocal "third" (.index (.field (.var "args") "ob_item") (.int 1))) .nop) (.ret (.call "indirect_call" [(.var "self"), (.var "other"), (.var "third")])))))))) }

def c_Objects_typeobject_c_wrap_ternaryfunc_L10021_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_L10021_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_L10021_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 0)), (indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 1))] (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (CVal.int 2))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_L10021_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 0)), (evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2).1))

theorem c_Objects_typeobject_c_wrap_ternaryfunc_L10021_thm : c_Objects_typeobject_c_wrap_ternaryfunc_L10021_spec := by unfold c_Objects_typeobject_c_wrap_ternaryfunc_L10021_spec c_Objects_typeobject_c_wrap_ternaryfunc_L10021_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10042-10060` (`wrap_ternaryfunc_r`). -/
def c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_fn : CFunc :=
  { name := "wrap_ternaryfunc_r"
    pyFile := "Objects/typeobject.c"
    lineStart := 10042
    lineEnd := 10060
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.assignLocal "third" (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "size" "check_pow_args" [(.var "args")]) (.seq (.ifElse (.binop .eq (.var "size") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "other" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.ifElse (.binop .eq (.var "size") (.int 2)) (.assignLocal "third" (.index (.field (.var "args") "ob_item") (.int 1))) .nop) (.ret (.call "indirect_call" [(.var "other"), (.var "self"), (.var "third")])))))))) }

def c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (defaultCEnv "indirect_call" [(indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 0)), a_self, (indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 1))] (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).1 (CVal.int 2))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (defaultCEnv "indirect_call" [(indexVal (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2 ((defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2.fields o_args "ob_item") (CVal.int 0)), a_self, (evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "check_pow_args" [(CVal.ptr o_args)] h).2).1))

theorem c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_thm : c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_spec := by unfold c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_spec c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10187-10199` (`wrap_objobjargproc`). -/
def c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn : CFunc :=
  { name := "wrap_objobjargproc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10187
    lineEnd := 10199
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__setitem__"), (.int 2), (.int 2), (.unop .addr (.var "key")), (.unop .addr (.var "value"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "key"), (.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_typeobject_c_wrap_objobjargproc_L10187_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setitem__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn [a_self, a_args, a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_objobjargproc_L10187_thm : c_Objects_typeobject_c_wrap_objobjargproc_L10187_spec := by unfold c_Objects_typeobject_c_wrap_objobjargproc_L10187_spec c_Objects_typeobject_c_wrap_objobjargproc_L10187_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10284-10298` (`wrap_setattr`). -/
def c_Objects_typeobject_c_wrap_setattr_L10284_fn : CFunc :=
  { name := "wrap_setattr"
    pyFile := "Objects/typeobject.c"
    lineStart := 10284
    lineEnd := 10298
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__setattr__"), (.int 2), (.int 2), (.unop .addr (.var "name")), (.unop .addr (.var "value"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "hackcheck" [(.var "self"), (.var "func"), (.str "__setattr__")])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self"), (.var "name"), (.var "value")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Objects_typeobject_c_wrap_setattr_L10284_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_setattr_L10284_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__setattr__")] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_setattr_L10284_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__setattr__")] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__setattr__")] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_setattr_L10284_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__setattr__")] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "hackcheck" [a_self, a_wrapped, (CVal.str "__setattr__")] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__setattr__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_setattr_L10284_fn [a_self, a_args, a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_setattr_L10284_thm : c_Objects_typeobject_c_wrap_setattr_L10284_spec := by unfold c_Objects_typeobject_c_wrap_setattr_L10284_spec c_Objects_typeobject_c_wrap_setattr_L10284_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10353-10362` (`wrap_richcmpfunc`). -/
def c_Objects_typeobject_c_wrap_richcmpfunc_L10353_fn : CFunc :=
  { name := "wrap_richcmpfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10353
    lineEnd := 10362
    params := ["self", "args", "wrapped", "op"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "other" (.index (.field (.var "args") "ob_item") (.int 0))) (.ret (.call "indirect_call" [(.var "self"), (.var "other"), (.var "op")]))))) }

def c_Objects_typeobject_c_wrap_richcmpfunc_L10353_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_richcmpfunc_L10353_fn [a_self, (CVal.ptr o_args), a_wrapped, a_op] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_richcmpfunc_L10353_fn [a_self, (CVal.ptr o_args), a_wrapped, a_op] h = (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2 ((defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2.fields o_args "ob_item") (CVal.int 0)), a_op] (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2).1))

theorem c_Objects_typeobject_c_wrap_richcmpfunc_L10353_thm : c_Objects_typeobject_c_wrap_richcmpfunc_L10353_spec := by unfold c_Objects_typeobject_c_wrap_richcmpfunc_L10353_spec c_Objects_typeobject_c_wrap_richcmpfunc_L10353_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10430-10443` (`wrap_descr_delete`). -/
def c_Objects_typeobject_c_wrap_descr_delete_L10430_fn : CFunc :=
  { name := "wrap_descr_delete"
    pyFile := "Objects/typeobject.c"
    lineStart := 10430
    lineEnd := 10443
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.assignLocal "obj" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.callAssign "ret" "indirect_call" [(.var "self"), (.var "obj"), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Objects_typeobject_c_wrap_descr_delete_L10430_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_descr_delete_L10430_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2 ((defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_descr_delete_L10430_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, (indexVal (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2 ((defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2.fields o_args "ob_item") (CVal.int 0)), (CVal.int 0)] (defaultCEnv "check_num_args" [(CVal.ptr o_args), (CVal.int 1)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_descr_delete_L10430_fn [a_self, (CVal.ptr o_args), a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_descr_delete_L10430_thm : c_Objects_typeobject_c_wrap_descr_delete_L10430_spec := by unfold c_Objects_typeobject_c_wrap_descr_delete_L10430_spec c_Objects_typeobject_c_wrap_descr_delete_L10430_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11617-11620` (`slot_am_anext`). -/
def c_Objects_typeobject_c_slot_am_anext_L11617_fn : CFunc :=
  { name := "slot_am_anext"
    pyFile := "Objects/typeobject.c"
    lineStart := 11617
    lineEnd := 11620
    params := ["self"]
    body := (.ret (.call "slot_am_generic" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___anext__") "_ascii") "ob_base"))])) }

def c_Objects_typeobject_c_slot_am_anext_L11617_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_slot_am_anext_L11617_fn [a_self] h = (defaultCEnv "slot_am_generic" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___anext__") "_ascii") "ob_base"))] h).1

theorem c_Objects_typeobject_c_slot_am_anext_L11617_thm : c_Objects_typeobject_c_slot_am_anext_L11617_spec := by unfold c_Objects_typeobject_c_slot_am_anext_L11617_spec c_Objects_typeobject_c_slot_am_anext_L11617_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11894-11928` (`slotptr`). -/
def c_Objects_typeobject_c_slotptr_L11894_fn : CFunc :=
  { name := "slotptr"
    pyFile := "Objects/typeobject.c"
    lineStart := 11894
    lineEnd := 11928
    params := ["type", "ioffset"]
    body := (.seq (.assignLocal "offset" (.var "ioffset")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ge (.var "offset") (.opaque "OffsetOfExpr" [])) (.seq (.assignLocal "ptr" (.field (.var "type") "tp_as_buffer")) (.assignLocal "offset" (.binop .sub (.var "offset") (.opaque "OffsetOfExpr" [])))) (.ifElse (.binop .ge (.var "offset") (.opaque "OffsetOfExpr" [])) (.seq (.assignLocal "ptr" (.field (.var "type") "tp_as_sequence")) (.assignLocal "offset" (.binop .sub (.var "offset") (.opaque "OffsetOfExpr" [])))) (.ifElse (.binop .ge (.var "offset") (.opaque "OffsetOfExpr" [])) (.seq (.assignLocal "ptr" (.field (.var "type") "tp_as_mapping")) (.assignLocal "offset" (.binop .sub (.var "offset") (.opaque "OffsetOfExpr" [])))) (.ifElse (.binop .ge (.var "offset") (.opaque "OffsetOfExpr" [])) (.seq (.assignLocal "ptr" (.field (.var "type") "tp_as_number")) (.assignLocal "offset" (.binop .sub (.var "offset") (.opaque "OffsetOfExpr" [])))) (.ifElse (.binop .ge (.var "offset") (.opaque "OffsetOfExpr" [])) (.seq (.assignLocal "ptr" (.field (.var "type") "tp_as_async")) (.assignLocal "offset" (.binop .sub (.var "offset") (.opaque "OffsetOfExpr" [])))) (.assignLocal "ptr" (.var "type"))))))) (.seq (.ifElse (.binop .ne (.var "ptr") (.int 0)) (.assignLocal "ptr" (.binop .add (.var "ptr") (.var "offset"))) .nop) (.ret (.var "ptr"))))))) }

def c_Objects_typeobject_c_slotptr_L11894_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_ioffset : CVal),
    (((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = true → ((evalBinOp .ne (h.fields o_type "tp_as_buffer") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slotptr_L11894_fn [(CVal.ptr o_type), a_ioffset] h = (evalBinOp .add (h.fields o_type "tp_as_buffer") (evalBinOp .sub a_ioffset (CVal.opaque "OffsetOfExpr" []))))) ∧
    (((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = true → ((evalBinOp .ne (h.fields o_type "tp_as_buffer") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slotptr_L11894_fn [(CVal.ptr o_type), a_ioffset] h = (h.fields o_type "tp_as_buffer"))) ∧
    (((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ne (CVal.ptr o_type) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slotptr_L11894_fn [(CVal.ptr o_type), a_ioffset] h = (evalBinOp .add (CVal.ptr o_type) a_ioffset))) ∧
    (((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ge a_ioffset (CVal.opaque "OffsetOfExpr" []))).truthy = false → ((evalBinOp .ne (CVal.ptr o_type) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slotptr_L11894_fn [(CVal.ptr o_type), a_ioffset] h = (CVal.ptr o_type)))

theorem c_Objects_typeobject_c_slotptr_L11894_thm : c_Objects_typeobject_c_slotptr_L11894_spec := by unfold c_Objects_typeobject_c_slotptr_L11894_spec c_Objects_typeobject_c_slotptr_L11894_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:12512-12529` (`slot_inherited`). -/
def c_Objects_typeobject_c_slot_inherited_L12512_fn : CFunc :=
  { name := "slot_inherited"
    pyFile := "Objects/typeobject.c"
    lineStart := 12512
    lineEnd := 12529
    params := ["type", "slotdef", "slot"]
    body := (.seq (.callAssign "slot_base" "slotptr" [(.field (.var "type") "tp_base"), (.field (.var "slotdef") "offset")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "slot_base") (.int 0)) (.binop .ne (.unop .deref (.var "slot")) (.unop .deref (.var "slot_base")))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "slot") (.unop .addr (.field (.var "type") "tp_hash"))) (.ret (.binop .eq (.field (.var "type") "tp_richcompare") (.field (.field (.var "type") "tp_base") "tp_richcompare"))) (.ifElse (.binop .eq (.var "slot") (.unop .addr (.field (.var "type") "tp_richcompare"))) (.ret (.binop .eq (.field (.var "type") "tp_hash") (.field (.field (.var "type") "tp_base") "tp_hash"))) .nop)) (.ret (.int 1))))) }

def c_Objects_typeobject_c_slot_inherited_L12512_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (o_slotdef : Nat) (a_slot : CVal),
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1 (CVal.int 0)) (evalBinOp .ne (evalUnOp .deref a_slot) (evalUnOp .deref (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_inherited_L12512_fn [(CVal.ptr o_type), (CVal.ptr o_slotdef), a_slot] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1 (CVal.int 0)) (evalBinOp .ne (evalUnOp .deref a_slot) (evalUnOp .deref (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1)))).truthy = false → ((evalBinOp .eq a_slot (evalUnOp .addr ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_hash")))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_inherited_L12512_fn [(CVal.ptr o_type), (CVal.ptr o_slotdef), a_slot] h = (evalBinOp .eq ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_richcompare") (fieldVal (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2 ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_base") "tp_richcompare")))) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1 (CVal.int 0)) (evalBinOp .ne (evalUnOp .deref a_slot) (evalUnOp .deref (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1)))).truthy = false → ((evalBinOp .eq a_slot (evalUnOp .addr ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_hash")))).truthy = false → ((evalBinOp .eq a_slot (evalUnOp .addr ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_richcompare")))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_inherited_L12512_fn [(CVal.ptr o_type), (CVal.ptr o_slotdef), a_slot] h = (evalBinOp .eq ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_hash") (fieldVal (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2 ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_base") "tp_hash")))) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1 (CVal.int 0)) (evalBinOp .ne (evalUnOp .deref a_slot) (evalUnOp .deref (defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).1)))).truthy = false → ((evalBinOp .eq a_slot (evalUnOp .addr ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_hash")))).truthy = false → ((evalBinOp .eq a_slot (evalUnOp .addr ((defaultCEnv "slotptr" [(h.fields o_type "tp_base"), (h.fields o_slotdef "offset")] h).2.fields o_type "tp_richcompare")))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_inherited_L12512_fn [(CVal.ptr o_type), (CVal.ptr o_slotdef), a_slot] h = (CVal.int 1)))

theorem c_Objects_typeobject_c_slot_inherited_L12512_thm : c_Objects_typeobject_c_slot_inherited_L12512_spec := by unfold c_Objects_typeobject_c_slot_inherited_L12512_spec c_Objects_typeobject_c_slot_inherited_L12512_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:12673-12686` (`super_repr`). -/
def c_Objects_typeobject_c_super_repr_L12673_fn : CFunc :=
  { name := "super_repr"
    pyFile := "Objects/typeobject.c"
    lineStart := 12673
    lineEnd := 12686
    params := ["self"]
    body := (.seq (.assignLocal "su" (.var "self")) (.ifElse (.field (.var "su") "obj_type") (.ret (.call "PyUnicode_FromFormat" [(.str "<super: <class '%s'>, <%s object>>"), (.ite (.field (.var "su") "type") (.field (.field (.var "su") "type") "tp_name") (.str "NULL")), (.field (.field (.var "su") "obj_type") "tp_name")])) (.ret (.call "PyUnicode_FromFormat" [(.str "<super: <class '%s'>, NULL>"), (.ite (.field (.var "su") "type") (.field (.field (.var "su") "type") "tp_name") (.str "NULL"))])))) }

def c_Objects_typeobject_c_super_repr_L12673_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "obj_type")).truthy = true → (callCFuncRet c_Objects_typeobject_c_super_repr_L12673_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<super: <class '%s'>, <%s object>>"), (if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).1, (fieldVal (if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).2 ((if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).2.fields o_self "obj_type") "tp_name")] (if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).2).1)) ∧
    (((h.fields o_self "obj_type")).truthy = false → (callCFuncRet c_Objects_typeobject_c_super_repr_L12673_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<super: <class '%s'>, NULL>"), (if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).1] (if ((h.fields o_self "type")).truthy then ((fieldVal h (h.fields o_self "type") "tp_name"), h) else ((CVal.str "NULL"), h)).2).1))

theorem c_Objects_typeobject_c_super_repr_L12673_thm : c_Objects_typeobject_c_super_repr_L12673_spec := by unfold c_Objects_typeobject_c_super_repr_L12673_spec c_Objects_typeobject_c_super_repr_L12673_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:13003-13016` (`super_init`). -/
def c_Objects_typeobject_c_super_init_L13003_fn : CFunc :=
  { name := "super_init"
    pyFile := "Objects/typeobject.c"
    lineStart := 13003
    lineEnd := 13016
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "type" (.int 0)) (.seq (.assignLocal "obj" (.int 0)) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "super"), (.var "kwds")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "|O!O:super"), (.unop .addr (.var "PyType_Type")), (.unop .addr (.var "type")), (.unop .addr (.var "obj"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "super_init_impl" [(.var "self"), (.var "type"), (.var "obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_super_init_L13003_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).1))).truthy = true → (callCFuncRet c_Objects_typeobject_c_super_init_L13003_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|O!O:super"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_super_init_L13003_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|O!O:super"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "super_init_impl" [a_self, (CVal.int 0), (CVal.int 0)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|O!O:super"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_super_init_L13003_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|O!O:super"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "super_init_impl" [a_self, (CVal.int 0), (CVal.int 0)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|O!O:super"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "super"), a_kwds] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_super_init_L13003_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_super_init_L13003_thm : c_Objects_typeobject_c_super_init_L13003_spec := by unfold c_Objects_typeobject_c_super_init_L13003_spec c_Objects_typeobject_c_super_init_L13003_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-getitemdata-L6163"
    pyFile := "Objects/typeobject.c"
    pyFns := ["getitemdata"]
    statement := "getitemdata satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:6163-6174"
    status := .proven
    prop := ``c_Objects_typeobject_c_getitemdata_L6163_spec
    thm := some ``c_Objects_typeobject_c_getitemdata_L6163_thm },
  { id := "c-wp-Objects-typeobject-c-is-dunder-name-L6248"
    pyFile := "Objects/typeobject.c"
    pyFns := ["is_dunder_name"]
    statement := "is_dunder_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:6248-6261"
    status := .proven
    prop := ``c_Objects_typeobject_c_is_dunder_name_L6248_spec
    thm := some ``c_Objects_typeobject_c_is_dunder_name_L6248_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-LookupRefAndVersion-L6332"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_LookupRefAndVersion"]
    statement := "_PyType_LookupRefAndVersion satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:6332-6343"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_spec
    thm := some ``c_Objects_typeobject_c__PyType_LookupRefAndVersion_L6332_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-SetFlags-L6501"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_SetFlags"]
    statement := "_PyType_SetFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:6501-6510"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_SetFlags_L6501_spec
    thm := some ``c_Objects_typeobject_c__PyType_SetFlags_L6501_thm },
  { id := "c-wp-Objects-typeobject-c-type-update-dict-L6743"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_update_dict"]
    statement := "type_update_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:6743-6772"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_update_dict_L6743_spec
    thm := some ``c_Objects_typeobject_c_type_update_dict_L6743_thm },
  { id := "c-wp-Objects-typeobject-c-compatible-with-tp-base-L7633"
    pyFile := "Objects/typeobject.c"
    pyFns := ["compatible_with_tp_base"]
    statement := "compatible_with_tp_base satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:7633-7641"
    status := .proven
    prop := ``c_Objects_typeobject_c_compatible_with_tp_base_L7633_spec
    thm := some ``c_Objects_typeobject_c_compatible_with_tp_base_L7633_thm },
  { id := "c-wp-Objects-typeobject-c-object-sizeof-impl-L8522"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object___sizeof___impl"]
    statement := "object___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:8522-8537"
    status := .proven
    prop := ``c_Objects_typeobject_c_object___sizeof___impl_L8522_spec
    thm := some ``c_Objects_typeobject_c_object___sizeof___impl_L8522_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-pre-checks-L9079"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_pre_checks"]
    statement := "type_ready_pre_checks satisfies exact postconditions on all 8 branch path(s)"
    source := "Objects/typeobject.c:9079-9105"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_pre_checks_L9079_spec
    thm := some ``c_Objects_typeobject_c_type_ready_pre_checks_L9079_thm },
  { id := "c-wp-Objects-typeobject-c-inherit-patma-flags-L9370"
    pyFile := "Objects/typeobject.c"
    pyFns := ["inherit_patma_flags"]
    statement := "inherit_patma_flags satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:9370-9374"
    status := .proven
    prop := ``c_Objects_typeobject_c_inherit_patma_flags_L9370_spec
    thm := some ``c_Objects_typeobject_c_inherit_patma_flags_L9370_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-post-checks-L9549"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_post_checks"]
    statement := "type_ready_post_checks satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/typeobject.c:9549-9580"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_post_checks_L9549_spec
    thm := some ``c_Objects_typeobject_c_type_ready_post_checks_L9549_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-publish-L9671"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_publish"]
    statement := "type_ready_publish satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:9671-9708"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_publish_L9671_spec
    thm := some ``c_Objects_typeobject_c_type_ready_publish_L9671_thm },
  { id := "c-wp-Objects-typeobject-c-check-num-args-L9912"
    pyFile := "Objects/typeobject.c"
    pyFns := ["check_num_args"]
    statement := "check_num_args satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:9912-9925"
    status := .proven
    prop := ``c_Objects_typeobject_c_check_num_args_L9912_spec
    thm := some ``c_Objects_typeobject_c_check_num_args_L9912_thm },
  { id := "c-wp-Objects-typeobject-c-types-world-is-stopped-L97"
    pyFile := "Objects/typeobject.c"
    pyFns := ["types_world_is_stopped"]
    statement := "types_world_is_stopped satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:97-101"
    status := .proven
    prop := ``c_Objects_typeobject_c_types_world_is_stopped_L97_spec
    thm := some ``c_Objects_typeobject_c_types_world_is_stopped_L97_thm },
  { id := "c-wp-Objects-typeobject-c-type-lock-allow-release-L182"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_lock_allow_release"]
    statement := "type_lock_allow_release satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:182-197"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_lock_allow_release_L182_spec
    thm := some ``c_Objects_typeobject_c_type_lock_allow_release_L182_thm },
  { id := "c-wp-Objects-typeobject-c-signature-from-flags-L961"
    pyFile := "Objects/typeobject.c"
    pyFns := ["signature_from_flags"]
    statement := "signature_from_flags satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:961-979"
    status := .proven
    prop := ``c_Objects_typeobject_c_signature_from_flags_L961_spec
    thm := some ``c_Objects_typeobject_c_signature_from_flags_L961_thm },
  { id := "c-wp-Objects-typeobject-c-validate-watcher-id-L1107"
    pyFile := "Objects/typeobject.c"
    pyFns := ["validate_watcher_id"]
    statement := "validate_watcher_id satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1107-1118"
    status := .proven
    prop := ``c_Objects_typeobject_c_validate_watcher_id_L1107_spec
    thm := some ``c_Objects_typeobject_c_validate_watcher_id_L1107_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-ClearWatcher-L1121"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_ClearWatcher"]
    statement := "PyType_ClearWatcher satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1121-1129"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_ClearWatcher_L1121_spec
    thm := some ``c_Objects_typeobject_c_PyType_ClearWatcher_L1121_thm },
  { id := "c-wp-Objects-typeobject-c-slot-update-new-chunk-L3876"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_update_new_chunk"]
    statement := "slot_update_new_chunk satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:3876-3886"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_update_new_chunk_L3876_spec
    thm := some ``c_Objects_typeobject_c_slot_update_new_chunk_L3876_thm },
  { id := "c-wp-Objects-typeobject-c-apply-type-slot-updates-L3942"
    pyFile := "Objects/typeobject.c"
    pyFns := ["apply_type_slot_updates"]
    statement := "apply_type_slot_updates satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typeobject.c:3942-3973"
    status := .proven
    prop := ``c_Objects_typeobject_c_apply_type_slot_updates_L3942_spec
    thm := some ``c_Objects_typeobject_c_apply_type_slot_updates_L3942_thm },
  { id := "c-wp-Objects-typeobject-c-subtype-getweakref-L4109"
    pyFile := "Objects/typeobject.c"
    pyFns := ["subtype_getweakref"]
    statement := "subtype_getweakref satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:4109-4144"
    status := .proven
    prop := ``c_Objects_typeobject_c_subtype_getweakref_L4109_spec
    thm := some ``c_Objects_typeobject_c_subtype_getweakref_L4109_thm },
  { id := "c-wp-Objects-typeobject-c-valid-identifier-L4158"
    pyFile := "Objects/typeobject.c"
    pyFns := ["valid_identifier"]
    statement := "valid_identifier satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:4158-4172"
    status := .proven
    prop := ``c_Objects_typeobject_c_valid_identifier_L4158_spec
    thm := some ``c_Objects_typeobject_c_valid_identifier_L4158_thm },
  { id := "c-wp-Objects-typeobject-c-type-add-common-descriptor-L4684"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_add_common_descriptor"]
    statement := "type_add_common_descriptor satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:4684-4707"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_add_common_descriptor_L4684_spec
    thm := some ``c_Objects_typeobject_c_type_add_common_descriptor_L4684_thm },
  { id := "c-wp-Objects-typeobject-c-special-offset-from-member-L5268"
    pyFile := "Objects/typeobject.c"
    pyFns := ["special_offset_from_member"]
    statement := "special_offset_from_member satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/typeobject.c:5268-5297"
    status := .proven
    prop := ``c_Objects_typeobject_c_special_offset_from_member_L5268_spec
    thm := some ``c_Objects_typeobject_c_special_offset_from_member_L5268_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-binaryfunc-L9985"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_binaryfunc"]
    statement := "wrap_binaryfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:9985-9994"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_binaryfunc_L9985_spec
    thm := some ``c_Objects_typeobject_c_wrap_binaryfunc_L9985_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-ternaryfunc-L10021"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_ternaryfunc"]
    statement := "wrap_ternaryfunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10021-10039"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_ternaryfunc_L10021_spec
    thm := some ``c_Objects_typeobject_c_wrap_ternaryfunc_L10021_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-ternaryfunc-r-L10042"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_ternaryfunc_r"]
    statement := "wrap_ternaryfunc_r satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10042-10060"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_spec
    thm := some ``c_Objects_typeobject_c_wrap_ternaryfunc_r_L10042_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-objobjargproc-L10187"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_objobjargproc"]
    statement := "wrap_objobjargproc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10187-10199"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_objobjargproc_L10187_spec
    thm := some ``c_Objects_typeobject_c_wrap_objobjargproc_L10187_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-setattr-L10284"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_setattr"]
    statement := "wrap_setattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:10284-10298"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_setattr_L10284_spec
    thm := some ``c_Objects_typeobject_c_wrap_setattr_L10284_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-richcmpfunc-L10353"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_richcmpfunc"]
    statement := "wrap_richcmpfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10353-10362"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_richcmpfunc_L10353_spec
    thm := some ``c_Objects_typeobject_c_wrap_richcmpfunc_L10353_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-descr-delete-L10430"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_descr_delete"]
    statement := "wrap_descr_delete satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10430-10443"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_descr_delete_L10430_spec
    thm := some ``c_Objects_typeobject_c_wrap_descr_delete_L10430_thm },
  { id := "c-wp-Objects-typeobject-c-slot-am-anext-L11617"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_am_anext"]
    statement := "slot_am_anext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11617-11620"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_am_anext_L11617_spec
    thm := some ``c_Objects_typeobject_c_slot_am_anext_L11617_thm },
  { id := "c-wp-Objects-typeobject-c-slotptr-L11894"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slotptr"]
    statement := "slotptr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:11894-11928"
    status := .proven
    prop := ``c_Objects_typeobject_c_slotptr_L11894_spec
    thm := some ``c_Objects_typeobject_c_slotptr_L11894_thm },
  { id := "c-wp-Objects-typeobject-c-slot-inherited-L12512"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_inherited"]
    statement := "slot_inherited satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:12512-12529"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_inherited_L12512_spec
    thm := some ``c_Objects_typeobject_c_slot_inherited_L12512_thm },
  { id := "c-wp-Objects-typeobject-c-super-repr-L12673"
    pyFile := "Objects/typeobject.c"
    pyFns := ["super_repr"]
    statement := "super_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:12673-12686"
    status := .proven
    prop := ``c_Objects_typeobject_c_super_repr_L12673_spec
    thm := some ``c_Objects_typeobject_c_super_repr_L12673_thm },
  { id := "c-wp-Objects-typeobject-c-super-init-L13003"
    pyFile := "Objects/typeobject.c"
    pyFns := ["super_init"]
    statement := "super_init satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:13003-13016"
    status := .proven
    prop := ``c_Objects_typeobject_c_super_init_L13003_spec
    thm := some ``c_Objects_typeobject_c_super_init_L13003_thm }
]

end PyLean.CWP.CWave19a
