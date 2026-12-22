import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29t

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/dictobject.c:6761-6844` (`dictitems_xor_lock_held`). -/
def c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_fn (fuel : Nat) : CFunc :=
  { name := "dictitems_xor_lock_held"
    pyFile := "Objects/dictobject.c"
    lineStart := 6761
    lineEnd := 6844
    params := ["d1", "d2"]
    body := (.seq (.callAssign "temp_dict" "copy_lock_held_untracked" [(.var "d1"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "temp_dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 6770), (.var "temp_dict")])) (.seq (.callAssign "result_set" "PySet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "result_set") (.int 0)) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "temp_dict"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "key" (.int 0)) (.seq (.assignLocal "val1" (.int 0)) (.assignLocal "val2" (.int 0)))) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PyDict_Next" [(.var "d2"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "val2")), (.unop .addr (.var "hash"))]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "val2")])) (.seq (.callAssign "val1" "_PyDict_GetItem_KnownHash" [(.var "temp_dict"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .eq (.var "val1") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.assignLocal "to_delete" (.int 0))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "val1")])) (.seq (.callAssign "to_delete" "PyObject_RichCompareBool" [(.var "val1"), (.var "val2"), (.int 2)]) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "val1"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ifElse (.binop .lt (.var "to_delete") (.int 0)) .nop .nop))))) (.ifElse (.var "to_delete") (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "val2"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.ifElse (.binop .lt (.call "_PyDict_DelItem_KnownHash" [(.var "temp_dict"), (.var "key"), (.var "hash")]) (.int 0)) .nop .nop) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "key"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))))) (.seq (.callAssign "pair" "_PyTuple_FromPairSteal" [(.var "key"), (.var "val2")]) (.seq (.assignLocal "key" (.int 0)) (.seq (.ifElse (.binop .eq (.var "pair") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.var "result_set"), (.var "pair")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "pair")])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "pair")])))))))))))) (.seq (.callAssign "remaining_pairs" "PyObject_CallMethodNoArgs" [(.var "temp_dict"), (.unop .addr (.opaque "_Py_ID:items" []))]) (.seq (.ifElse (.binop .eq (.var "remaining_pairs") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PySet_Update" [(.var "result_set"), (.var "remaining_pairs")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "remaining_pairs")])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "temp_dict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "remaining_pairs")])) (.seq (.ret (.var "result_set")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "temp_dict")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result_set")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "val1")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "val2")])) (.ret (.int 0))))))))))))))))))))) }

def c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_d1 : CVal) (a_d2 : CVal),
    (let s_1 := defaultCEnv "copy_lock_held_untracked" [a_d1, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_fn (fuel + 2)) [a_d1, a_d2] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "copy_lock_held_untracked" [a_d1, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (CVal.int 6770), s_1.1] s_1.2; let s_3 := defaultCEnv "PySet_New" [(CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_fn (fuel + 2)) [a_d1, a_d2] h = (CVal.int 0))))

theorem c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_thm : c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_spec := by unfold c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_spec c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:6904-6952` (`dictviews_isdisjoint`). -/
def c_Objects_dictobject_c_dictviews_isdisjoint_L6904_fn (fuel : Nat) : CFunc :=
  { name := "dictviews_isdisjoint"
    pyFile := "Objects/dictobject.c"
    lineStart := 6904
    lineEnd := 6952
    params := ["self", "other"]
    body := (.seq (.assignLocal "item" (.int 0)) (.seq (.ifElse (.binop .eq (.var "self") (.var "other")) (.ifElse (.binop .eq (.call "dictview_len" [(.var "self")]) (.int 0)) (.ret (.unop .addr (.bool true))) (.ret (.unop .addr (.bool false)))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.binop .or (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "PyDictKeys_Type"))]) (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "PyDictItems_Type"))]))) (.seq (.callAssign "len_self" "dictview_len" [(.var "self")]) (.seq (.callAssign "len_other" "PyObject_Size" [(.var "other")]) (.seq (.ifElse (.binop .eq (.var "len_other") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .gt (.var "len_other") (.var "len_self")) (.seq (.assignLocal "tmp" (.var "other")) (.seq (.assignLocal "other" (.var "self")) (.assignLocal "self" (.var "tmp")))) .nop)))) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "other")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "it")]) (.int 0)) (.seq (.callAssign "contains" "PySequence_Contains" [(.var "self"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .eq (.var "contains") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.ifElse (.var "contains") (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.unop .addr (.bool false)))) .nop))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.unop .addr (.bool true))))))))))) }

def c_Objects_dictobject_c_dictviews_isdisjoint_L6904_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "dictview_len" [a_self] h; (((evalBinOp .eq a_self a_other)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c_dictviews_isdisjoint_L6904_fn (fuel + 2)) [a_self, a_other] h = (evalUnOp .addr (CVal.bool true))))) ∧
    (let s_1 := defaultCEnv "dictview_len" [a_self] h; (((evalBinOp .eq a_self a_other)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_dictobject_c_dictviews_isdisjoint_L6904_fn (fuel + 2)) [a_self, a_other] h = (evalUnOp .addr (CVal.bool false)))))

theorem c_Objects_dictobject_c_dictviews_isdisjoint_L6904_thm : c_Objects_dictobject_c_dictviews_isdisjoint_L6904_spec := by unfold c_Objects_dictobject_c_dictviews_isdisjoint_L6904_spec c_Objects_dictobject_c_dictviews_isdisjoint_L6904_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7670-7701` (`_PyObject_IsInstanceDictEmpty`). -/
def c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_fn (fuel : Nat) : CFunc :=
  { name := "_PyObject_IsInstanceDictEmpty"
    pyFile := "Objects/dictobject.c"
    lineStart := 7670
    lineEnd := 7701
    params := ["obj"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_dictoffset") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.ifElse (.field (.var "values") "valid") (.seq (.assignLocal "keys" (.field (.var "tp") "ht_cached_keys")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "keys") "dk_nentries")) (.seq (.ifElse (.binop .ne (.index (.field (.var "values") "values") (.var "i")) (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1)))) .nop) (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]))) (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 4))) (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.callAssign "dictptr" "_PyObject_ComputedDictPointer" [(.var "obj")]) (.assignLocal "dict" (.unop .deref (.var "dictptr")))))) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 1)) .nop) (.ret (.binop .eq (.field (.var "dict") "ma_used") (.int 0))))))) }

def c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_fn (fuel + 2)) [a_obj] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_InlineValues" [a_obj] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((fieldVal s_2.2 s_2.1 "valid")).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ht_cached_keys") "dk_nentries"))).truthy = false → (callCFuncRet (c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_fn (fuel + 2)) [a_obj] h = (CVal.int 1))))

theorem c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_thm : c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_spec := by unfold c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_spec c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7729-7737` (`clear_inline_values`). -/
def c_Objects_dictobject_c_clear_inline_values_L7729_fn (fuel : Nat) : CFunc :=
  { name := "clear_inline_values"
    pyFile := "Objects/dictobject.c"
    lineStart := 7729
    lineEnd := 7737
    params := ["values"]
    body := (.ifElse (.field (.var "values") "valid") (.seq (.assignField (.var "values") "valid" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "values") "capacity")) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.index (.field (.var "values") "values") (.var "i")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) }

def c_Objects_dictobject_c_clear_inline_values_L7729_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_values : Nat),
    (((h.fields o_values "valid")).truthy = false → ((callCFuncHeap (c_Objects_dictobject_c_clear_inline_values_L7729_fn (fuel + 2)) [(CVal.ptr o_values)] h) = h)) ∧
    (((h.fields o_values "valid")).truthy = true → ((evalBinOp .lt (CVal.int 0) ((h.setField o_values "valid" (CVal.int 0)).fields o_values "capacity"))).truthy = false → ((callCFuncHeap (c_Objects_dictobject_c_clear_inline_values_L7729_fn (fuel + 2)) [(CVal.ptr o_values)] h).fields o_values "valid" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "valid" → (callCFuncHeap (c_Objects_dictobject_c_clear_inline_values_L7729_fn (fuel + 2)) [(CVal.ptr o_values)] h).fields o_values f' = h.fields o_values f')))

theorem c_Objects_dictobject_c_clear_inline_values_L7729_thm : c_Objects_dictobject_c_clear_inline_values_L7729_spec := by unfold c_Objects_dictobject_c_clear_inline_values_L7729_spec c_Objects_dictobject_c_clear_inline_values_L7729_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:7943-7984` (`PyObject_ClearManagedDict`). -/
def c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_fn : CFunc :=
  { name := "PyObject_ClearManagedDict"
    pyFile := "Objects/dictobject.c"
    lineStart := 7943
    lineEnd := 7984
    params := ["obj"]
    body := (.seq (.ifElse (.binop .band (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_flags") (.binop .shl (.int 1) (.int 2))) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "clear_inline_values" [(.call "_PyObject_InlineValues" [(.var "obj")])])) (.ret .void)) (.ifElse (.binop .eq (.field (.var "dict") "ma_values") (.call "_PyObject_InlineValues" [(.var "obj")])) (.seq (.callAssign "err" "detach_dict_from_object" [(.var "dict"), (.var "obj")]) (.ifElse (.var "err") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing an object managed dict")])) (.seq (.assignLocal "oldkeys" (.field (.var "dict") "ma_keys")) (.seq (.exprStmt (.call "set_keys" [(.var "dict"), (.unop .addr (.var "empty_keys_struct"))])) (.seq (.assignField (.var "dict") "ma_values" (.int 0)) (.seq (.exprStmt (.call "dictkeys_decref" [(.var "oldkeys"), (.int 0)])) (.seq (.assignField (.var "dict") "ma_used" (.int 0)) (.exprStmt (.call "clear_inline_values" [(.call "_PyObject_InlineValues" [(.var "obj")])]))))))))) .nop)) .nop))) .nop) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) }

def c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_fn [a_obj] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_ManagedDictPointer" [a_obj] s_1.2; (((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal s_2.2 s_2.1 "dict"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_fn [a_obj] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_fn [a_obj] h).exc = (s_2.2).exc)))

theorem c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_thm : c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_spec := by unfold c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_spec c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:8371-8398` (`frozendict_pair_hash`). -/
def c_Objects_dictobject_c_frozendict_pair_hash_L8371_fn : CFunc :=
  { name := "frozendict_pair_hash"
    pyFile := "Objects/dictobject.c"
    lineStart := 8371
    lineEnd := 8398
    params := ["key_hash", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "len" (.int 2)) (.seq (.assignLocal "acc" (.int 2870177450012600261)) (.seq (.assignLocal "lane" (.var "key_hash")) (.seq (.assignLocal "acc" (.binop .add (.var "acc") (.binop .mul (.var "lane") (.int 14029467366897019727)))) (.seq (.assignLocal "acc" (.binop .bor (.binop .shl (.var "acc") (.int 31)) (.binop .shr (.var "acc") (.int 33)))) (.seq (.assignLocal "acc" (.binop .mul (.var "acc") (.int 11400714785074694791))) (.seq (.callAssign "lane" "PyObject_Hash" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "lane") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "acc" (.binop .add (.var "acc") (.binop .mul (.var "lane") (.int 14029467366897019727)))) (.seq (.assignLocal "acc" (.binop .bor (.binop .shl (.var "acc") (.int 31)) (.binop .shr (.var "acc") (.int 33)))) (.seq (.assignLocal "acc" (.binop .mul (.var "acc") (.int 11400714785074694791))) (.seq (.assignLocal "acc" (.binop .add (.var "acc") (.binop .bxor (.var "len") (.binop .bxor (.int 2870177450012600261) (.int 3527539))))) (.seq (.ifElse (.binop .eq (.var "acc") (.unop .neg (.int 1))) (.assignLocal "acc" (.int 1546275796)) .nop) (.ret (.var "acc")))))))))))))))) }

def c_Objects_dictobject_c_frozendict_pair_hash_L8371_spec : Prop :=
  ∀ (h : CHeap) (a_key_hash : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "PyObject_Hash" [a_value] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_frozendict_pair_hash_L8371_fn [a_key_hash, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_dictobject_c_frozendict_pair_hash_L8371_thm : c_Objects_dictobject_c_frozendict_pair_hash_L8371_spec := by unfold c_Objects_dictobject_c_frozendict_pair_hash_L8371_spec c_Objects_dictobject_c_frozendict_pair_hash_L8371_fn; c_wp_loop

/-- Mirror of `Objects/enumobject.c:366-407` (`reversed_new_impl`). -/
def c_Objects_enumobject_c_reversed_new_impl_L366_fn : CFunc :=
  { name := "reversed_new_impl"
    pyFile := "Objects/enumobject.c"
    lineStart := 366
    lineEnd := 407
    params := ["type", "seq"]
    body := (.seq (.callAssign "reversed_meth" "_PyObject_LookupSpecial" [(.var "seq"), (.unop .addr (.opaque "_Py_ID:__reversed__" []))]) (.seq (.ifElse (.binop .eq (.var "reversed_meth") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "reversed_meth")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.200s' object is not reversible"), (.field (.call "_Py_TYPE_impl" [(.var "seq")]) "tp_name")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .ne (.var "reversed_meth") (.int 0)) (.seq (.callAssign "res" "_PyObject_CallNoArgs" [(.var "reversed_meth")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "reversed_meth")])) (.ret (.var "res")))) (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop)) (.seq (.ifElse (.unop .not (.call "PySequence_Check" [(.var "seq")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.200s' object is not reversible"), (.field (.call "_Py_TYPE_impl" [(.var "seq")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "n" "PySequence_Size" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "n") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "ro" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ro") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "ro") "index" (.binop .sub (.var "n") (.int 1))) (.seq (.assignField (.var "ro") "seq" (.call "_Py_NewRef" [(.var "seq")])) (.ret (.var "ro")))))))))))) }

def c_Objects_enumobject_c_reversed_new_impl_L366_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_seq : CVal),
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_seq, (evalUnOp .addr (CVal.opaque "_Py_ID:__reversed__" []))] h; (((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap c_Objects_enumobject_c_reversed_new_impl_L366_fn [a_type, a_seq] h).exc.isSome = true ∧ callCFuncRet c_Objects_enumobject_c_reversed_new_impl_L366_fn [a_type, a_seq] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_seq, (evalUnOp .addr (CVal.opaque "_Py_ID:__reversed__" []))] h; let s_2 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_new_impl_L366_fn [a_type, a_seq] h = s_2.1)))

theorem c_Objects_enumobject_c_reversed_new_impl_L366_thm : c_Objects_enumobject_c_reversed_new_impl_L366_spec := by unfold c_Objects_enumobject_c_reversed_new_impl_L366_spec c_Objects_enumobject_c_reversed_new_impl_L366_fn; c_wp_loop

/-- Mirror of `Objects/enumobject.c:443-464` (`reversed_next`). -/
def c_Objects_enumobject_c_reversed_next_L443_fn : CFunc :=
  { name := "reversed_next"
    pyFile := "Objects/enumobject.c"
    lineStart := 443
    lineEnd := 464
    params := ["op"]
    body := (.seq (.assignLocal "ro" (.var "op")) (.seq (.assignLocal "index" (.field (.var "ro") "index")) (.seq (.ifElse (.binop .ge (.var "index") (.int 0)) (.seq (.callAssign "item" "PySequence_GetItem" [(.field (.var "ro") "seq"), (.var "index")]) (.seq (.ifElse (.binop .ne (.var "item") (.int 0)) (.seq (.assignField (.var "ro") "index" (.binop .sub (.var "index") (.int 1))) (.ret (.var "item"))) .nop) (.ifElse (.binop .or (.call "PyErr_ExceptionMatches" [(.var "PyExc_IndexError")]) (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")])) (.exprStmt (.call "PyErr_Clear" [])) .nop))) .nop) (.seq (.assignField (.var "ro") "index" (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "ro") "seq"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0))))))) }

def c_Objects_enumobject_c_reversed_next_L443_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .ge (h.fields o_op "index") (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr ((h.setField o_op "index" (evalUnOp .neg (CVal.int 1))).fields o_op "seq"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_next_L443_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    (((evalBinOp .ge (h.fields o_op "index") (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr ((h.setField o_op "index" (evalUnOp .neg (CVal.int 1))).fields o_op "seq"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_enumobject_c_reversed_next_L443_fn [(CVal.ptr o_op)] h).fields o_op "index" = (evalUnOp .neg (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "index" → (callCFuncHeap c_Objects_enumobject_c_reversed_next_L443_fn [(CVal.ptr o_op)] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_enumobject_c_reversed_next_L443_fn [(CVal.ptr o_op)] h = (CVal.int 0)))

theorem c_Objects_enumobject_c_reversed_next_L443_thm : c_Objects_enumobject_c_reversed_next_L443_spec := by unfold c_Objects_enumobject_c_reversed_next_L443_spec c_Objects_enumobject_c_reversed_next_L443_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:1440-1463` (`BaseExceptionGroup_split_impl`). -/
def c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_fn : CFunc :=
  { name := "BaseExceptionGroup_split_impl"
    pyFile := "Objects/exceptions.c"
    lineStart := 1440
    lineEnd := 1463
    params := ["self", "matcher_value"]
    body := (.seq (.ifElse (.binop .lt (.call "get_matcher_type" [(.var "matcher_value"), (.unop .addr (.var "matcher_type"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "construct_rest" (.int 1)) (.seq (.ifElse (.binop .lt (.call "exceptiongroup_split_recursive" [(.var "self"), (.var "matcher_type"), (.var "matcher_value"), (.var "construct_rest"), (.unop .addr (.var "split_result"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_PyTuple_FromPairSteal" [(.ite (.field (.var "split_result") "match") (.field (.var "split_result") "match") (.unop .addr (.opaque "Py_None" []))), (.ite (.field (.var "split_result") "rest") (.field (.var "split_result") "rest") (.unop .addr (.opaque "Py_None" [])))]) (.ret (.var "result"))))))) }

def c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_matcher_value : CVal),
    (let s_1 := defaultCEnv "get_matcher_type" [a_matcher_value, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_fn [a_self, a_matcher_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_matcher_type" [a_matcher_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "exceptiongroup_split_recursive" [a_self, CVal.null, a_matcher_value, (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_fn [a_self, a_matcher_value] h = (CVal.int 0))))

theorem c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_thm : c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_spec := by unfold c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_spec c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:1928-1981` (`ImportError_repr`). -/
def c_Objects_exceptions_c_ImportError_repr_L1928_fn : CFunc :=
  { name := "ImportError_repr"
    pyFile := "Objects/exceptions.c"
    lineStart := 1928
    lineEnd := 1981
    params := ["self"]
    body := (.seq (.assignLocal "hasargs" (.binop .ne (.call "PyTuple_GET_SIZE" [(.field (.var "self") "args")]) (.int 0))) (.seq (.callAssign "exc" "PyImportErrorObject_CAST" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "exc") "name") (.int 0)) (.binop .eq (.field (.var "exc") "path") (.int 0))) (.ret (.call "BaseException_repr" [(.var "self")])) .nop) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) .nop .nop) (.seq (.callAssign "r" "BaseException_repr" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteSubstring" [(.var "writer"), (.var "r"), (.int 0), (.binop .sub (.call "PyUnicode_GET_LENGTH" [(.var "r")]) (.int 1))]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "r")])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.seq (.ifElse (.field (.var "exc") "name") (.seq (.ifElse (.var "hasargs") (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str ", "), (.int 2)]) (.int 0)) .nop .nop) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_Format" [(.var "writer"), (.str "name=%R"), (.field (.var "exc") "name")]) (.int 0)) .nop .nop) (.assignLocal "hasargs" (.int 1)))) .nop) (.seq (.ifElse (.field (.var "exc") "path") (.seq (.ifElse (.var "hasargs") (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str ", "), (.int 2)]) (.int 0)) .nop .nop) .nop) (.ifElse (.binop .lt (.call "PyUnicodeWriter_Format" [(.var "writer"), (.str "path=%R"), (.field (.var "exc") "path")]) (.int 0)) .nop .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteChar" [(.var "writer"), (.int 41)]) (.int 0)) .nop .nop) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))))))) }

def c_Objects_exceptions_c_ImportError_repr_L1928_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "args")] h; let s_2 := defaultCEnv "PyImportErrorObject_CAST" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "BaseException_repr" [(CVal.ptr o_self)] s_2.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "name") (CVal.int 0)) (evalBinOp .eq (fieldVal s_2.2 s_2.1 "path") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_exceptions_c_ImportError_repr_L1928_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_exceptions_c_ImportError_repr_L1928_thm : c_Objects_exceptions_c_ImportError_repr_L1928_spec := by unfold c_Objects_exceptions_c_ImportError_repr_L1928_spec c_Objects_exceptions_c_ImportError_repr_L1928_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:2204-2269` (`OSError_new`). -/
def c_Objects_exceptions_c_OSError_new_L2204_fn : CFunc :=
  { name := "OSError_new"
    pyFile := "Objects/exceptions.c"
    lineStart := 2204
    lineEnd := 2269
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "self" (.int 0)) (.seq (.seq (.assignLocal "myerrno" (.int 0)) (.assignLocal "strerror" (.int 0))) (.seq (.seq (.assignLocal "filename" (.int 0)) (.assignLocal "filename2" (.int 0))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "args")])) (.seq (.ifElse (.unop .not (.call "oserror_use_init" [(.var "type")])) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.field (.var "type") "tp_name"), (.var "kwds")]))) .nop .nop) (.seq (.ifElse (.call "oserror_parse_args" [(.unop .addr (.var "args")), (.unop .addr (.var "myerrno")), (.unop .addr (.var "strerror")), (.unop .addr (.var "filename")), (.unop .addr (.var "filename2"))]) .nop .nop) (.seq (.callAssign "state" "get_exc_state" []) (.ifElse (.binop .and (.binop .and (.binop .and (.var "myerrno") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "myerrno")]), (.binop .shl (.int 1) (.int 24))])) (.field (.var "state") "errnomap")) (.binop .eq (.var "type") (.var "PyExc_OSError"))) (.seq (.callAssign "newtype" "PyDict_GetItemWithError" [(.field (.var "state") "errnomap"), (.var "myerrno")]) (.ifElse (.var "newtype") (.assignLocal "type" (.var "newtype")) (.ifElse (.call "PyErr_Occurred" []) .nop .nop))) .nop)))) .nop) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "self")) .nop .nop) (.seq (.assignField (.var "self") "dict" (.int 0)) (.seq (.assignField (.var "self") "traceback" (.int 0)) (.seq (.assignField (.var "self") "written" (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.call "oserror_use_init" [(.var "type")])) (.ifElse (.call "oserror_init" [(.var "self"), (.unop .addr (.var "args")), (.var "myerrno"), (.var "strerror"), (.var "filename"), (.var "filename2")]) .nop .nop) (.seq (.assignField (.var "self") "args" (.call "PyTuple_New" [(.int 0)])) (.ifElse (.binop .eq (.field (.var "self") "args") (.int 0)) .nop .nop))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "args")])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "self")])) (.ret (.int 0))))))))))))))))) }

def c_Objects_exceptions_c_OSError_new_L2204_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "Py_INCREF" [a_args] h; let s_2 := defaultCEnv "oserror_use_init" [(CVal.ptr o_type)] s_1.2; let s_3 := defaultCEnv "_PyArg_NoKeywords" [(s_2.2.fields o_type "tp_name"), a_kwds] s_2.2; let s_4 := defaultCEnv "oserror_parse_args" [(evalUnOp .addr a_args), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "get_exc_state" [] s_4.2; let s_6 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyType_HasFeature" [s_6.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_6.2; let s_8 := defaultCEnv "PyDict_GetItemWithError" [(fieldVal s_7.2 s_5.1 "errnomap"), (CVal.int 0)] s_7.2; let s_9 := defaultCEnv "tp_alloc" [s_8.1, (CVal.int 0)] s_8.2; let s_10 := defaultCEnv "oserror_use_init" [s_8.1] (setFieldVal (setFieldVal (setFieldVal s_9.2 s_9.1 "dict" (CVal.int 0)) s_9.1 "traceback" (CVal.int 0)) s_9.1 "written" (evalUnOp .neg (CVal.int 1))); let s_11 := defaultCEnv "oserror_init" [s_9.1, (evalUnOp .addr a_args), (CVal.int 0), (CVal.int 0), (CVal.int 0), (CVal.int 0)] s_10.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_3.1))).truthy = true → (s_4.1).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (CVal.int 0) s_7.1) (fieldVal s_7.2 s_5.1 "errnomap")) (evalBinOp .eq (CVal.ptr o_type) CVal.null))).truthy = true → (s_8.1).truthy = true → ((evalUnOp .not s_9.1)).truthy = true → ((evalUnOp .not s_10.1)).truthy = true → (s_11.1).truthy = true → (callCFuncRet c_Objects_exceptions_c_OSError_new_L2204_fn [(CVal.ptr o_type), a_args, a_kwds] h = s_9.1)))

theorem c_Objects_exceptions_c_OSError_new_L2204_thm : c_Objects_exceptions_c_OSError_new_L2204_spec := by unfold c_Objects_exceptions_c_OSError_new_L2204_spec c_Objects_exceptions_c_OSError_new_L2204_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:2393-2431` (`OSError_reduce`). -/
def c_Objects_exceptions_c_OSError_reduce_L2393_fn : CFunc :=
  { name := "OSError_reduce"
    pyFile := "Objects/exceptions.c"
    lineStart := 2393
    lineEnd := 2431
    params := ["op", "_unused_ignored"]
    body := (.seq (.callAssign "self" "PyOSErrorObject_CAST" [(.var "op")]) (.seq (.assignLocal "args" (.field (.var "self") "args")) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 2)) (.field (.var "self") "filename")) (.seq (.assignLocal "size" (.ite (.field (.var "self") "filename2") (.int 5) (.int 3))) (.seq (.callAssign "args" "PyTuple_New" [(.var "size")]) (.seq (.ifElse (.unop .not (.var "args")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.int 0), (.call "_Py_NewRef" [(.index (.field (.field (.var "self") "args") "ob_item") (.int 0))])])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.int 1), (.call "_Py_NewRef" [(.index (.field (.field (.var "self") "args") "ob_item") (.int 1))])])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.int 2), (.call "_Py_NewRef" [(.field (.var "self") "filename")])])) (.ifElse (.field (.var "self") "filename2") (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.int 3), (.call "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.int 4), (.call "_Py_NewRef" [(.field (.var "self") "filename2")])]))) .nop))))))) (.exprStmt (.call "Py_INCREF" [(.var "args")]))) (.seq (.ifElse (.field (.var "self") "dict") (.callAssign "res" "PyTuple_Pack" [(.int 3), (.call "_Py_TYPE_impl" [(.var "self")]), (.var "args"), (.field (.var "self") "dict")]) (.callAssign "res" "_PyTuple_FromPair" [(.call "_Py_TYPE_impl" [(.var "self")]), (.var "args")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "res")))))))) }

def c_Objects_exceptions_c_OSError_reduce_L2393_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyOSErrorObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(if ((fieldVal s_2.2 s_1.1 "filename2")).truthy then ((CVal.int 5), s_2.2) else ((CVal.int 3), s_2.2)).1] (if ((fieldVal s_2.2 s_1.1 "filename2")).truthy then ((CVal.int 5), s_2.2) else ((CVal.int 3), s_2.2)).2; (((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 2)) (fieldVal s_2.2 s_1.1 "filename"))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_exceptions_c_OSError_reduce_L2393_fn [a_op, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyOSErrorObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "Py_INCREF" [(fieldVal s_1.2 s_1.1 "args")] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyTuple_FromPair" [s_4.1, (fieldVal s_1.2 s_1.1 "args")] s_4.2; (((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 2)) (fieldVal s_2.2 s_1.1 "filename"))).truthy = false → ((fieldVal s_3.2 s_1.1 "dict")).truthy = false → (callCFuncRet c_Objects_exceptions_c_OSError_reduce_L2393_fn [a_op, a__unused_ignored] h = s_5.1)))

theorem c_Objects_exceptions_c_OSError_reduce_L2393_thm : c_Objects_exceptions_c_OSError_reduce_L2393_spec := by unfold c_Objects_exceptions_c_OSError_reduce_L2393_spec c_Objects_exceptions_c_OSError_reduce_L2393_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:3383-3431` (`_PyUnicodeError_GetParams`). -/
def c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_fn : CFunc :=
  { name := "_PyUnicodeError_GetParams"
    pyFile := "Objects/exceptions.c"
    lineStart := 3383
    lineEnd := 3431
    params := ["self", "obj", "objlen", "start", "end", "slen", "as_bytes"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "exc" (.var "self")) (.seq (.callAssign "r" "as_unicode_error_attribute" [(.field (.var "exc") "object"), (.str "object"), (.var "as_bytes")]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "n" (.ite (.var "as_bytes") (.call "PyBytes_GET_SIZE" [(.var "r")]) (.call "PyUnicode_GET_LENGTH" [(.var "r")]))) (.seq (.ifElse (.binop .ne (.var "objlen") (.int 0)) (.exprStmt (.var "n")) .nop) (.seq (.assignLocal "start_value" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .or (.binop .ne (.var "start") (.int 0)) (.binop .ne (.var "slen") (.int 0))) (.callAssign "start_value" "unicode_error_adjust_start" [(.field (.var "exc") "start"), (.var "n")]) .nop) (.seq (.ifElse (.binop .ne (.var "start") (.int 0)) (.seq (.exprStmt (.call "assert_adjusted_unicode_error_start" [(.var "start_value"), (.var "n")])) (.exprStmt (.var "start_value"))) .nop) (.seq (.assignLocal "end_value" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .or (.binop .ne (.var "end") (.int 0)) (.binop .ne (.var "slen") (.int 0))) (.callAssign "end_value" "unicode_error_adjust_end" [(.field (.var "exc") "end"), (.var "n")]) .nop) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.seq (.exprStmt (.call "assert_adjusted_unicode_error_end" [(.var "end_value"), (.var "n")])) (.exprStmt (.var "end_value"))) .nop) (.seq (.ifElse (.binop .ne (.var "slen") (.int 0)) (.seq (.exprStmt (.call "unicode_error_adjust_len" [(.var "start_value"), (.var "end_value"), (.var "n")])) (.exprStmt (.call "assert_adjusted_unicode_error_len" [(.unop .deref (.var "slen")), (.var "n")]))) .nop) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.exprStmt (.var "r")) (.exprStmt (.call "Py_DECREF" [(.var "r")]))) (.ret (.int 0))))))))))))))))) }

def c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_objlen : CVal) (a_start : CVal) (a_end : CVal) (a_slen : CVal) (a_as_bytes : CVal),
    (let s_1 := defaultCEnv "as_unicode_error_attribute" [(h.fields o_self "object"), (CVal.str "object"), a_as_bytes] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_fn [(CVal.ptr o_self), a_obj, a_objlen, a_start, a_end, a_slen, a_as_bytes] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "as_unicode_error_attribute" [(h.fields o_self "object"), (CVal.str "object"), a_as_bytes] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_objlen (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .ne a_start (CVal.int 0)) (evalBinOp .ne a_slen (CVal.int 0)))).truthy = true → ((evalBinOp .ne a_start (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .ne a_end (CVal.int 0)) (evalBinOp .ne a_slen (CVal.int 0)))).truthy = true → ((evalBinOp .ne a_end (CVal.int 0))).truthy = true → ((evalBinOp .ne a_slen (CVal.int 0))).truthy = true → ((evalBinOp .ne a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_fn [(CVal.ptr o_self), a_obj, a_objlen, a_start, a_end, a_slen, a_as_bytes] h = (CVal.int 0))))

theorem c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_thm : c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_spec := by unfold c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_spec c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:54-102` (`PyFile_GetLine`). -/
def c_Objects_fileobject_c_PyFile_GetLine_L54_fn : CFunc :=
  { name := "PyFile_GetLine"
    pyFile := "Objects/fileobject.c"
    lineStart := 54
    lineEnd := 102
    params := ["f", "n"]
    body := (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/fileobject.c"), (.int 59)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .le (.var "n") (.int 0)) (.callAssign "result" "PyObject_CallMethodNoArgs" [(.var "f"), (.unop .addr (.opaque "_Py_ID:readline" []))]) (.callAssign "result" "_PyObject_CallMethod" [(.var "f"), (.unop .addr (.opaque "_Py_ID:readline" [])), (.str "i"), (.var "n")])) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "result") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 27))]))) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.readline() must return a str, not %T"), (.var "f"), (.var "result")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .lt (.var "n") (.int 0)) (.binop .ne (.var "result") (.int 0))) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 27))])) (.seq (.callAssign "s" "PyBytes_AS_STRING" [(.var "result")]) (.seq (.callAssign "len" "PyBytes_GET_SIZE" [(.var "result")]) (.ifElse (.binop .eq (.var "len") (.int 0)) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_EOFError"), (.str "EOF when reading a line")]))) (.ifElse (.binop .eq (.index (.var "s") (.binop .sub (.var "len") (.int 1))) (.int 10)) (.exprStmt (.call "_PyBytes_Resize" [(.unop .addr (.var "result")), (.binop .sub (.var "len") (.int 1))])) .nop)))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .lt (.var "n") (.int 0)) (.binop .ne (.var "result") (.int 0))) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "result")]) (.ifElse (.binop .eq (.var "len") (.int 0)) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_EOFError"), (.str "EOF when reading a line")]))) (.ifElse (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "result"), (.binop .sub (.var "len") (.int 1))]) (.int 10)) (.seq (.callAssign "v" "PyUnicode_Substring" [(.var "result"), (.int 0), (.binop .sub (.var "len") (.int 1))]) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "v")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))) .nop))) .nop) (.ret (.var "result"))))))) }

def c_Objects_fileobject_c_PyFile_GetLine_L54_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_n : CVal),
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_GetLine_L54_fn [a_f, a_n] h = (CVal.int 0)))

theorem c_Objects_fileobject_c_PyFile_GetLine_L54_thm : c_Objects_fileobject_c_PyFile_GetLine_L54_spec := by unfold c_Objects_fileobject_c_PyFile_GetLine_L54_spec c_Objects_fileobject_c_PyFile_GetLine_L54_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:107-134` (`PyFile_WriteObject`). -/
def c_Objects_fileobject_c_PyFile_WriteObject_L107_fn : CFunc :=
  { name := "PyFile_WriteObject"
    pyFile := "Objects/fileobject.c"
    lineStart := 107
    lineEnd := 134
    params := ["v", "f", "flags"]
    body := (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "writeobject with NULL file")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "writer" "PyObject_GetAttr" [(.var "f"), (.unop .addr (.opaque "_Py_ID:write" []))]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 1)) (.callAssign "value" "PyObject_Str" [(.var "v")]) (.callAssign "value" "PyObject_Repr" [(.var "v")])) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "writer")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "PyObject_CallOneArg" [(.var "writer"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "writer")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))))))))) }

def c_Objects_fileobject_c_PyFile_WriteObject_L107_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_f : CVal) (a_flags : CVal),
    (((evalBinOp .eq a_f (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_fileobject_c_PyFile_WriteObject_L107_fn [a_v, a_f, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_fileobject_c_PyFile_WriteObject_L107_fn [a_v, a_f, a_flags] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_f, (evalUnOp .addr (CVal.opaque "_Py_ID:write" []))] h; (((evalBinOp .eq a_f (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteObject_L107_fn [a_v, a_f, a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_f, (evalUnOp .addr (CVal.opaque "_Py_ID:write" []))] h; let s_2 := defaultCEnv "PyObject_Str" [a_v] s_1.2; (((evalBinOp .eq a_f (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band a_flags (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_WriteObject_L107_fn [a_v, a_f, a_flags] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_fileobject_c_PyFile_WriteObject_L107_thm : c_Objects_fileobject_c_PyFile_WriteObject_L107_spec := by unfold c_Objects_fileobject_c_PyFile_WriteObject_L107_spec c_Objects_fileobject_c_PyFile_WriteObject_L107_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:167-217` (`PyObject_AsFileDescriptor`). -/
def c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_fn : CFunc :=
  { name := "PyObject_AsFileDescriptor"
    pyFile := "Objects/fileobject.c"
    lineStart := 167
    lineEnd := 217
    params := ["o"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "o")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyBool_Type"))]) (.ifElse (.call "PyErr_WarnEx" [(.var "PyExc_RuntimeWarning"), (.str "bool is used as a file descriptor"), (.int 1)]) (.ret (.unop .neg (.int 1))) .nop) .nop) (.callAssign "fd" "PyLong_AsInt" [(.var "o")])) (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "o"), (.unop .addr (.opaque "_Py_ID:fileno" [])), (.unop .addr (.var "meth"))]) (.int 0)) (.ret (.unop .neg (.int 1))) (.ifElse (.binop .ne (.var "meth") (.int 0)) (.seq (.callAssign "fno" "_PyObject_CallNoArgs" [(.var "meth")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "meth")])) (.seq (.ifElse (.binop .eq (.var "fno") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "fno")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "fd" "PyLong_AsInt" [(.var "fno")]) (.exprStmt (.call "Py_DECREF" [(.var "fno")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.fileno() must return an int, not %T"), (.var "o"), (.var "fno")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "fno")])) (.ret (.unop .neg (.int 1))))))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be an int, or have a fileno() method.")])) (.ret (.unop .neg (.int 1))))))) (.seq (.ifElse (.binop .and (.binop .eq (.var "fd") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "file descriptor cannot be a negative integer (%i)"), (.var "fd")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "fd"))))) }

def c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "bool is used as a file descriptor"), (CVal.int 1)] s_3.2; ((s_2.1).truthy = true → (s_3.1).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_fn [a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyLong_AsInt" [a_o] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; ((s_2.1).truthy = true → (s_3.1).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_fn [a_o] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_thm : c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_spec := by unfold c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_spec c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:308-358` (`stdprinter_write`). -/
def c_Objects_fileobject_c_stdprinter_write_L308_fn : CFunc :=
  { name := "stdprinter_write"
    pyFile := "Objects/fileobject.c"
    lineStart := 308
    lineEnd := 358
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "bytes" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "unicode"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "str" "PyUnicode_AsUTF8AndSize" [(.var "unicode"), (.unop .addr (.var "n"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "bytes" "_PyUnicode_AsUTF8String" [(.var "unicode"), (.str "backslashreplace")]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "str" "PyBytes_AS_STRING" [(.var "bytes")]) (.callAssign "n" "PyBytes_GET_SIZE" [(.var "bytes")]))))) .nop) (.seq (.callAssign "n" "_Py_write" [(.field (.var "self") "fd"), (.var "str"), (.var "n")]) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "bytes")])) (.seq (.ifElse (.binop .eq (.var "n") (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "err") (.int 11)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "n")]))))))))))))) }

def c_Objects_fileobject_c_stdprinter_write_L308_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    (((evalBinOp .lt (h.fields o_op "fd") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_fileobject_c_stdprinter_write_L308_fn [(CVal.ptr o_op), a_args] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt (h.fields o_op "fd") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_fileobject_c_stdprinter_write_L308_fn [(CVal.ptr o_op), a_args] h = (CVal.int 0))))

theorem c_Objects_fileobject_c_stdprinter_write_L308_thm : c_Objects_fileobject_c_stdprinter_write_L308_spec := by unfold c_Objects_fileobject_c_stdprinter_write_L308_spec c_Objects_fileobject_c_stdprinter_write_L308_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:140-177` (`float_from_string_inner`). -/
def c_Objects_floatobject_c_float_from_string_inner_L140_fn (fuel : Nat) : CFunc :=
  { name := "float_from_string_inner"
    pyFile := "Objects/floatobject.c"
    lineStart := 140
    lineEnd := 177
    params := ["s", "len", "obj"]
    body := (.seq (.assignLocal "last" (.binop .add (.var "s") (.var "len"))) (.seq (.whileLoop fuel (.binop .and (.binop .lt (.var "s") (.var "last")) (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.unop .deref (.var "s")) (.int 255))) (.int 8))) (.assignLocal "s" (.binop .add (.var "s") (.int 1)))) (.seq (.ifElse (.binop .eq (.var "s") (.var "last")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "could not convert string to float: %R"), (.var "obj")])) (.ret (.int 0))) .nop) (.seq (.whileLoop fuel (.binop .and (.binop .lt (.var "s") (.binop .sub (.var "last") (.int 1))) (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.index (.var "last") (.unop .neg (.int 1))) (.int 255))) (.int 8))) (.assignLocal "last" (.binop .sub (.var "last") (.int 1)))) (.seq (.callAssign "x" "PyOS_string_to_double" [(.var "s"), (.unop .addr (.var "end")), (.int 0)]) (.ifElse (.binop .ne (.var "end") (.var "last")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "could not convert string to float: %R"), (.var "obj")])) (.ret (.int 0))) (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) (.ret (.call "PyFloat_FromDouble" [(.var "x")]))))))))) }

def c_Objects_floatobject_c_float_from_string_inner_L140_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_len : CVal) (a_obj : CVal),
    (((evalBinOp .and (evalBinOp .lt a_s (evalBinOp .add a_s a_len)) (evalBinOp .band (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s) (CVal.int 255))) (CVal.int 8)))).truthy = false → ((evalBinOp .eq a_s (evalBinOp .add a_s a_len))).truthy = true → ((callCFuncHeap (c_Objects_floatobject_c_float_from_string_inner_L140_fn (fuel + 2)) [a_s, a_len, a_obj] h).exc.isSome = true ∧ callCFuncRet (c_Objects_floatobject_c_float_from_string_inner_L140_fn (fuel + 2)) [a_s, a_len, a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .lt a_s (evalBinOp .add a_s a_len)) (evalBinOp .band (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s) (CVal.int 255))) (CVal.int 8)))).truthy = true → ((evalBinOp .and (evalBinOp .lt (evalBinOp .add a_s (CVal.int 1)) (evalBinOp .add a_s a_len)) (evalBinOp .band (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref (evalBinOp .add a_s (CVal.int 1))) (CVal.int 255))) (CVal.int 8)))).truthy = false → ((evalBinOp .eq (evalBinOp .add a_s (CVal.int 1)) (evalBinOp .add a_s a_len))).truthy = true → ((callCFuncHeap (c_Objects_floatobject_c_float_from_string_inner_L140_fn (fuel + 2)) [a_s, a_len, a_obj] h).exc.isSome = true ∧ callCFuncRet (c_Objects_floatobject_c_float_from_string_inner_L140_fn (fuel + 2)) [a_s, a_len, a_obj] h = (CVal.int 0)))

theorem c_Objects_floatobject_c_float_from_string_inner_L140_thm : c_Objects_floatobject_c_float_from_string_inner_L140_spec := by unfold c_Objects_floatobject_c_float_from_string_inner_L140_spec c_Objects_floatobject_c_float_from_string_inner_L140_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:1024-1066` (`float___round___impl`). -/
def c_Objects_floatobject_c_float___round___impl_L1024_fn : CFunc :=
  { name := "float___round___impl"
    pyFile := "Objects/floatobject.c"
    lineStart := 1024
    lineEnd := 1066
    params := ["self", "o_ndigits"]
    body := (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "o_ndigits") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "rounded" "round" [(.var "x")]) (.seq (.ifElse (.binop .eq (.call "fabs" [(.binop .sub (.var "x") (.var "rounded"))]) (.opaque "float_0.5" [])) (.assignLocal "rounded" (.binop .mul (.opaque "float_2" []) (.call "round" [(.binop .div (.var "x") (.opaque "float_2" []))]))) .nop) (.ret (.call "PyLong_FromDouble" [(.var "rounded")])))) .nop) (.seq (.callAssign "ndigits" "PyNumber_AsSsize_t" [(.var "o_ndigits"), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "ndigits") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "__builtin_isfinite" [(.var "x")])) (.ret (.call "PyFloat_FromDouble" [(.var "x")])) .nop) (.ifElse (.binop .gt (.var "ndigits") (.binop .mul (.binop .sub (.int 53) (.unop .neg (.int 1021))) (.opaque "float_0.30103000000000002" []))) (.ret (.call "PyFloat_FromDouble" [(.var "x")])) (.ifElse (.binop .lt (.var "ndigits") (.unop .neg (.binop .mul (.binop .add (.int 1024) (.int 1)) (.opaque "float_0.30103000000000002" [])))) (.ret (.call "PyFloat_FromDouble" [(.binop .mul (.opaque "float_0" []) (.var "x"))])) (.ret (.call "double_round" [(.var "x"), (.var "ndigits")]))))))))) }

def c_Objects_floatobject_c_float___round___impl_L1024_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_o_ndigits : CVal),
    (let s_1 := defaultCEnv "PyFloat_AsDouble" [a_self] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [a_o_ndigits, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq a_o_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Objects_floatobject_c_float___round___impl_L1024_fn [a_self, a_o_ndigits] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyFloat_AsDouble" [a_self] h; let s_2 := defaultCEnv "round" [s_1.1] s_1.2; let s_3 := defaultCEnv "fabs" [(evalBinOp .sub s_1.1 s_2.1)] s_2.2; let s_4 := defaultCEnv "PyLong_FromDouble" [s_2.1] s_3.2; (((evalBinOp .eq a_o_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.opaque "float_0.5" []))).truthy = false → (callCFuncRet c_Objects_floatobject_c_float___round___impl_L1024_fn [a_self, a_o_ndigits] h = s_4.1)))

theorem c_Objects_floatobject_c_float___round___impl_L1024_thm : c_Objects_floatobject_c_float___round___impl_L1024_spec := by unfold c_Objects_floatobject_c_float___round___impl_L1024_spec c_Objects_floatobject_c_float___round___impl_L1024_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:1154-1205` (`float_hex_impl`). -/
def c_Objects_floatobject_c_float_hex_impl_L1154_fn (fuel : Nat) : CFunc :=
  { name := "float_hex_impl"
    pyFile := "Objects/floatobject.c"
    lineStart := 1154
    lineEnd := 1205
    params := ["self"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyFloat_Type"))]) (.callAssign "x" "PyFloat_AS_DOUBLE" [(.var "self")]) (.ifElse (.binop .lt (.call "_Py_convert_int_to_double" [(.unop .addr (.var "self")), (.unop .addr (.var "x"))]) (.int 0)) (.ret (.var "self")) .nop)) (.seq (.ifElse (.binop .or (.call "__builtin_isnan" [(.var "x")]) (.call "__builtin_isinf_sign" [(.var "x")])) (.ret (.call "float_repr" [(.var "self")])) .nop) (.seq (.ifElse (.binop .eq (.var "x") (.opaque "float_0" [])) (.ifElse (.binop .eq (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.unop .neg (.opaque "float_1" []))) (.ret (.call "PyUnicode_FromString" [(.str "-0x0.0p+0")])) (.ret (.call "PyUnicode_FromString" [(.str "0x0.0p+0")]))) .nop) (.seq (.callAssign "m" "frexp" [(.call "fabs" [(.var "x")]), (.unop .addr (.var "e"))]) (.seq (.assignLocal "shift" (.binop .sub (.int 1) (.ite (.binop .gt (.binop .sub (.unop .neg (.int 1021)) (.var "e")) (.int 0)) (.binop .sub (.unop .neg (.int 1021)) (.var "e")) (.int 0)))) (.seq (.callAssign "m" "ldexp" [(.var "m"), (.var "shift")]) (.seq (.assignLocal "e" (.binop .sub (.var "e") (.var "shift"))) (.seq (.assignLocal "si" (.int 0)) (.seq (.assignIndex (.var "s") (.var "si") (.call "char_from_hex" [(.var "m")])) (.seq (.assignLocal "si" (.binop .add (.var "si") (.int 1))) (.seq (.assignLocal "m" (.binop .sub (.var "m") (.var "m"))) (.seq (.assignIndex (.var "s") (.var "si") (.int 46)) (.seq (.assignLocal "si" (.binop .add (.var "si") (.int 1))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.binop .sub (.binop .sub (.binop .add (.int 53) (.int 3)) (.binop .mod (.binop .add (.int 53) (.int 2)) (.int 4))) (.int 1)) (.int 4))) (.seq (.seq (.assignLocal "m" (.binop .mul (.var "m") (.opaque "float_16" []))) (.seq (.assignIndex (.var "s") (.var "si") (.call "char_from_hex" [(.var "m")])) (.seq (.assignLocal "si" (.binop .add (.var "si") (.int 1))) (.assignLocal "m" (.binop .sub (.var "m") (.var "m")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignIndex (.var "s") (.var "si") (.int 0)) (.seq (.ifElse (.binop .lt (.var "e") (.int 0)) (.seq (.assignLocal "esign" (.int 45)) (.assignLocal "e" (.unop .neg (.var "e")))) (.assignLocal "esign" (.int 43))) (.ifElse (.binop .lt (.var "x") (.opaque "float_0" [])) (.ret (.call "PyUnicode_FromFormat" [(.str "-0x%sp%c%d"), (.var "s"), (.var "esign"), (.var "e")])) (.ret (.call "PyUnicode_FromFormat" [(.str "0x%sp%c%d"), (.var "s"), (.var "esign"), (.var "e")]))))))))))))))))))) }

def c_Objects_floatobject_c_float_hex_impl_L1154_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_convert_int_to_double" [(evalUnOp .addr a_self), (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_floatobject_c_float_hex_impl_L1154_fn (fuel + 2)) [a_self] h = a_self))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyFloat_AS_DOUBLE" [a_self] s_1.2; let s_3 := defaultCEnv "__builtin_isnan" [s_2.1] s_2.2; let s_4 := defaultCEnv "__builtin_isinf_sign" [s_2.1] s_3.2; let s_5 := defaultCEnv "float_repr" [a_self] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .or s_3.1 s_4.1)).truthy = true → (callCFuncRet (c_Objects_floatobject_c_float_hex_impl_L1154_fn (fuel + 2)) [a_self] h = s_5.1)))

theorem c_Objects_floatobject_c_float_hex_impl_L1154_thm : c_Objects_floatobject_c_float_hex_impl_L1154_spec := by unfold c_Objects_floatobject_c_float_hex_impl_L1154_spec c_Objects_floatobject_c_float_hex_impl_L1154_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:1895-2000` (`PyFloat_Pack2`). -/
def c_Objects_floatobject_c_PyFloat_Pack2_L1895_fn : CFunc :=
  { name := "PyFloat_Pack2"
    pyFile := "Objects/floatobject.c"
    lineStart := 1895
    lineEnd := 2000
    params := ["x", "data", "le"]
    body := (.seq (.assignLocal "p" (.var "data")) (.seq (.assignLocal "incr" (.int 1)) (.seq (.ifElse (.binop .eq (.var "x") (.opaque "float_0" [])) (.seq (.assignLocal "sign" (.binop .eq (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.unop .neg (.opaque "float_1" [])))) (.seq (.assignLocal "e" (.int 0)) (.assignLocal "bits" (.int 0)))) (.ifElse (.call "__builtin_isinf_sign" [(.var "x")]) (.seq (.assignLocal "sign" (.binop .lt (.var "x") (.opaque "float_0" []))) (.seq (.assignLocal "e" (.int 31)) (.assignLocal "bits" (.int 0)))) (.ifElse (.call "__builtin_isnan" [(.var "x")]) (.seq (.assignLocal "sign" (.binop .eq (.call "copysign" [(.opaque "float_1" []), (.var "x")]) (.unop .neg (.opaque "float_1" [])))) (.seq (.assignLocal "e" (.int 31)) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "v")), (.unop .addr (.var "x")), (.opaque "sizeof_" [])])) (.seq (.assignLocal "v" (.binop .band (.var "v") (.int 4499201580859392))) (.seq (.assignLocal "bits" (.binop .shr (.var "v") (.int 42))) (.ifElse (.unop .not (.var "bits")) (.assignLocal "bits" (.binop .bor (.var "bits") (.binop .shl (.int 1) (.int 9)))) .nop)))))) (.seq (.assignLocal "sign" (.binop .lt (.var "x") (.opaque "float_0" []))) (.seq (.ifElse (.var "sign") (.assignLocal "x" (.unop .neg (.var "x"))) .nop) (.seq (.callAssign "f" "frexp" [(.var "x"), (.unop .addr (.var "e"))]) (.seq (.ifElse (.binop .or (.binop .lt (.var "f") (.opaque "float_0.5" [])) (.binop .ge (.var "f") (.opaque "float_1" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "frexp() result out of range")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "f" (.binop .mul (.var "f") (.opaque "float_2" []))) (.seq (.assignLocal "e" (.binop .sub (.var "e") (.int 1))) (.seq (.ifElse (.binop .ge (.var "e") (.int 16)) .nop (.ifElse (.binop .lt (.var "e") (.unop .neg (.int 25))) (.seq (.assignLocal "f" (.opaque "float_0" [])) (.assignLocal "e" (.int 0))) (.ifElse (.binop .lt (.var "e") (.unop .neg (.int 14))) (.seq (.callAssign "f" "ldexp" [(.var "f"), (.binop .add (.int 14) (.var "e"))]) (.assignLocal "e" (.int 0))) (.seq (.assignLocal "e" (.binop .add (.var "e") (.int 15))) (.assignLocal "f" (.binop .sub (.var "f") (.opaque "float_1" []))))))) (.seq (.assignLocal "f" (.binop .mul (.var "f") (.opaque "float_1024" []))) (.seq (.assignLocal "bits" (.var "f")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .or (.binop .gt (.binop .sub (.var "f") (.var "bits")) (.opaque "float_0.5" [])) (.binop .and (.binop .eq (.binop .sub (.var "f") (.var "bits")) (.opaque "float_0.5" [])) (.binop .eq (.binop .mod (.var "bits") (.int 2)) (.int 1)))) (.seq (.assignLocal "bits" (.binop .add (.var "bits") (.int 1))) (.ifElse (.binop .eq (.var "bits") (.int 1024)) (.seq (.assignLocal "bits" (.int 0)) (.seq (.assignLocal "e" (.binop .add (.var "e") (.int 1))) (.ifElse (.binop .eq (.var "e") (.int 31)) .nop .nop))) .nop)) .nop))))))))))))))) (.seq (.assignLocal "bits" (.binop .bor (.var "bits") (.binop .bor (.binop .shl (.var "e") (.int 10)) (.binop .shl (.var "sign") (.int 15))))) (.seq (.ifElse (.var "le") (.seq (.assignLocal "p" (.binop .add (.var "p") (.int 1))) (.assignLocal "incr" (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.binop .band (.binop .shr (.var "bits") (.int 8)) (.int 255))) (.seq (.assignLocal "p" (.binop .add (.var "p") (.var "incr"))) (.seq (.exprStmt (.binop .band (.var "bits") (.int 255))) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "float too large to pack with e format")])) (.ret (.unop .neg (.int 1))))))))))))) }

def c_Objects_floatobject_c_PyFloat_Pack2_L1895_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_data : CVal) (a_le : CVal),
    (((evalBinOp .eq a_x (CVal.opaque "float_0" []))).truthy = true → (a_le).truthy = true → (callCFuncRet c_Objects_floatobject_c_PyFloat_Pack2_L1895_fn [a_x, a_data, a_le] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_x (CVal.opaque "float_0" []))).truthy = true → (a_le).truthy = false → (callCFuncRet c_Objects_floatobject_c_PyFloat_Pack2_L1895_fn [a_x, a_data, a_le] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__builtin_isinf_sign" [a_x] h; (((evalBinOp .eq a_x (CVal.opaque "float_0" []))).truthy = false → (s_1.1).truthy = true → (a_le).truthy = true → (callCFuncRet c_Objects_floatobject_c_PyFloat_Pack2_L1895_fn [a_x, a_data, a_le] h = (CVal.int 0))))

theorem c_Objects_floatobject_c_PyFloat_Pack2_L1895_thm : c_Objects_floatobject_c_PyFloat_Pack2_L1895_spec := by unfold c_Objects_floatobject_c_PyFloat_Pack2_L1895_spec c_Objects_floatobject_c_PyFloat_Pack2_L1895_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:2090-2143` (`PyFloat_Unpack2`). -/
def c_Objects_floatobject_c_PyFloat_Unpack2_L2090_fn : CFunc :=
  { name := "PyFloat_Unpack2"
    pyFile := "Objects/floatobject.c"
    lineStart := 2090
    lineEnd := 2143
    params := ["data", "le"]
    body := (.seq (.assignLocal "p" (.var "data")) (.seq (.assignLocal "incr" (.int 1)) (.seq (.ifElse (.var "le") (.seq (.assignLocal "p" (.binop .add (.var "p") (.int 1))) (.assignLocal "incr" (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "sign" (.binop .band (.binop .shr (.unop .deref (.var "p")) (.int 7)) (.int 1))) (.seq (.assignLocal "e" (.binop .shr (.binop .band (.unop .deref (.var "p")) (.int 124)) (.int 2))) (.seq (.assignLocal "f" (.binop .shl (.binop .band (.unop .deref (.var "p")) (.int 3)) (.int 8))) (.seq (.assignLocal "p" (.binop .add (.var "p") (.var "incr"))) (.seq (.assignLocal "f" (.binop .bor (.var "f") (.unop .deref (.var "p")))) (.seq (.ifElse (.binop .eq (.var "e") (.int 31)) (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.ite (.var "sign") (.unop .neg (.call "__builtin_inff" [])) (.call "__builtin_inff" []))) (.seq (.assignLocal "v" (.ite (.var "sign") (.int 18442240474082181120) (.int 9218868437227405312))) (.seq (.assignLocal "v" (.binop .add (.var "v") (.binop .shl (.var "f") (.int 42)))) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "x")), (.unop .addr (.var "v")), (.opaque "sizeof_" [])])) (.ret (.var "x")))))) .nop) (.seq (.assignLocal "x" (.binop .div (.var "f") (.opaque "float_1024" []))) (.seq (.ifElse (.binop .eq (.var "e") (.int 0)) (.assignLocal "e" (.unop .neg (.int 14))) (.seq (.assignLocal "x" (.binop .add (.var "x") (.opaque "float_1" []))) (.assignLocal "e" (.binop .sub (.var "e") (.int 15))))) (.seq (.callAssign "x" "ldexp" [(.var "x"), (.var "e")]) (.seq (.ifElse (.var "sign") (.assignLocal "x" (.unop .neg (.var "x"))) .nop) (.ret (.var "x"))))))))))))))) }

def c_Objects_floatobject_c_PyFloat_Unpack2_L2090_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal) (a_le : CVal),
    ((a_le).truthy = false → ((evalBinOp .eq (evalBinOp .shr (evalBinOp .band (evalUnOp .deref a_data) (CVal.int 124)) (CVal.int 2)) (CVal.int 31))).truthy = true → ((evalBinOp .eq (evalBinOp .bor (evalBinOp .shl (evalBinOp .band (evalUnOp .deref a_data) (CVal.int 3)) (CVal.int 8)) (evalUnOp .deref (evalBinOp .add a_data (CVal.int 1)))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_floatobject_c_PyFloat_Unpack2_L2090_fn [a_data, a_le] h = CVal.null)) ∧
    ((a_le).truthy = true → ((evalBinOp .eq (evalBinOp .shr (evalBinOp .band (evalUnOp .deref (evalBinOp .add a_data (CVal.int 1))) (CVal.int 124)) (CVal.int 2)) (CVal.int 31))).truthy = true → ((evalBinOp .eq (evalBinOp .bor (evalBinOp .shl (evalBinOp .band (evalUnOp .deref (evalBinOp .add a_data (CVal.int 1))) (CVal.int 3)) (CVal.int 8)) (evalUnOp .deref (evalBinOp .add (evalBinOp .add a_data (CVal.int 1)) (evalUnOp .neg (CVal.int 1))))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_floatobject_c_PyFloat_Unpack2_L2090_fn [a_data, a_le] h = CVal.null))

theorem c_Objects_floatobject_c_PyFloat_Unpack2_L2090_thm : c_Objects_floatobject_c_PyFloat_Unpack2_L2090_spec := by unfold c_Objects_floatobject_c_PyFloat_Unpack2_L2090_spec c_Objects_floatobject_c_PyFloat_Unpack2_L2090_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:44-82` (`framelocalsproxy_getval`). -/
def c_Objects_frameobject_c_framelocalsproxy_getval_L44_fn : CFunc :=
  { name := "framelocalsproxy_getval"
    pyFile := "Objects/frameobject.c"
    lineStart := 44
    lineEnd := 82
    params := ["frame", "co", "i"]
    body := (.seq (.callAssign "fast" "_PyFrame_GetLocalsArray" [(.var "frame")]) (.seq (.callAssign "kind" "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.seq (.callAssign "value" "PyStackRef_AsPyObjectBorrow" [(.index (.var "fast") (.var "i"))]) (.seq (.assignLocal "cell" (.int 0)) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "kind") (.int 128)) (.binop .band (.var "kind") (.int 64))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "value"), (.unop .addr (.var "PyCell_Type"))]) (.assignLocal "cell" (.var "value")) .nop) .nop) (.seq (.ifElse (.binop .ne (.var "cell") (.int 0)) (.callAssign "value" "PyCell_GetRef" [(.var "cell")]) (.exprStmt (.call "Py_XINCREF" [(.var "value")]))) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "value")))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_getval_L44_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal) (o_co : Nat) (i_i : Int),
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [a_frame] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(s_1.2.fields o_co "co_localspluskinds"), (CVal.int i_i)] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(indexVal s_2.2 s_1.1 (CVal.int i_i))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getval_L44_fn [a_frame, (CVal.ptr o_co), (CVal.int i_i)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [a_frame] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(s_1.2.fields o_co "co_localspluskinds"), (CVal.int i_i)] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(indexVal s_2.2 s_1.1 (CVal.int i_i))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 128)) (evalBinOp .band s_2.1 (CVal.int 64)))).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getval_L44_fn [a_frame, (CVal.ptr o_co), (CVal.int i_i)] h = s_3.1)))

theorem c_Objects_frameobject_c_framelocalsproxy_getval_L44_thm : c_Objects_frameobject_c_framelocalsproxy_getval_L44_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_getval_L44_spec c_Objects_frameobject_c_framelocalsproxy_getval_L44_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:96-185` (`framelocalsproxy_getkeyindex`). -/
def c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_fn (fuel : Nat) : CFunc :=
  { name := "framelocalsproxy_getkeyindex"
    pyFile := "Objects/frameobject.c"
    lineStart := 96
    lineEnd := 185
    params := ["frame", "key", "read", "value_ptr"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "co" "_PyFrame_GetCode" [(.field (.var "frame") "f_frame")]) (.seq (.callAssign "key_hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 2))) .nop) (.seq (.assignLocal "found" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nlocalsplus")) (.seq (.seq (.assignLocal "name" (.index (.field (.field (.var "co") "co_localsplusnames") "ob_item") (.var "i"))) (.ifElse (.binop .eq (.var "name") (.var "key")) (.seq (.ifElse (.var "read") (.seq (.callAssign "value" "framelocalsproxy_getval" [(.field (.var "frame") "f_frame"), (.var "co"), (.var "i")]) (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.ifElse (.binop .ne (.var "value_ptr") (.int 0)) (.exprStmt (.var "value")) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) (.ret (.var "i"))) .nop)) (.ifElse (.unop .not (.binop .band (.call "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.int 16))) (.ret (.var "i")) .nop)) (.assignLocal "found" (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.var "found") (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nlocalsplus")) (.seq (.seq (.assignLocal "name" (.index (.field (.field (.var "co") "co_localsplusnames") "ob_item") (.var "i"))) (.seq (.callAssign "name_hash" "PyObject_Hash" [(.var "name")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "name_hash") (.var "key_hash")) .nop .nop) (.seq (.callAssign "same" "PyObject_RichCompareBool" [(.var "name"), (.var "key"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "same") (.int 0)) (.ret (.unop .neg (.int 2))) .nop) (.ifElse (.var "same") (.ifElse (.var "read") (.seq (.callAssign "value" "framelocalsproxy_getval" [(.field (.var "frame") "f_frame"), (.var "co"), (.var "i")]) (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.ifElse (.binop .ne (.var "value_ptr") (.int 0)) (.exprStmt (.var "value")) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) (.ret (.var "i"))) .nop)) (.ifElse (.unop .not (.binop .band (.call "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.int 16))) (.ret (.var "i")) .nop)) .nop))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1))))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_frame : Nat) (a_key : CVal) (a_read : CVal) (a_value_ptr : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h; let s_2 := defaultCEnv "PyObject_Hash" [a_key] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_fn (fuel + 2)) [(CVal.ptr o_frame), a_key, a_read, a_value_ptr] h = (evalUnOp .neg (CVal.int 2))))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h; let s_2 := defaultCEnv "PyObject_Hash" [a_key] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → ((CVal.int 0)).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_fn (fuel + 2)) [(CVal.ptr o_frame), a_key, a_read, a_value_ptr] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_thm : c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_spec c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:247-321` (`framelocalsproxy_setitem`). -/
def c_Objects_frameobject_c_framelocalsproxy_setitem_L247_fn : CFunc :=
  { name := "framelocalsproxy_setitem"
    pyFile := "Objects/frameobject.c"
    lineStart := 247
    lineEnd := 321
    params := ["self", "key", "value"]
    body := (.seq (.assignLocal "frame" (.field (.var "self") "frame")) (.seq (.callAssign "fast" "_PyFrame_GetLocalsArray" [(.field (.var "frame") "f_frame")]) (.seq (.callAssign "co" "_PyFrame_GetCode" [(.field (.var "frame") "f_frame")]) (.seq (.callAssign "i" "framelocalsproxy_getkeyindex" [(.var "frame"), (.var "key"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "i") (.unop .neg (.int 2))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ge (.var "i") (.int 0)) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot remove local variables from FrameLocalsProxy")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "kind" "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.seq (.assignLocal "oldvalue" (.index (.var "fast") (.var "i"))) (.seq (.assignLocal "cell" (.int 0)) (.seq (.ifElse (.binop .eq (.var "kind") (.int 128)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "cell" "PyStackRef_AsPyObjectBorrow" [(.var "oldvalue")])) (.ifElse (.binop .and (.binop .band (.var "kind") (.int 64)) (.unop .not (.binop .eq (.field (.var "oldvalue") "bits") (.int 1)))) (.seq (.callAssign "as_obj" "PyStackRef_AsPyObjectBorrow" [(.var "oldvalue")]) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "as_obj"), (.unop .addr (.var "PyCell_Type"))]) (.assignLocal "cell" (.var "as_obj")) .nop)) .nop)) (.seq (.ifElse (.binop .ne (.var "cell") (.int 0)) (.seq (.exprStmt (.call "Py_XINCREF" [(.var "value")])) (.exprStmt (.call "PyCell_SetTakeRef" [(.var "cell"), (.var "value")]))) (.ifElse (.binop .ne (.var "value") (.call "PyStackRef_AsPyObjectBorrow" [(.var "oldvalue")])) (.seq (.callAssign "old_obj" "PyStackRef_AsPyObjectBorrow" [(.index (.var "fast") (.var "i"))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "old_obj") (.int 0)) (.unop .not (.call "_Py_IsImmortal" [(.var "old_obj")]))) (.seq (.ifElse (.binop .lt (.call "add_overwritten_fast_local" [(.var "frame"), (.var "old_obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "PyStackRef_CLOSE" [(.index (.var "fast") (.var "i"))]))) .nop) (.assignIndex (.var "fast") (.var "i") (.call "_PyStackRef_FromPyObjectNew" [(.var "value")])))) .nop)) (.ret (.int 0)))))))) .nop) (.seq (.assignLocal "extra" (.field (.var "frame") "f_extra_locals")) (.seq (.ifElse (.binop .eq (.var "extra") (.int 0)) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetKeyError" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "extra" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "extra") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignField (.var "frame") "f_extra_locals" (.var "extra"))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.call "PyDict_DelItem" [(.var "extra"), (.var "key")])) (.ret (.call "PyDict_SetItem" [(.var "extra"), (.var "key"), (.var "value")])))))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_setitem_L247_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [(fieldVal s_1.2 (h.fields o_self "frame") "f_frame")] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_setitem_L247_fn [(CVal.ptr o_self), a_key, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetLocalsArray" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [(fieldVal s_1.2 (h.fields o_self "frame") "f_frame")] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_setitem_L247_fn [(CVal.ptr o_self), a_key, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_setitem_L247_fn [(CVal.ptr o_self), a_key, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_frameobject_c_framelocalsproxy_setitem_L247_thm : c_Objects_frameobject_c_framelocalsproxy_setitem_L247_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_setitem_L247_spec c_Objects_frameobject_c_framelocalsproxy_setitem_L247_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:324-370` (`framelocalsproxy_merge`). -/
def c_Objects_frameobject_c_framelocalsproxy_merge_L324_fn (fuel : Nat) : CFunc :=
  { name := "framelocalsproxy_merge"
    pyFile := "Objects/frameobject.c"
    lineStart := 324
    lineEnd := 370
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "other")]), (.binop .shl (.int 1) (.int 29))])) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrameLocalsProxy_Type"))]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "keys" "PyMapping_Keys" [(.var "other")]) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "iter" "PyObject_GetIter" [(.var "keys")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keys")])) (.seq (.ifElse (.binop .eq (.var "iter") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "key" (.int 0)) (.seq (.assignLocal "value" (.int 0)) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "iter")]) (.int 0)) (.seq (.callAssign "value" "PyObject_GetItem" [(.var "other"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iter")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .lt (.call "framelocalsproxy_setitem" [(.var "self"), (.var "key"), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iter")])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.exprStmt (.call "Py_DECREF" [(.var "value")]))))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iter")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_merge_L324_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_other] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_merge_L324_fn (fuel + 2)) [a_self, a_other] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_other] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyMapping_Keys" [a_other] s_3.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_merge_L324_fn (fuel + 2)) [a_self, a_other] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_frameobject_c_framelocalsproxy_merge_L324_thm : c_Objects_frameobject_c_framelocalsproxy_merge_L324_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_merge_L324_spec c_Objects_frameobject_c_framelocalsproxy_merge_L324_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:484-512` (`framelocalsproxy_richcompare`). -/
def c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_fn : CFunc :=
  { name := "framelocalsproxy_richcompare"
    pyFile := "Objects/frameobject.c"
    lineStart := 484
    lineEnd := 512
    params := ["lhs", "rhs", "op"]
    body := (.seq (.assignLocal "self" (.var "lhs")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "rhs"), (.unop .addr (.var "PyFrameLocalsProxy_Type"))]) (.seq (.assignLocal "other" (.var "rhs")) (.seq (.assignLocal "result" (.binop .eq (.field (.var "self") "frame") (.field (.var "other") "frame"))) (.ifElse (.binop .eq (.var "op") (.int 2)) (.ret (.call "PyBool_FromLong" [(.var "result")])) (.ifElse (.binop .eq (.var "op") (.int 3)) (.ret (.call "PyBool_FromLong" [(.unop .not (.var "result"))])) .nop)))) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "rhs")]), (.binop .shl (.int 1) (.int 29))]) (.seq (.callAssign "dct" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dct") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "dct"), (.var "lhs")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dct")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyObject_RichCompare" [(.var "dct"), (.var "rhs"), (.var "op")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dct")])) (.ret (.var "result"))))))) .nop)) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))))) }

def c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_spec : Prop :=
  ∀ (h : CHeap) (o_lhs : Nat) (o_rhs : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_rhs), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → ((evalBinOp .eq a_op (CVal.int 2))).truthy = false → ((evalBinOp .eq a_op (CVal.int 3))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_fn [(CVal.ptr o_lhs), (CVal.ptr o_rhs), a_op] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_rhs), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyBool_FromLong" [(evalBinOp .eq (s_1.2.fields o_lhs "frame") (s_1.2.fields o_rhs "frame"))] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq a_op (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_fn [(CVal.ptr o_lhs), (CVal.ptr o_rhs), a_op] h = s_2.1)))

theorem c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_thm : c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_spec c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:543-565` (`framelocalsproxy_or`). -/
def c_Objects_frameobject_c_framelocalsproxy_or_L543_fn : CFunc :=
  { name := "framelocalsproxy_or"
    pyFile := "Objects/frameobject.c"
    lineStart := 543
    lineEnd := 565
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "other")]), (.binop .shl (.int 1) (.int 29))])) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrameLocalsProxy_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "result" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "result"), (.var "self")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "result"), (.var "other")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))) }

def c_Objects_frameobject_c_framelocalsproxy_or_L543_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_other] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_or_L543_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_other] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_New" [] s_3.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_or_L543_fn [a_self, a_other] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_framelocalsproxy_or_L543_thm : c_Objects_frameobject_c_framelocalsproxy_or_L543_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_or_L543_spec c_Objects_frameobject_c_framelocalsproxy_or_L543_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:735-760` (`framelocalsproxy_get`). -/
def c_Objects_frameobject_c_framelocalsproxy_get_L735_fn : CFunc :=
  { name := "framelocalsproxy_get"
    pyFile := "Objects/frameobject.c"
    lineStart := 735
    lineEnd := 760
    params := ["self", "args", "nargs"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "nargs") (.int 1)) (.binop .gt (.var "nargs") (.int 2))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "get expected 1 or 2 arguments")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "key" (.index (.var "args") (.int 0))) (.seq (.assignLocal "default_value" (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 2)) (.assignLocal "default_value" (.index (.var "args") (.int 1))) .nop) (.seq (.callAssign "result" "framelocalsproxy_getitem" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyError")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.call "_Py_XNewRef" [(.var "default_value")]))) .nop) (.ret (.int 0))) .nop) (.ret (.var "result")))))))) }

def c_Objects_frameobject_c_framelocalsproxy_get_L735_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal),
    (((evalBinOp .or (evalBinOp .lt a_nargs (CVal.int 1)) (evalBinOp .gt a_nargs (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_get_L735_fn [a_self, (CVal.ptr o_args), a_nargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_get_L735_fn [a_self, (CVal.ptr o_args), a_nargs] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getitem" [a_self, (h.arr o_args 0)] h; (((evalBinOp .or (evalBinOp .lt a_nargs (CVal.int 1)) (evalBinOp .gt a_nargs (CVal.int 2)))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 2))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_get_L735_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_1.1)))

theorem c_Objects_frameobject_c_framelocalsproxy_get_L735_thm : c_Objects_frameobject_c_framelocalsproxy_get_L735_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_get_L735_spec c_Objects_frameobject_c_framelocalsproxy_get_L735_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:763-791` (`framelocalsproxy_setdefault`). -/
def c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_fn : CFunc :=
  { name := "framelocalsproxy_setdefault"
    pyFile := "Objects/frameobject.c"
    lineStart := 763
    lineEnd := 791
    params := ["self", "args", "nargs"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "nargs") (.int 1)) (.binop .gt (.var "nargs") (.int 2))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "setdefault expected 1 or 2 arguments")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "key" (.index (.var "args") (.int 0))) (.seq (.assignLocal "default_value" (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 2)) (.assignLocal "default_value" (.index (.var "args") (.int 1))) .nop) (.seq (.callAssign "result" "framelocalsproxy_getitem" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyError")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.ifElse (.binop .lt (.call "framelocalsproxy_setitem" [(.var "self"), (.var "key"), (.var "default_value")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_XNewRef" [(.var "default_value")])))) .nop) (.ret (.int 0))) .nop) (.ret (.var "result")))))))) }

def c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal),
    (((evalBinOp .or (evalBinOp .lt a_nargs (CVal.int 1)) (evalBinOp .gt a_nargs (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_fn [a_self, (CVal.ptr o_args), a_nargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_fn [a_self, (CVal.ptr o_args), a_nargs] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getitem" [a_self, (h.arr o_args 0)] h; (((evalBinOp .or (evalBinOp .lt a_nargs (CVal.int 1)) (evalBinOp .gt a_nargs (CVal.int 2)))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 2))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_1.1)))

theorem c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_thm : c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_spec c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-dictobject-c-dictitems-xor-lock-held-L6761"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictitems_xor_lock_held"]
    statement := "dictitems_xor_lock_held satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/dictobject.c:6761-6844"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_spec
    thm := some ``c_Objects_dictobject_c_dictitems_xor_lock_held_L6761_thm },
  { id := "c-wp-Objects-dictobject-c-dictviews-isdisjoint-L6904"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictviews_isdisjoint"]
    statement := "dictviews_isdisjoint satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/dictobject.c:6904-6952"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictviews_isdisjoint_L6904_spec
    thm := some ``c_Objects_dictobject_c_dictviews_isdisjoint_L6904_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-IsInstanceDictEmpty-L7670"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_IsInstanceDictEmpty"]
    statement := "_PyObject_IsInstanceDictEmpty satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/dictobject.c:7670-7701"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_spec
    thm := some ``c_Objects_dictobject_c__PyObject_IsInstanceDictEmpty_L7670_thm },
  { id := "c-wp-Objects-dictobject-c-clear-inline-values-L7729"
    pyFile := "Objects/dictobject.c"
    pyFns := ["clear_inline_values"]
    statement := "clear_inline_values satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/dictobject.c:7729-7737"
    status := .proven
    prop := ``c_Objects_dictobject_c_clear_inline_values_L7729_spec
    thm := some ``c_Objects_dictobject_c_clear_inline_values_L7729_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-ClearManagedDict-L7943"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyObject_ClearManagedDict"]
    statement := "PyObject_ClearManagedDict satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/dictobject.c:7943-7984"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_spec
    thm := some ``c_Objects_dictobject_c_PyObject_ClearManagedDict_L7943_thm },
  { id := "c-wp-Objects-dictobject-c-frozendict-pair-hash-L8371"
    pyFile := "Objects/dictobject.c"
    pyFns := ["frozendict_pair_hash"]
    statement := "frozendict_pair_hash satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/dictobject.c:8371-8398"
    status := .proven
    prop := ``c_Objects_dictobject_c_frozendict_pair_hash_L8371_spec
    thm := some ``c_Objects_dictobject_c_frozendict_pair_hash_L8371_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-new-impl-L366"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_new_impl"]
    statement := "reversed_new_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/enumobject.c:366-407"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_new_impl_L366_spec
    thm := some ``c_Objects_enumobject_c_reversed_new_impl_L366_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-next-L443"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_next"]
    statement := "reversed_next satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/enumobject.c:443-464"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_next_L443_spec
    thm := some ``c_Objects_enumobject_c_reversed_next_L443_thm },
  { id := "c-wp-Objects-exceptions-c-BaseExceptionGroup-split-impl-L1440"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseExceptionGroup_split_impl"]
    statement := "BaseExceptionGroup_split_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/exceptions.c:1440-1463"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_spec
    thm := some ``c_Objects_exceptions_c_BaseExceptionGroup_split_impl_L1440_thm },
  { id := "c-wp-Objects-exceptions-c-ImportError-repr-L1928"
    pyFile := "Objects/exceptions.c"
    pyFns := ["ImportError_repr"]
    statement := "ImportError_repr satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/exceptions.c:1928-1981"
    status := .proven
    prop := ``c_Objects_exceptions_c_ImportError_repr_L1928_spec
    thm := some ``c_Objects_exceptions_c_ImportError_repr_L1928_thm },
  { id := "c-wp-Objects-exceptions-c-OSError-new-L2204"
    pyFile := "Objects/exceptions.c"
    pyFns := ["OSError_new"]
    statement := "OSError_new satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/exceptions.c:2204-2269"
    status := .proven
    prop := ``c_Objects_exceptions_c_OSError_new_L2204_spec
    thm := some ``c_Objects_exceptions_c_OSError_new_L2204_thm },
  { id := "c-wp-Objects-exceptions-c-OSError-reduce-L2393"
    pyFile := "Objects/exceptions.c"
    pyFns := ["OSError_reduce"]
    statement := "OSError_reduce satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/exceptions.c:2393-2431"
    status := .proven
    prop := ``c_Objects_exceptions_c_OSError_reduce_L2393_spec
    thm := some ``c_Objects_exceptions_c_OSError_reduce_L2393_thm },
  { id := "c-wp-Objects-exceptions-c-PyUnicodeError-GetParams-L3383"
    pyFile := "Objects/exceptions.c"
    pyFns := ["_PyUnicodeError_GetParams"]
    statement := "_PyUnicodeError_GetParams satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/exceptions.c:3383-3431"
    status := .proven
    prop := ``c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_spec
    thm := some ``c_Objects_exceptions_c__PyUnicodeError_GetParams_L3383_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-GetLine-L54"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_GetLine"]
    statement := "PyFile_GetLine satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/fileobject.c:54-102"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_GetLine_L54_spec
    thm := some ``c_Objects_fileobject_c_PyFile_GetLine_L54_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-WriteObject-L107"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_WriteObject"]
    statement := "PyFile_WriteObject satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/fileobject.c:107-134"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_WriteObject_L107_spec
    thm := some ``c_Objects_fileobject_c_PyFile_WriteObject_L107_thm },
  { id := "c-wp-Objects-fileobject-c-PyObject-AsFileDescriptor-L167"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyObject_AsFileDescriptor"]
    statement := "PyObject_AsFileDescriptor satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/fileobject.c:167-217"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_spec
    thm := some ``c_Objects_fileobject_c_PyObject_AsFileDescriptor_L167_thm },
  { id := "c-wp-Objects-fileobject-c-stdprinter-write-L308"
    pyFile := "Objects/fileobject.c"
    pyFns := ["stdprinter_write"]
    statement := "stdprinter_write satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/fileobject.c:308-358"
    status := .proven
    prop := ``c_Objects_fileobject_c_stdprinter_write_L308_spec
    thm := some ``c_Objects_fileobject_c_stdprinter_write_L308_thm },
  { id := "c-wp-Objects-floatobject-c-float-from-string-inner-L140"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float_from_string_inner"]
    statement := "float_from_string_inner satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/floatobject.c:140-177"
    status := .proven
    prop := ``c_Objects_floatobject_c_float_from_string_inner_L140_spec
    thm := some ``c_Objects_floatobject_c_float_from_string_inner_L140_thm },
  { id := "c-wp-Objects-floatobject-c-float-round-impl-L1024"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float___round___impl"]
    statement := "float___round___impl satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/floatobject.c:1024-1066"
    status := .proven
    prop := ``c_Objects_floatobject_c_float___round___impl_L1024_spec
    thm := some ``c_Objects_floatobject_c_float___round___impl_L1024_thm },
  { id := "c-wp-Objects-floatobject-c-float-hex-impl-L1154"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float_hex_impl"]
    statement := "float_hex_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/floatobject.c:1154-1205"
    status := .proven
    prop := ``c_Objects_floatobject_c_float_hex_impl_L1154_spec
    thm := some ``c_Objects_floatobject_c_float_hex_impl_L1154_thm },
  { id := "c-wp-Objects-floatobject-c-PyFloat-Pack2-L1895"
    pyFile := "Objects/floatobject.c"
    pyFns := ["PyFloat_Pack2"]
    statement := "PyFloat_Pack2 satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Objects/floatobject.c:1895-2000"
    status := .proven
    prop := ``c_Objects_floatobject_c_PyFloat_Pack2_L1895_spec
    thm := some ``c_Objects_floatobject_c_PyFloat_Pack2_L1895_thm },
  { id := "c-wp-Objects-floatobject-c-PyFloat-Unpack2-L2090"
    pyFile := "Objects/floatobject.c"
    pyFns := ["PyFloat_Unpack2"]
    statement := "PyFloat_Unpack2 satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/floatobject.c:2090-2143"
    status := .proven
    prop := ``c_Objects_floatobject_c_PyFloat_Unpack2_L2090_spec
    thm := some ``c_Objects_floatobject_c_PyFloat_Unpack2_L2090_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-getval-L44"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_getval"]
    statement := "framelocalsproxy_getval satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:44-82"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_getval_L44_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_getval_L44_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-getkeyindex-L96"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_getkeyindex"]
    statement := "framelocalsproxy_getkeyindex satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/frameobject.c:96-185"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_getkeyindex_L96_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-setitem-L247"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_setitem"]
    statement := "framelocalsproxy_setitem satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/frameobject.c:247-321"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_setitem_L247_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_setitem_L247_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-merge-L324"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_merge"]
    statement := "framelocalsproxy_merge satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/frameobject.c:324-370"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_merge_L324_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_merge_L324_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-richcompare-L484"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_richcompare"]
    statement := "framelocalsproxy_richcompare satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:484-512"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_richcompare_L484_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-or-L543"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_or"]
    statement := "framelocalsproxy_or satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:543-565"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_or_L543_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_or_L543_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-get-L735"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_get"]
    statement := "framelocalsproxy_get satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:735-760"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_get_L735_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_get_L735_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-setdefault-L763"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_setdefault"]
    statement := "framelocalsproxy_setdefault satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/frameobject.c:763-791"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_setdefault_L763_thm }
]

end PyLean.CWP.CWave29t
