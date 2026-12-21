import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave1c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/dictobject.c:7122-7126` (`dict_items_impl`). -/
def c_Objects_dictobject_c_dict_items_impl_L7122_fn : CFunc :=
  { name := "dict_items_impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 7122
    lineEnd := 7126
    params := ["self"]
    body := (.ret (.call "_PyDictView_New" [(.var "self"), (.unop .addr (.var "PyDictItems_Type"))])) }

def c_Objects_dictobject_c_dict_items_impl_L7122_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_items_impl_L7122_fn [a_self] h = (defaultCEnv "_PyDictView_New" [a_self, (evalUnOp .addr .null)] h).1

theorem c_Objects_dictobject_c_dict_items_impl_L7122_thm : c_Objects_dictobject_c_dict_items_impl_L7122_spec := by unfold c_Objects_dictobject_c_dict_items_impl_L7122_spec c_Objects_dictobject_c_dict_items_impl_L7122_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7212-7216` (`dict_values_impl`). -/
def c_Objects_dictobject_c_dict_values_impl_L7212_fn : CFunc :=
  { name := "dict_values_impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 7212
    lineEnd := 7216
    params := ["self"]
    body := (.ret (.call "_PyDictView_New" [(.var "self"), (.unop .addr (.var "PyDictValues_Type"))])) }

def c_Objects_dictobject_c_dict_values_impl_L7212_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_values_impl_L7212_fn [a_self] h = (defaultCEnv "_PyDictView_New" [a_self, (evalUnOp .addr .null)] h).1

theorem c_Objects_dictobject_c_dict_values_impl_L7212_thm : c_Objects_dictobject_c_dict_values_impl_L7212_spec := by unfold c_Objects_dictobject_c_dict_values_impl_L7212_spec c_Objects_dictobject_c_dict_values_impl_L7212_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7335-7358` (`_PyObject_MaterializeManagedDict`). -/
def c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_fn : CFunc :=
  { name := "_PyObject_MaterializeManagedDict"
    pyFile := "Objects/dictobject.c"
    lineStart := 7335
    lineEnd := 7358
    params := ["obj"]
    body := (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.ifElse (.binop .ne (.var "dict") (.int 0)) (.ret (.var "dict")) .nop) (.seq (.callAssign "dict" "_PyObject_MaterializeManagedDict_LockHeld" [(.var "obj")]) (.ret (.var "dict"))))) }

def c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_fn [a_obj] h = (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_fn [a_obj] h = (defaultCEnv "_PyObject_MaterializeManagedDict_LockHeld" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).1))

theorem c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_thm : c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_spec := by unfold c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_spec c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7492-7505` (`store_instance_attr_dict`). -/
def c_Objects_dictobject_c_store_instance_attr_dict_L7492_fn : CFunc :=
  { name := "store_instance_attr_dict"
    pyFile := "Objects/dictobject.c"
    lineStart := 7492
    lineEnd := 7505
    params := ["obj", "dict", "name", "value"]
    body := (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.field (.var "dict") "ma_values") (.var "values")) (.callAssign "res" "store_instance_attr_lock_held" [(.var "obj"), (.var "values"), (.var "name"), (.var "value")]) (.callAssign "res" "_PyDict_SetItem_LockHeld" [(.var "dict"), (.var "name"), (.var "value")])) (.ret (.var "res")))) }

def c_Objects_dictobject_c_store_instance_attr_dict_L7492_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (o_dict : Nat) (a_name : CVal) (a_value : CVal),
    (((evalBinOp .eq ((defaultCEnv "_PyObject_InlineValues" [a_obj] h).2.fields o_dict "ma_values") (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1)).truthy = true → (callCFuncRet c_Objects_dictobject_c_store_instance_attr_dict_L7492_fn [a_obj, (.ptr o_dict), a_name, a_value] h = (defaultCEnv "store_instance_attr_lock_held" [a_obj, (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1, a_name, a_value] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1)) ∧
    (((evalBinOp .eq ((defaultCEnv "_PyObject_InlineValues" [a_obj] h).2.fields o_dict "ma_values") (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1)).truthy = false → (callCFuncRet c_Objects_dictobject_c_store_instance_attr_dict_L7492_fn [a_obj, (.ptr o_dict), a_name, a_value] h = (defaultCEnv "_PyDict_SetItem_LockHeld" [(.ptr o_dict), a_name, a_value] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1))

theorem c_Objects_dictobject_c_store_instance_attr_dict_L7492_thm : c_Objects_dictobject_c_store_instance_attr_dict_L7492_spec := by unfold c_Objects_dictobject_c_store_instance_attr_dict_L7492_spec c_Objects_dictobject_c_store_instance_attr_dict_L7492_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8492-8512` (`PyFrozenDict_New`). -/
def c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn : CFunc :=
  { name := "PyFrozenDict_New"
    pyFile := "Objects/dictobject.c"
    lineStart := 8492
    lineEnd := 8512
    params := ["iterable"]
    body := (.ifElse (.binop .ne (.var "iterable") (.int 0)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "iterable"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.ret (.call "_Py_NewRef" [(.var "iterable")])) .nop) (.seq (.callAssign "args" "PyTuple_Pack" [(.int 1), (.var "iterable")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "frozendict" "frozendict_new" [(.unop .addr (.var "PyFrozenDict_Type")), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "frozendict"))))))) (.seq (.callAssign "args" "Py_GetConstantBorrowed" [(.int 9)]) (.ret (.call "frozendict_new" [(.unop .addr (.var "PyFrozenDict_Type")), (.var "args"), (.int 0)])))) }

def c_Objects_dictobject_c_PyFrozenDict_New_L8492_spec : Prop :=
  ∀ (h : CHeap) (a_iterable : CVal),
    (((evalBinOp .ne a_iterable (.int 0))).truthy = true → ((defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn [a_iterable] h = (defaultCEnv "_Py_NewRef" [a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .ne a_iterable (.int 0))).truthy = true → ((defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn [a_iterable] h = (.int 0))) ∧
    (((evalBinOp .ne a_iterable (.int 0))).truthy = true → ((defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn [a_iterable] h = (defaultCEnv "frozendict_new" [(evalUnOp .addr .null), (defaultCEnv "PyTuple_Pack" [(.int 1), a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).1, (.int 0)] (defaultCEnv "PyTuple_Pack" [(.int 1), a_iterable] (defaultCEnv "_Py_IS_TYPE_impl" [a_iterable, (evalUnOp .addr .null)] h).2).2).1)) ∧
    (((evalBinOp .ne a_iterable (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn [a_iterable] h = (defaultCEnv "frozendict_new" [(evalUnOp .addr .null), (defaultCEnv "Py_GetConstantBorrowed" [(.int 9)] h).1, (.int 0)] (defaultCEnv "Py_GetConstantBorrowed" [(.int 9)] h).2).1))

theorem c_Objects_dictobject_c_PyFrozenDict_New_L8492_thm : c_Objects_dictobject_c_PyFrozenDict_New_L8492_spec := by unfold c_Objects_dictobject_c_PyFrozenDict_New_L8492_spec c_Objects_dictobject_c_PyFrozenDict_New_L8492_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7740-7750` (`set_dict_inline_values`). -/
def c_Objects_dictobject_c_set_dict_inline_values_L7740_fn : CFunc :=
  { name := "set_dict_inline_values"
    pyFile := "Objects/dictobject.c"
    lineStart := 7740
    lineEnd := 7750
    params := ["obj", "new_dict"]
    body := (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.exprStmt (.call "Py_XINCREF" [(.var "new_dict")])) (.seq (.assignField (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict" (.var "new_dict")) (.exprStmt (.call "clear_inline_values" [(.var "values")]))))) }

def c_Objects_dictobject_c_set_dict_inline_values_L7740_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_new_dict : CVal),
    (callCFuncHeap c_Objects_dictobject_c_set_dict_inline_values_L7740_fn [a_obj, a_new_dict] h).fields = ((defaultCEnv "clear_inline_values" [(defaultCEnv "_PyObject_InlineValues" [a_obj] h).1] (match (defaultCEnv "_PyObject_ManagedDictPointer" [a_obj] (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2).1 with | CVal.ptr o => (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2.setField o "dict" a_new_dict | _ => (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2)).2).fields ∧
    (callCFuncHeap c_Objects_dictobject_c_set_dict_inline_values_L7740_fn [a_obj, a_new_dict] h).exc = ((defaultCEnv "clear_inline_values" [(defaultCEnv "_PyObject_InlineValues" [a_obj] h).1] (match (defaultCEnv "_PyObject_ManagedDictPointer" [a_obj] (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2).1 with | CVal.ptr o => (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2.setField o "dict" a_new_dict | _ => (defaultCEnv "Py_XINCREF" [a_new_dict] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2)).2).exc

theorem c_Objects_dictobject_c_set_dict_inline_values_L7740_thm : c_Objects_dictobject_c_set_dict_inline_values_L7740_spec := by unfold c_Objects_dictobject_c_set_dict_inline_values_L7740_spec c_Objects_dictobject_c_set_dict_inline_values_L7740_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7910-7939` (`detach_dict_from_object`). -/
def c_Objects_dictobject_c_detach_dict_from_object_L7910_fn : CFunc :=
  { name := "detach_dict_from_object"
    pyFile := "Objects/dictobject.c"
    lineStart := 7910
    lineEnd := 7939
    params := ["mp", "obj"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.field (.var "mp") "ma_values") (.call "_PyObject_InlineValues" [(.var "obj")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "values" "copy_values" [(.field (.var "mp") "ma_values")]) (.seq (.ifElse (.binop .eq (.var "values") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "mp") "ma_values" (.var "values")) (.seq (.exprStmt (.call "invalidate_and_clear_inline_values" [(.call "_PyObject_InlineValues" [(.var "obj")])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0)))))))))))))) }

def c_Objects_dictobject_c_detach_dict_from_object_L7910_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat) (a_obj : CVal),
    (((evalBinOp .ne (h.fields o_mp "ma_values") (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1)).truthy = true → (callCFuncRet c_Objects_dictobject_c_detach_dict_from_object_L7910_fn [(.ptr o_mp), a_obj] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_mp "ma_values") (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "copy_values" [((defaultCEnv "_PyObject_InlineValues" [a_obj] h).2.fields o_mp "ma_values")] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_detach_dict_from_object_L7910_fn [(.ptr o_mp), a_obj] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_detach_dict_from_object_L7910_fn [(.ptr o_mp), a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_mp "ma_values") (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "copy_values" [((defaultCEnv "_PyObject_InlineValues" [a_obj] h).2.fields o_mp "ma_values")] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_detach_dict_from_object_L7910_fn [(.ptr o_mp), a_obj] h = (.int 0)))

theorem c_Objects_dictobject_c_detach_dict_from_object_L7910_thm : c_Objects_dictobject_c_detach_dict_from_object_L7910_spec := by unfold c_Objects_dictobject_c_detach_dict_from_object_L7910_spec c_Objects_dictobject_c_detach_dict_from_object_L7910_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7987-7992` (`_PyDict_DetachFromObject`). -/
def c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_fn : CFunc :=
  { name := "_PyDict_DetachFromObject"
    pyFile := "Objects/dictobject.c"
    lineStart := 7987
    lineEnd := 7992
    params := ["mp", "obj"]
    body := (.ret (.call "detach_dict_from_object" [(.var "mp"), (.var "obj")])) }

def c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_obj : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_fn [a_mp, a_obj] h = (defaultCEnv "detach_dict_from_object" [a_mp, a_obj] h).1

theorem c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_thm : c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_spec := by unfold c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_spec c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8077-8094` (`_PyObjectDict_SetItem`). -/
def c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_fn : CFunc :=
  { name := "_PyObjectDict_SetItem"
    pyFile := "Objects/dictobject.c"
    lineStart := 8077
    lineEnd := 8094
    params := ["tp", "obj", "dictptr", "key", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "dict" "ensure_nonmanaged_dict" [(.var "obj"), (.var "dictptr")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.callAssign "res" "_PyDict_SetItem_LockHeld" [(.var "dict"), (.var "key"), (.var "value")]) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) (.ret (.var "res")))))) }

def c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_obj : CVal) (a_dictptr : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "ensure_nonmanaged_dict" [a_obj, a_dictptr] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_fn [a_tp, a_obj, a_dictptr, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "ensure_nonmanaged_dict" [a_obj, a_dictptr] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_fn [a_tp, a_obj, a_dictptr, a_key, a_value] h = (defaultCEnv "_PyDict_SetItem_LockHeld" [(defaultCEnv "ensure_nonmanaged_dict" [a_obj, a_dictptr] h).1, a_key, a_value] (defaultCEnv "ensure_nonmanaged_dict" [a_obj, a_dictptr] h).2).1))

theorem c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_thm : c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_spec := by unfold c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_spec c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8127-8137` (`_PyDictKeys_GetVersionForCurrentState`). -/
def c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_fn : CFunc :=
  { name := "_PyDictKeys_GetVersionForCurrentState"
    pyFile := "Objects/dictobject.c"
    lineStart := 8127
    lineEnd := 8137
    params := ["interp", "dictkeys"]
    body := (.seq (.assignLocal "dk_version" (.field (.var "dictkeys") "dk_version")) (.seq (.ifElse (.binop .ne (.var "dk_version") (.int 0)) (.ret (.var "dk_version")) .nop) (.seq (.callAssign "dk_version" "get_next_dict_keys_version" [(.var "interp")]) (.seq (.assignField (.var "dictkeys") "dk_version" (.var "dk_version")) (.ret (.var "dk_version")))))) }

def c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (o_dictkeys : Nat),
    (((evalBinOp .ne (h.fields o_dictkeys "dk_version") (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_fn [a_interp, (.ptr o_dictkeys)] h = (h.fields o_dictkeys "dk_version"))) ∧
    (((evalBinOp .ne (h.fields o_dictkeys "dk_version") (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_fn [a_interp, (.ptr o_dictkeys)] h = (defaultCEnv "get_next_dict_keys_version" [a_interp] h).1))

theorem c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_thm : c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_spec := by unfold c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_spec c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8140-8148` (`_PyDict_GetKeysVersionForCurrentState`). -/
def c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_fn : CFunc :=
  { name := "_PyDict_GetKeysVersionForCurrentState"
    pyFile := "Objects/dictobject.c"
    lineStart := 8140
    lineEnd := 8148
    params := ["interp", "dict"]
    body := (.seq (.callAssign "dk_version" "_PyDictKeys_GetVersionForCurrentState" [(.var "interp"), (.field (.var "dict") "ma_keys")]) (.seq (.exprStmt (.call "ensure_shared_on_keys_version_assignment" [(.var "dict")])) (.ret (.var "dk_version")))) }

def c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (o_dict : Nat),
    callCFuncRet c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_fn [a_interp, (.ptr o_dict)] h = (defaultCEnv "_PyDictKeys_GetVersionForCurrentState" [a_interp, (h.fields o_dict "ma_keys")] h).1

theorem c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_thm : c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_spec := by unfold c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_spec c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8303-8311` (`frozendict_getnewargs`). -/
def c_Objects_dictobject_c_frozendict_getnewargs_L8303_fn : CFunc :=
  { name := "frozendict_getnewargs"
    pyFile := "Objects/dictobject.c"
    lineStart := 8303
    lineEnd := 8311
    params := ["op", "_unused_dummy"]
    body := (.seq (.callAssign "arg" "PyObject_CallOneArg" [(.unop .addr (.var "PyDict_Type")), (.var "op")]) (.seq (.ifElse (.binop .eq (.var "arg") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "(N)"), (.var "arg")])))) }

def c_Objects_dictobject_c_frozendict_getnewargs_L8303_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_dummy : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [(evalUnOp .addr .null), a_op] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_frozendict_getnewargs_L8303_fn [a_op, a__unused_dummy] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [(evalUnOp .addr .null), a_op] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_frozendict_getnewargs_L8303_fn [a_op, a__unused_dummy] h = (defaultCEnv "Py_BuildValue" [(.str "(N)"), (defaultCEnv "PyObject_CallOneArg" [(evalUnOp .addr .null), a_op] h).1] (defaultCEnv "PyObject_CallOneArg" [(evalUnOp .addr .null), a_op] h).2).1))

theorem c_Objects_dictobject_c_frozendict_getnewargs_L8303_thm : c_Objects_dictobject_c_frozendict_getnewargs_L8303_spec := by unfold c_Objects_dictobject_c_frozendict_getnewargs_L8303_spec c_Objects_dictobject_c_frozendict_getnewargs_L8303_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8363-8366` (`_shuffle_bits`). -/
def c_Objects_dictobject_c__shuffle_bits_L8363_fn : CFunc :=
  { name := "_shuffle_bits"
    pyFile := "Objects/dictobject.c"
    lineStart := 8363
    lineEnd := 8366
    params := ["h"]
    body := (.ret (.binop .mul (.binop .bxor (.binop .bxor (.var "h") (.int 89869747)) (.binop .shl (.var "h") (.int 16))) (.int 3644798167))) }

def c_Objects_dictobject_c__shuffle_bits_L8363_spec : Prop :=
  ∀ (h : CHeap) (a_h : CVal),
    callCFuncRet c_Objects_dictobject_c__shuffle_bits_L8363_fn [a_h] h = (evalBinOp .mul (evalBinOp .bxor (evalBinOp .bxor a_h (.int 89869747)) (evalBinOp .shl a_h (.int 16))) (.int 3644798167))

theorem c_Objects_dictobject_c__shuffle_bits_L8363_thm : c_Objects_dictobject_c__shuffle_bits_L8363_spec := by unfold c_Objects_dictobject_c__shuffle_bits_L8363_spec c_Objects_dictobject_c__shuffle_bits_L8363_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8455-8466` (`frozendict_new_untracked`). -/
def c_Objects_dictobject_c_frozendict_new_untracked_L8455_fn : CFunc :=
  { name := "frozendict_new_untracked"
    pyFile := "Objects/dictobject.c"
    lineStart := 8455
    lineEnd := 8466
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "d" "anydict_new_untracked" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "d") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "d") "ma_hash" (.unop .neg (.int 1))) (.ret (.var "d"))))))) }

def c_Objects_dictobject_c_frozendict_new_untracked_L8455_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .eq (defaultCEnv "anydict_new_untracked" [a_type] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_frozendict_new_untracked_L8455_fn [a_type] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "anydict_new_untracked" [a_type] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_frozendict_new_untracked_L8455_fn [a_type] h = (defaultCEnv "anydict_new_untracked" [a_type] h).1))

theorem c_Objects_dictobject_c_frozendict_new_untracked_L8455_thm : c_Objects_dictobject_c_frozendict_new_untracked_L8455_spec := by unfold c_Objects_dictobject_c_frozendict_new_untracked_L8455_spec c_Objects_dictobject_c_frozendict_new_untracked_L8455_fn; c_wp

/-- Mirror of `Objects/dictobject.c:8469-8488` (`frozendict_new`). -/
def c_Objects_dictobject_c_frozendict_new_L8469_fn : CFunc :=
  { name := "frozendict_new"
    pyFile := "Objects/dictobject.c"
    lineStart := 8469
    lineEnd := 8488
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "d" "frozendict_new_untracked" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "d") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "args") (.int 0)) (.ifElse (.binop .lt (.call "dict_update_common" [(.var "d"), (.var "args"), (.var "kwds"), (.str "frozendict")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "d")])) (.ret (.int 0))) .nop) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 8486), (.var "d")])) (.ret (.var "d")))))) }

def c_Objects_dictobject_c_frozendict_new_L8469_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "frozendict_new_untracked" [a_type] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_frozendict_new_L8469_fn [a_type, a_args, a_kwds] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "frozendict_new_untracked" [a_type] h).1 (.int 0))).truthy = false → ((evalBinOp .ne a_args (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "dict_update_common" [(defaultCEnv "frozendict_new_untracked" [a_type] h).1, a_args, a_kwds, (.str "frozendict")] (defaultCEnv "frozendict_new_untracked" [a_type] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_frozendict_new_L8469_fn [a_type, a_args, a_kwds] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "frozendict_new_untracked" [a_type] h).1 (.int 0))).truthy = false → ((evalBinOp .ne a_args (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "dict_update_common" [(defaultCEnv "frozendict_new_untracked" [a_type] h).1, a_args, a_kwds, (.str "frozendict")] (defaultCEnv "frozendict_new_untracked" [a_type] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_frozendict_new_L8469_fn [a_type, a_args, a_kwds] h = (defaultCEnv "frozendict_new_untracked" [a_type] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "frozendict_new_untracked" [a_type] h).1 (.int 0))).truthy = false → ((evalBinOp .ne a_args (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_frozendict_new_L8469_fn [a_type, a_args, a_kwds] h = (defaultCEnv "frozendict_new_untracked" [a_type] h).1))

theorem c_Objects_dictobject_c_frozendict_new_L8469_thm : c_Objects_dictobject_c_frozendict_new_L8469_spec := by unfold c_Objects_dictobject_c_frozendict_new_L8469_spec c_Objects_dictobject_c_frozendict_new_L8469_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-dictobject-c-dict-items-impl-L7122"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_items_impl"]
    statement := "dict_items_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:7122-7126"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_items_impl_L7122_spec
    thm := some ``c_Objects_dictobject_c_dict_items_impl_L7122_thm },
  { id := "c-wp-Objects-dictobject-c-dict-values-impl-L7212"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_values_impl"]
    statement := "dict_values_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:7212-7216"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_values_impl_L7212_spec
    thm := some ``c_Objects_dictobject_c_dict_values_impl_L7212_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-MaterializeManagedDict-L7335"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_MaterializeManagedDict"]
    statement := "_PyObject_MaterializeManagedDict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:7335-7358"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_spec
    thm := some ``c_Objects_dictobject_c__PyObject_MaterializeManagedDict_L7335_thm },
  { id := "c-wp-Objects-dictobject-c-store-instance-attr-dict-L7492"
    pyFile := "Objects/dictobject.c"
    pyFns := ["store_instance_attr_dict"]
    statement := "store_instance_attr_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:7492-7505"
    status := .proven
    prop := ``c_Objects_dictobject_c_store_instance_attr_dict_L7492_spec
    thm := some ``c_Objects_dictobject_c_store_instance_attr_dict_L7492_thm },
  { id := "c-wp-Objects-dictobject-c-PyFrozenDict-New-L8492"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyFrozenDict_New"]
    statement := "PyFrozenDict_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:8492-8512"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyFrozenDict_New_L8492_spec
    thm := some ``c_Objects_dictobject_c_PyFrozenDict_New_L8492_thm },
  { id := "c-wp-Objects-dictobject-c-set-dict-inline-values-L7740"
    pyFile := "Objects/dictobject.c"
    pyFns := ["set_dict_inline_values"]
    statement := "set_dict_inline_values satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/dictobject.c:7740-7750"
    status := .proven
    prop := ``c_Objects_dictobject_c_set_dict_inline_values_L7740_spec
    thm := some ``c_Objects_dictobject_c_set_dict_inline_values_L7740_thm },
  { id := "c-wp-Objects-dictobject-c-detach-dict-from-object-L7910"
    pyFile := "Objects/dictobject.c"
    pyFns := ["detach_dict_from_object"]
    statement := "detach_dict_from_object satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:7910-7939"
    status := .proven
    prop := ``c_Objects_dictobject_c_detach_dict_from_object_L7910_spec
    thm := some ``c_Objects_dictobject_c_detach_dict_from_object_L7910_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-DetachFromObject-L7987"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_DetachFromObject"]
    statement := "_PyDict_DetachFromObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:7987-7992"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_spec
    thm := some ``c_Objects_dictobject_c__PyDict_DetachFromObject_L7987_thm },
  { id := "c-wp-Objects-dictobject-c-PyObjectDict-SetItem-L8077"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObjectDict_SetItem"]
    statement := "_PyObjectDict_SetItem satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8077-8094"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_spec
    thm := some ``c_Objects_dictobject_c__PyObjectDict_SetItem_L8077_thm },
  { id := "c-wp-Objects-dictobject-c-PyDictKeys-GetVersionForCurrentState-L8127"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDictKeys_GetVersionForCurrentState"]
    statement := "_PyDictKeys_GetVersionForCurrentState satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8127-8137"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_spec
    thm := some ``c_Objects_dictobject_c__PyDictKeys_GetVersionForCurrentState_L8127_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetKeysVersionForCurrentState-L8140"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetKeysVersionForCurrentState"]
    statement := "_PyDict_GetKeysVersionForCurrentState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:8140-8148"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetKeysVersionForCurrentState_L8140_thm },
  { id := "c-wp-Objects-dictobject-c-frozendict-getnewargs-L8303"
    pyFile := "Objects/dictobject.c"
    pyFns := ["frozendict_getnewargs"]
    statement := "frozendict_getnewargs satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8303-8311"
    status := .proven
    prop := ``c_Objects_dictobject_c_frozendict_getnewargs_L8303_spec
    thm := some ``c_Objects_dictobject_c_frozendict_getnewargs_L8303_thm },
  { id := "c-wp-Objects-dictobject-c-shuffle-bits-L8363"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_shuffle_bits"]
    statement := "_shuffle_bits satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:8363-8366"
    status := .proven
    prop := ``c_Objects_dictobject_c__shuffle_bits_L8363_spec
    thm := some ``c_Objects_dictobject_c__shuffle_bits_L8363_thm },
  { id := "c-wp-Objects-dictobject-c-frozendict-new-untracked-L8455"
    pyFile := "Objects/dictobject.c"
    pyFns := ["frozendict_new_untracked"]
    statement := "frozendict_new_untracked satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8455-8466"
    status := .proven
    prop := ``c_Objects_dictobject_c_frozendict_new_untracked_L8455_spec
    thm := some ``c_Objects_dictobject_c_frozendict_new_untracked_L8455_thm },
  { id := "c-wp-Objects-dictobject-c-frozendict-new-L8469"
    pyFile := "Objects/dictobject.c"
    pyFns := ["frozendict_new"]
    statement := "frozendict_new satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:8469-8488"
    status := .proven
    prop := ``c_Objects_dictobject_c_frozendict_new_L8469_spec
    thm := some ``c_Objects_dictobject_c_frozendict_new_L8469_thm }
]

end PyLean.CWP.CWave1c
