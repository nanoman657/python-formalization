import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave1a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_queuemodule.c:496-500` (`_queue_SimpleQueue_qsize_impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_fn : CFunc :=
  { name := "_queue_SimpleQueue_qsize_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 496
    lineEnd := 500
    params := ["self"]
    body := (.ret (.call "RingBuf_Len" [(.unop .addr (.field (.var "self") "buf"))])) }

def c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_fn [(.ptr o_self)] h = (defaultCEnv "RingBuf_Len" [(evalUnOp .addr (h.fields o_self "buf"))] h).1

theorem c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_thm : c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_spec c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:537-540` (`queue_free`). -/
def c_Modules__queuemodule_c_queue_free_L537_fn : CFunc :=
  { name := "queue_free"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 537
    lineEnd := 540
    params := ["m"]
    body := (.exprStmt (.call "queue_clear" [(.var "m")])) }

def c_Modules__queuemodule_c_queue_free_L537_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (callCFuncHeap c_Modules__queuemodule_c_queue_free_L537_fn [a_m] h).fields = ((defaultCEnv "queue_clear" [a_m] h).2).fields ∧
    (callCFuncHeap c_Modules__queuemodule_c_queue_free_L537_fn [a_m] h).exc = ((defaultCEnv "queue_clear" [a_m] h).2).exc

theorem c_Modules__queuemodule_c_queue_free_L537_thm : c_Modules__queuemodule_c_queue_free_L537_spec := by unfold c_Modules__queuemodule_c_queue_free_L537_spec c_Modules__queuemodule_c_queue_free_L537_fn; c_wp

/-- Mirror of `Objects/dictobject.c:265-269` (`split_keys_entry_added`). -/
def c_Objects_dictobject_c_split_keys_entry_added_L265_fn : CFunc :=
  { name := "split_keys_entry_added"
    pyFile := "Objects/dictobject.c"
    lineStart := 265
    lineEnd := 269
    params := ["keys"]
    body := (.seq (.assignField (.var "keys") "dk_usable" (.binop .sub (.field (.var "keys") "dk_usable") (.int 1))) (.assignField (.var "keys") "dk_nentries" (.binop .add (.field (.var "keys") "dk_nentries") (.int 1)))) }

def c_Objects_dictobject_c_split_keys_entry_added_L265_spec : Prop :=
  ∀ (h : CHeap) (o_keys : Nat),
    (callCFuncHeap c_Objects_dictobject_c_split_keys_entry_added_L265_fn [(.ptr o_keys)] h).fields o_keys "dk_usable" = (evalBinOp .sub (h.fields o_keys "dk_usable") (.int 1)) ∧
    (callCFuncHeap c_Objects_dictobject_c_split_keys_entry_added_L265_fn [(.ptr o_keys)] h).fields o_keys "dk_nentries" = (evalBinOp .add ((h.setField o_keys "dk_usable" (evalBinOp .sub (h.fields o_keys "dk_usable") (.int 1))).fields o_keys "dk_nentries") (.int 1)) ∧
    (∀ f' : String, f' ≠ "dk_nentries" → f' ≠ "dk_usable" → (callCFuncHeap c_Objects_dictobject_c_split_keys_entry_added_L265_fn [(.ptr o_keys)] h).fields o_keys f' = h.fields o_keys f')

theorem c_Objects_dictobject_c_split_keys_entry_added_L265_thm : c_Objects_dictobject_c_split_keys_entry_added_L265_spec := by unfold c_Objects_dictobject_c_split_keys_entry_added_L265_spec c_Objects_dictobject_c_split_keys_entry_added_L265_fn; c_wp

/-- Mirror of `Objects/dictobject.c:441-444` (`unicode_get_hash`). -/
def c_Objects_dictobject_c_unicode_get_hash_L441_fn : CFunc :=
  { name := "unicode_get_hash"
    pyFile := "Objects/dictobject.c"
    lineStart := 441
    lineEnd := 444
    params := ["o"]
    body := (.ret (.call "PyUnstable_Unicode_GET_CACHED_HASH" [(.var "o")])) }

def c_Objects_dictobject_c_unicode_get_hash_L441_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    callCFuncRet c_Objects_dictobject_c_unicode_get_hash_L441_fn [a_o] h = (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_o] h).1

theorem c_Objects_dictobject_c_unicode_get_hash_L441_thm : c_Objects_dictobject_c_unicode_get_hash_L441_spec := by unfold c_Objects_dictobject_c_unicode_get_hash_L441_spec c_Objects_dictobject_c_unicode_get_hash_L441_fn; c_wp

/-- Mirror of `Objects/dictobject.c:663-669` (`get_index_from_order`). -/
def c_Objects_dictobject_c_get_index_from_order_L663_fn : CFunc :=
  { name := "get_index_from_order"
    pyFile := "Objects/dictobject.c"
    lineStart := 663
    lineEnd := 669
    params := ["mp", "i"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "array" "get_insertion_order_array" [(.field (.var "mp") "ma_values")]) (.ret (.index (.var "array") (.var "i")))))) }

def c_Objects_dictobject_c_get_index_from_order_L663_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat) (i_i : Int),
    callCFuncRet c_Objects_dictobject_c_get_index_from_order_L663_fn [(.ptr o_mp), (.int i_i)] h = (match (defaultCEnv "get_insertion_order_array" [(h.fields o_mp "ma_values")] h).1, (.int i_i) with | CVal.ptr o, CVal.int i => (defaultCEnv "get_insertion_order_array" [(h.fields o_mp "ma_values")] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])

theorem c_Objects_dictobject_c_get_index_from_order_L663_thm : c_Objects_dictobject_c_get_index_from_order_L663_spec := by unfold c_Objects_dictobject_c_get_index_from_order_L663_spec c_Objects_dictobject_c_get_index_from_order_L663_fn; c_wp

/-- Mirror of `Objects/dictobject.c:867-874` (`values_size_from_count`). -/
def c_Objects_dictobject_c_values_size_from_count_L867_fn : CFunc :=
  { name := "values_size_from_count"
    pyFile := "Objects/dictobject.c"
    lineStart := 867
    lineEnd := 874
    params := ["count"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "suffix_size" (.binop .band (.binop .add (.var "count") (.binop .sub (.opaque "sizeof_PyObject__" []) (.int 1))) (.unop .bnot (.binop .sub (.opaque "sizeof_PyObject__" []) (.int 1))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .add (.binop .mul (.binop .add (.var "count") (.int 1)) (.opaque "sizeof_PyObject__" [])) (.var "suffix_size"))))))) }

def c_Objects_dictobject_c_values_size_from_count_L867_spec : Prop :=
  ∀ (h : CHeap) (a_count : CVal),
    callCFuncRet c_Objects_dictobject_c_values_size_from_count_L867_fn [a_count] h = (evalBinOp .add (evalBinOp .mul (evalBinOp .add a_count (.int 1)) (.opaque "sizeof_PyObject__" [])) (evalBinOp .band (evalBinOp .add a_count (evalBinOp .sub (.opaque "sizeof_PyObject__" []) (.int 1))) (evalUnOp .bnot (evalBinOp .sub (.opaque "sizeof_PyObject__" []) (.int 1)))))

theorem c_Objects_dictobject_c_values_size_from_count_L867_thm : c_Objects_dictobject_c_values_size_from_count_L867_spec := by unfold c_Objects_dictobject_c_values_size_from_count_L867_spec c_Objects_dictobject_c_values_size_from_count_L867_fn; c_wp

/-- Mirror of `Objects/dictobject.c:879-891` (`new_values`). -/
def c_Objects_dictobject_c_new_values_L879_fn : CFunc :=
  { name := "new_values"
    pyFile := "Objects/dictobject.c"
    lineStart := 879
    lineEnd := 891
    params := ["size"]
    body := (.seq (.callAssign "n" "values_size_from_count" [(.var "size")]) (.seq (.callAssign "res" "PyMem_Malloc" [(.var "n")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "res") "embedded" (.int 0)) (.seq (.assignField (.var "res") "size" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "res") "capacity" (.var "size")) (.ret (.var "res"))))))))) }

def c_Objects_dictobject_c_new_values_L879_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(defaultCEnv "values_size_from_count" [a_size] h).1] (defaultCEnv "values_size_from_count" [a_size] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_values_L879_fn [a_size] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(defaultCEnv "values_size_from_count" [a_size] h).1] (defaultCEnv "values_size_from_count" [a_size] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_new_values_L879_fn [a_size] h = (defaultCEnv "PyMem_Malloc" [(defaultCEnv "values_size_from_count" [a_size] h).1] (defaultCEnv "values_size_from_count" [a_size] h).2).1))

theorem c_Objects_dictobject_c_new_values_L879_thm : c_Objects_dictobject_c_new_values_L879_spec := by unfold c_Objects_dictobject_c_new_values_L879_spec c_Objects_dictobject_c_new_values_L879_fn; c_wp

/-- Mirror of `Objects/dictobject.c:964-969` (`new_frozendict_untracked`). -/
def c_Objects_dictobject_c_new_frozendict_untracked_L964_fn : CFunc :=
  { name := "new_frozendict_untracked"
    pyFile := "Objects/dictobject.c"
    lineStart := 964
    lineEnd := 969
    params := ["keys", "values", "used", "free_values_on_failure"]
    body := (.seq (.callAssign "mp" "_PyObject_GC_New" [(.unop .addr (.var "PyFrozenDict_Type"))]) (.ret (.call "new_dict_impl" [(.var "mp"), (.var "keys"), (.var "values"), (.var "used"), (.var "free_values_on_failure"), (.int 1), (.int 0)]))) }

def c_Objects_dictobject_c_new_frozendict_untracked_L964_spec : Prop :=
  ∀ (h : CHeap) (a_keys : CVal) (a_values : CVal) (a_used : CVal) (a_free_values_on_failure : CVal),
    callCFuncRet c_Objects_dictobject_c_new_frozendict_untracked_L964_fn [a_keys, a_values, a_used, a_free_values_on_failure] h = (defaultCEnv "new_dict_impl" [(defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1, a_keys, a_values, a_used, a_free_values_on_failure, (.int 1), (.int 0)] (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).2).1

theorem c_Objects_dictobject_c_new_frozendict_untracked_L964_thm : c_Objects_dictobject_c_new_frozendict_untracked_L964_spec := by unfold c_Objects_dictobject_c_new_frozendict_untracked_L964_spec c_Objects_dictobject_c_new_frozendict_untracked_L964_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1053-1057` (`PyDict_New`). -/
def c_Objects_dictobject_c_PyDict_New_L1053_fn : CFunc :=
  { name := "PyDict_New"
    pyFile := "Objects/dictobject.c"
    lineStart := 1053
    lineEnd := 1057
    params := []
    body := (.ret (.call "new_dict" [(.unop .addr (.var "empty_keys_struct")), (.int 0), (.int 0), (.int 0)])) }

def c_Objects_dictobject_c_PyDict_New_L1053_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_dictobject_c_PyDict_New_L1053_fn [] h = (defaultCEnv "new_dict" [(evalUnOp .addr .null), (.int 0), (.int 0), (.int 0)] h).1

theorem c_Objects_dictobject_c_PyDict_New_L1053_thm : c_Objects_dictobject_c_PyDict_New_L1053_spec := by unfold c_Objects_dictobject_c_PyDict_New_L1053_spec c_Objects_dictobject_c_PyDict_New_L1053_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1176-1179` (`unicodekeys_lookup_unicode`). -/
def c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_fn : CFunc :=
  { name := "unicodekeys_lookup_unicode"
    pyFile := "Objects/dictobject.c"
    lineStart := 1176
    lineEnd := 1179
    params := ["dk", "key", "hash"]
    body := (.ret (.call "do_lookup" [(.int 0), (.var "dk"), (.var "key"), (.var "hash"), (.var "compare_unicode_unicode")])) }

def c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_spec : Prop :=
  ∀ (h : CHeap) (a_dk : CVal) (a_key : CVal) (a_hash : CVal),
    callCFuncRet c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_fn [a_dk, a_key, a_hash] h = (defaultCEnv "do_lookup" [(.int 0), a_dk, a_key, a_hash, .null] h).1

theorem c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_thm : c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_spec := by unfold c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_spec c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1216-1219` (`check_keys_unicode`). -/
def c_Objects_dictobject_c_check_keys_unicode_L1216_fn : CFunc :=
  { name := "check_keys_unicode"
    pyFile := "Objects/dictobject.c"
    lineStart := 1216
    lineEnd := 1219
    params := ["dk", "key"]
    body := (.ret (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "key"), (.unop .addr (.var "PyUnicode_Type"))]) (.binop .ne (.field (.var "dk") "dk_kind") (.var "DICT_KEYS_GENERAL")))) }

def c_Objects_dictobject_c_check_keys_unicode_L1216_spec : Prop :=
  ∀ (h : CHeap) (o_dk : Nat) (a_key : CVal),
    callCFuncRet c_Objects_dictobject_c_check_keys_unicode_L1216_fn [(.ptr o_dk), a_key] h = (evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr .null)] h).1 (evalBinOp .ne ((defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr .null)] h).2.fields o_dk "dk_kind") .null))

theorem c_Objects_dictobject_c_check_keys_unicode_L1216_thm : c_Objects_dictobject_c_check_keys_unicode_L1216_spec := by unfold c_Objects_dictobject_c_check_keys_unicode_L1216_spec c_Objects_dictobject_c_check_keys_unicode_L1216_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1222-1231` (`hash_unicode_key`). -/
def c_Objects_dictobject_c_hash_unicode_key_L1222_fn : CFunc :=
  { name := "hash_unicode_key"
    pyFile := "Objects/dictobject.c"
    lineStart := 1222
    lineEnd := 1231
    params := ["key"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "unicode_get_hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.callAssign "hash" "tp_hash" [(.var "key")]) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.ret (.var "hash"))))) }

def c_Objects_dictobject_c_hash_unicode_key_L1222_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "unicode_get_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_hash_unicode_key_L1222_fn [a_key] h = (defaultCEnv "tp_hash" [a_key] (defaultCEnv "unicode_get_hash" [a_key] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "unicode_get_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c_hash_unicode_key_L1222_fn [a_key] h = (defaultCEnv "unicode_get_hash" [a_key] h).1))

theorem c_Objects_dictobject_c_hash_unicode_key_L1222_thm : c_Objects_dictobject_c_hash_unicode_key_L1222_spec := by unfold c_Objects_dictobject_c_hash_unicode_key_L1222_spec c_Objects_dictobject_c_hash_unicode_key_L1222_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1240-1260` (`unicodekeys_lookup_split`). -/
def c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_fn : CFunc :=
  { name := "unicodekeys_lookup_split"
    pyFile := "Objects/dictobject.c"
    lineStart := 1240
    lineEnd := 1260
    params := ["dk", "key", "hash"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ix" "unicodekeys_lookup_unicode" [(.var "dk"), (.var "key"), (.var "hash")]) (.ret (.var "ix"))))) }

def c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_spec : Prop :=
  ∀ (h : CHeap) (a_dk : CVal) (a_key : CVal) (a_hash : CVal),
    callCFuncRet c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_fn [a_dk, a_key, a_hash] h = (defaultCEnv "unicodekeys_lookup_unicode" [a_dk, a_key, a_hash] h).1

theorem c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_thm : c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_spec := by unfold c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_spec c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1269-1276` (`_PyDictKeys_StringLookup`). -/
def c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_fn : CFunc :=
  { name := "_PyDictKeys_StringLookup"
    pyFile := "Objects/dictobject.c"
    lineStart := 1269
    lineEnd := 1276
    params := ["dk", "key"]
    body := (.seq (.ifElse (.unop .not (.call "check_keys_unicode" [(.var "dk"), (.var "key")])) (.ret (.unop .neg (.int 3))) .nop) (.seq (.callAssign "hash" "hash_unicode_key" [(.var "key")]) (.ret (.call "unicodekeys_lookup_unicode" [(.var "dk"), (.var "key"), (.var "hash")])))) }

def c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_spec : Prop :=
  ∀ (h : CHeap) (a_dk : CVal) (a_key : CVal),
    (((evalUnOp .not (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).1)).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_fn [a_dk, a_key] h = (evalUnOp .neg (.int 3)))) ∧
    (((evalUnOp .not (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).1)).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_fn [a_dk, a_key] h = (defaultCEnv "unicodekeys_lookup_unicode" [a_dk, a_key, (defaultCEnv "hash_unicode_key" [a_key] (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).2).1] (defaultCEnv "hash_unicode_key" [a_key] (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).2).2).1))

theorem c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_thm : c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_spec := by unfold c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_spec c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1279-1291` (`_PyDictKeys_StringLookupAndVersion`). -/
def c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_fn : CFunc :=
  { name := "_PyDictKeys_StringLookupAndVersion"
    pyFile := "Objects/dictobject.c"
    lineStart := 1279
    lineEnd := 1291
    params := ["dk", "key", "version"]
    body := (.seq (.ifElse (.unop .not (.call "check_keys_unicode" [(.var "dk"), (.var "key")])) (.ret (.unop .neg (.int 3))) .nop) (.seq (.callAssign "hash" "hash_unicode_key" [(.var "key")]) (.seq (.callAssign "ix" "unicodekeys_lookup_unicode" [(.var "dk"), (.var "key"), (.var "hash")]) (.seq (.exprStmt (.call "_PyDictKeys_GetVersionForCurrentState" [(.call "_PyInterpreterState_GET" []), (.var "dk")])) (.ret (.var "ix")))))) }

def c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_spec : Prop :=
  ∀ (h : CHeap) (a_dk : CVal) (a_key : CVal) (a_version : CVal),
    (((evalUnOp .not (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).1)).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_fn [a_dk, a_key, a_version] h = (evalUnOp .neg (.int 3)))) ∧
    (((evalUnOp .not (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).1)).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_fn [a_dk, a_key, a_version] h = (defaultCEnv "unicodekeys_lookup_unicode" [a_dk, a_key, (defaultCEnv "hash_unicode_key" [a_key] (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).2).1] (defaultCEnv "hash_unicode_key" [a_key] (defaultCEnv "check_keys_unicode" [a_dk, a_key] h).2).2).1))

theorem c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_thm : c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_spec := by unfold c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_spec c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1297-1310` (`_PyDictKeys_StringLookupSplit`). -/
def c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn : CFunc :=
  { name := "_PyDictKeys_StringLookupSplit"
    pyFile := "Objects/dictobject.c"
    lineStart := 1297
    lineEnd := 1310
    params := ["dk", "key"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "unicode_get_hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.callAssign "hash" "tp_hash" [(.var "key")]) (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .neg (.int 3)))) .nop)) .nop) (.ret (.call "unicodekeys_lookup_split" [(.var "dk"), (.var "key"), (.var "hash")])))))) }

def c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_spec : Prop :=
  ∀ (h : CHeap) (a_dk : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "unicode_get_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → ((evalBinOp .eq (defaultCEnv "tp_hash" [a_key] (defaultCEnv "unicode_get_hash" [a_key] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn [a_dk, a_key] h).exc = none ∧ callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn [a_dk, a_key] h = (evalUnOp .neg (.int 3)))) ∧
    (((evalBinOp .eq (defaultCEnv "unicode_get_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → ((evalBinOp .eq (defaultCEnv "tp_hash" [a_key] (defaultCEnv "unicode_get_hash" [a_key] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn [a_dk, a_key] h = (defaultCEnv "unicodekeys_lookup_split" [a_dk, a_key, (defaultCEnv "tp_hash" [a_key] (defaultCEnv "unicode_get_hash" [a_key] h).2).1] (defaultCEnv "tp_hash" [a_key] (defaultCEnv "unicode_get_hash" [a_key] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "unicode_get_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn [a_dk, a_key] h = (defaultCEnv "unicodekeys_lookup_split" [a_dk, a_key, (defaultCEnv "unicode_get_hash" [a_key] h).1] (defaultCEnv "unicode_get_hash" [a_key] h).2).1))

theorem c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_thm : c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_spec := by unfold c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_spec c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1726-1731` (`_Py_dict_lookup_threadsafe`). -/
def c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_fn : CFunc :=
  { name := "_Py_dict_lookup_threadsafe"
    pyFile := "Objects/dictobject.c"
    lineStart := 1726
    lineEnd := 1731
    params := ["mp", "key", "hash", "value_addr"]
    body := (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.var "value_addr")]) (.seq (.exprStmt (.call "_Py_XNewRef" [(.unop .deref (.var "value_addr"))])) (.ret (.var "ix")))) }

def c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_hash : CVal) (a_value_addr : CVal),
    callCFuncRet c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_fn [a_mp, a_key, a_hash, a_value_addr] h = (defaultCEnv "_Py_dict_lookup" [a_mp, a_key, a_hash, a_value_addr] h).1

theorem c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_thm : c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_spec := by unfold c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_spec c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1734-1745` (`_Py_dict_lookup_threadsafe_stackref`). -/
def c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_fn : CFunc :=
  { name := "_Py_dict_lookup_threadsafe_stackref"
    pyFile := "Objects/dictobject.c"
    lineStart := 1734
    lineEnd := 1745
    params := ["mp", "key", "hash", "value_addr"]
    body := (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.unop .addr (.var "val"))]) (.seq (.ifElse (.binop .eq (.var "val") (.int 0)) (.exprStmt (.var "PyStackRef_NULL")) (.exprStmt (.call "_PyStackRef_FromPyObjectNew" [(.var "val")]))) (.ret (.var "ix")))) }

def c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_hash : CVal) (a_value_addr : CVal),
    (((evalBinOp .eq .null (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_fn [a_mp, a_key, a_hash, a_value_addr] h = (defaultCEnv "_Py_dict_lookup" [a_mp, a_key, a_hash, (evalUnOp .addr .null)] h).1)) ∧
    (((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_fn [a_mp, a_key, a_hash, a_value_addr] h = (defaultCEnv "_Py_dict_lookup" [a_mp, a_key, a_hash, (evalUnOp .addr .null)] h).1))

theorem c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_thm : c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_spec := by unfold c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_spec c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_fn; c_wp

/-- Mirror of `Objects/dictobject.c:1862-1865` (`insertion_resize`). -/
def c_Objects_dictobject_c_insertion_resize_L1862_fn : CFunc :=
  { name := "insertion_resize"
    pyFile := "Objects/dictobject.c"
    lineStart := 1862
    lineEnd := 1865
    params := ["mp", "unicode"]
    body := (.ret (.call "dictresize" [(.var "mp"), (.call "calculate_log2_keysize" [(.binop .mul (.field (.var "mp") "ma_used") (.int 3))]), (.var "unicode")])) }

def c_Objects_dictobject_c_insertion_resize_L1862_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat) (a_unicode : CVal),
    callCFuncRet c_Objects_dictobject_c_insertion_resize_L1862_fn [(.ptr o_mp), a_unicode] h = (defaultCEnv "dictresize" [(.ptr o_mp), (defaultCEnv "calculate_log2_keysize" [(evalBinOp .mul (h.fields o_mp "ma_used") (.int 3))] h).1, a_unicode] (defaultCEnv "calculate_log2_keysize" [(evalBinOp .mul (h.fields o_mp "ma_used") (.int 3))] h).2).1

theorem c_Objects_dictobject_c_insertion_resize_L1862_thm : c_Objects_dictobject_c_insertion_resize_L1862_spec := by unfold c_Objects_dictobject_c_insertion_resize_L1862_spec c_Objects_dictobject_c_insertion_resize_L1862_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2336-2339` (`_PyDict_NewPresized`). -/
def c_Objects_dictobject_c__PyDict_NewPresized_L2336_fn : CFunc :=
  { name := "_PyDict_NewPresized"
    pyFile := "Objects/dictobject.c"
    lineStart := 2336
    lineEnd := 2339
    params := ["minused"]
    body := (.ret (.call "dict_new_presized" [(.var "minused"), (.int 0)])) }

def c_Objects_dictobject_c__PyDict_NewPresized_L2336_spec : Prop :=
  ∀ (h : CHeap) (a_minused : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_NewPresized_L2336_fn [a_minused] h = (defaultCEnv "dict_new_presized" [a_minused, (.int 0)] h).1

theorem c_Objects_dictobject_c__PyDict_NewPresized_L2336_thm : c_Objects_dictobject_c__PyDict_NewPresized_L2336_spec := by unfold c_Objects_dictobject_c__PyDict_NewPresized_L2336_spec c_Objects_dictobject_c__PyDict_NewPresized_L2336_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2434-2439` (`PyDict_GetItem`). -/
def c_Objects_dictobject_c_PyDict_GetItem_L2434_fn : CFunc :=
  { name := "PyDict_GetItem"
    pyFile := "Objects/dictobject.c"
    lineStart := 2434
    lineEnd := 2439
    params := ["op", "key"]
    body := (.ret (.call "dict_getitem" [(.var "op"), (.var "key"), (.str "Exception ignored in PyDict_GetItem(); consider using PyDict_GetItemRef() or PyD")])) }

def c_Objects_dictobject_c_PyDict_GetItem_L2434_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    callCFuncRet c_Objects_dictobject_c_PyDict_GetItem_L2434_fn [a_op, a_key] h = (defaultCEnv "dict_getitem" [a_op, a_key, (.str "Exception ignored in PyDict_GetItem(); consider using PyDict_GetItemRef() or PyD")] h).1

theorem c_Objects_dictobject_c_PyDict_GetItem_L2434_thm : c_Objects_dictobject_c_PyDict_GetItem_L2434_spec := by unfold c_Objects_dictobject_c_PyDict_GetItem_L2434_spec c_Objects_dictobject_c_PyDict_GetItem_L2434_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2442-2460` (`dict_unhashable_type`). -/
def c_Objects_dictobject_c_dict_unhashable_type_L2442_fn : CFunc :=
  { name := "dict_unhashable_type"
    pyFile := "Objects/dictobject.c"
    lineStart := 2442
    lineEnd := 2460
    params := ["op", "key"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "exc"), (.var "PyExc_TypeError")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret .void)) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.assignLocal "errmsg" (.str "cannot use '%T' as a frozendict key (%S)")) (.assignLocal "errmsg" (.str "cannot use '%T' as a dict key (%S)"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "errmsg"), (.var "key"), (.var "exc")])) (.exprStmt (.call "Py_DECREF" [(.var "exc")]))))))) }

def c_Objects_dictobject_c_dict_unhashable_type_L2442_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1)).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict_unhashable_type_L2442_fn [a_op, a_key] h = .void)) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1)).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_dict_unhashable_type_L2442_fn [a_op, a_key] h).exc.isSome = true)) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1)).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1).truthy = false → ((callCFuncHeap c_Objects_dictobject_c_dict_unhashable_type_L2442_fn [a_op, a_key] h).exc.isSome = true))

theorem c_Objects_dictobject_c_dict_unhashable_type_L2442_thm : c_Objects_dictobject_c_dict_unhashable_type_L2442_spec := by unfold c_Objects_dictobject_c_dict_unhashable_type_L2442_spec c_Objects_dictobject_c_dict_unhashable_type_L2442_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2463-2476` (`_PyDict_LookupIndexAndValue`). -/
def c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_fn : CFunc :=
  { name := "_PyDict_LookupIndexAndValue"
    pyFile := "Objects/dictobject.c"
    lineStart := 2463
    lineEnd := 2476
    params := ["mp", "key", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "dict_unhashable_type" [(.var "mp"), (.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.var "value")])))))) }

def c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_fn [a_mp, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_fn [a_mp, a_key, a_value] h = (defaultCEnv "_Py_dict_lookup" [a_mp, a_key, (defaultCEnv "_PyObject_HashFast" [a_key] h).1, a_value] (defaultCEnv "_PyObject_HashFast" [a_key] h).2).1))

theorem c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_thm : c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_spec := by unfold c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_spec c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2479-2483` (`_PyDict_LookupIndex`). -/
def c_Objects_dictobject_c__PyDict_LookupIndex_L2479_fn : CFunc :=
  { name := "_PyDict_LookupIndex"
    pyFile := "Objects/dictobject.c"
    lineStart := 2479
    lineEnd := 2483
    params := ["mp", "key"]
    body := (.ret (.call "_PyDict_LookupIndexAndValue" [(.var "mp"), (.var "key"), (.unop .addr (.var "value"))])) }

def c_Objects_dictobject_c__PyDict_LookupIndex_L2479_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_LookupIndex_L2479_fn [a_mp, a_key] h = (defaultCEnv "_PyDict_LookupIndexAndValue" [a_mp, a_key, (evalUnOp .addr .null)] h).1

theorem c_Objects_dictobject_c__PyDict_LookupIndex_L2479_thm : c_Objects_dictobject_c__PyDict_LookupIndex_L2479_spec := by unfold c_Objects_dictobject_c__PyDict_LookupIndex_L2479_spec c_Objects_dictobject_c__PyDict_LookupIndex_L2479_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2516-2532` (`_PyDict_GetItemRef_KnownHash_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_fn : CFunc :=
  { name := "_PyDict_GetItemRef_KnownHash_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 2516
    lineEnd := 2532
    params := ["op", "key", "hash", "result"]
    body := (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "op"), (.var "key"), (.var "hash"), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.ret (.int 1))))))) }

def c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_hash : CVal) (a_result : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, a_hash, (evalUnOp .addr .null)] h).1 (evalUnOp .neg (.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_fn [a_op, a_key, a_hash, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, a_hash, (evalUnOp .addr .null)] h).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_fn [a_op, a_key, a_hash, a_result] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, a_hash, (evalUnOp .addr .null)] h).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_fn [a_op, a_key, a_hash, a_result] h = (.int 1)))

theorem c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_thm : c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_spec := by unfold c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_spec c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2584-2609` (`_PyDict_GetItemRef_Unicode_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn : CFunc :=
  { name := "_PyDict_GetItemRef_Unicode_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 2584
    lineEnd := 2609
    params := ["op", "key", "result"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "dict_unhashable_type" [(.var "op"), (.var "key")])) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "op"), (.var "key"), (.var "hash"), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.ret (.int 1)))))))))) }

def c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_result : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn [a_op, a_key, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "_PyObject_HashFast" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "_PyObject_HashFast" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn [a_op, a_key, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "_PyObject_HashFast" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "_PyObject_HashFast" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn [a_op, a_key, a_result] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_HashFast" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "_PyObject_HashFast" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "_PyObject_HashFast" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn [a_op, a_key, a_result] h = (.int 1)))

theorem c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_thm : c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_spec := by unfold c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_spec c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2644-2652` (`_PyDict_GetItemWithError`). -/
def c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_fn : CFunc :=
  { name := "_PyDict_GetItemWithError"
    pyFile := "Objects/dictobject.c"
    lineStart := 2644
    lineEnd := 2652
    params := ["dp", "kv"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "tp_hash" [(.var "kv")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "_PyDict_GetItem_KnownHash" [(.var "dp"), (.var "kv"), (.var "hash")]))))) }

def c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_spec : Prop :=
  ∀ (h : CHeap) (a_dp : CVal) (a_kv : CVal),
    (((evalBinOp .eq (defaultCEnv "tp_hash" [a_kv] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_fn [a_dp, a_kv] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tp_hash" [a_kv] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_fn [a_dp, a_kv] h = (defaultCEnv "_PyDict_GetItem_KnownHash" [a_dp, a_kv, (defaultCEnv "tp_hash" [a_kv] h).1] (defaultCEnv "tp_hash" [a_kv] h).2).1))

theorem c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_thm : c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_spec := by unfold c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_spec c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2655-2665` (`_PyDict_GetItemStringWithError`). -/
def c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_fn : CFunc :=
  { name := "_PyDict_GetItemStringWithError"
    pyFile := "Objects/dictobject.c"
    lineStart := 2655
    lineEnd := 2665
    params := ["v", "key"]
    body := (.seq (.callAssign "kv" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "kv") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rv" "PyDict_GetItemWithError" [(.var "v"), (.var "kv")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kv")])) (.ret (.var "rv")))))) }

def c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_fn [a_v, a_key] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_fn [a_v, a_key] h = (defaultCEnv "PyDict_GetItemWithError" [a_v, (defaultCEnv "PyUnicode_FromString" [a_key] h).1] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_thm : c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_spec := by unfold c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_spec c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2763-2770` (`_PyDict_SetItem_Take2`). -/
def c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_fn : CFunc :=
  { name := "_PyDict_SetItem_Take2"
    pyFile := "Objects/dictobject.c"
    lineStart := 2763
    lineEnd := 2770
    params := ["mp", "key", "value"]
    body := (.seq (.callAssign "res" "setitem_take2_lock_held" [(.var "mp"), (.var "key"), (.var "value")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_fn [a_mp, a_key, a_value] h = (defaultCEnv "setitem_take2_lock_held" [a_mp, a_key, a_value] h).1

theorem c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_thm : c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_spec := by unfold c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_spec c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2773-2780` (`_PyDict_SetItem_Take2_KnownHash`). -/
def c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_fn : CFunc :=
  { name := "_PyDict_SetItem_Take2_KnownHash"
    pyFile := "Objects/dictobject.c"
    lineStart := 2773
    lineEnd := 2780
    params := ["mp", "key", "value", "hash"]
    body := (.seq (.callAssign "res" "setitem_take2_lock_held_known_hash" [(.var "mp"), (.var "key"), (.var "value"), (.var "hash")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_value : CVal) (a_hash : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_fn [a_mp, a_key, a_value, a_hash] h = (defaultCEnv "setitem_take2_lock_held_known_hash" [a_mp, a_key, a_value, a_hash] h).1

theorem c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_thm : c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_spec := by unfold c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_spec c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2809-2816` (`_PyAnyDict_SetItem`). -/
def c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_fn : CFunc :=
  { name := "_PyAnyDict_SetItem"
    pyFile := "Objects/dictobject.c"
    lineStart := 2809
    lineEnd := 2816
    params := ["op", "key", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_PyDict_SetItem_Take2" [(.var "op"), (.call "_Py_NewRef" [(.var "key")]), (.call "_Py_NewRef" [(.var "value")])]))))) }

def c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_fn [a_op, a_key, a_value] h = (defaultCEnv "_PyDict_SetItem_Take2" [a_op, (defaultCEnv "_Py_NewRef" [a_key] h).1, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).2).1

theorem c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_thm : c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_spec := by unfold c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_spec c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2819-2825` (`setitem_lock_held`). -/
def c_Objects_dictobject_c_setitem_lock_held_L2819_fn : CFunc :=
  { name := "setitem_lock_held"
    pyFile := "Objects/dictobject.c"
    lineStart := 2819
    lineEnd := 2825
    params := ["mp", "key", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "setitem_take2_lock_held" [(.var "mp"), (.call "_Py_NewRef" [(.var "key")]), (.call "_Py_NewRef" [(.var "value")])])))) }

def c_Objects_dictobject_c_setitem_lock_held_L2819_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Objects_dictobject_c_setitem_lock_held_L2819_fn [a_mp, a_key, a_value] h = (defaultCEnv "setitem_take2_lock_held" [a_mp, (defaultCEnv "_Py_NewRef" [a_key] h).1, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).2).1

theorem c_Objects_dictobject_c_setitem_lock_held_L2819_thm : c_Objects_dictobject_c_setitem_lock_held_L2819_spec := by unfold c_Objects_dictobject_c_setitem_lock_held_L2819_spec c_Objects_dictobject_c_setitem_lock_held_L2819_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2829-2837` (`_PyDict_SetItem_KnownHash_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_fn : CFunc :=
  { name := "_PyDict_SetItem_KnownHash_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 2829
    lineEnd := 2837
    params := ["mp", "key", "value", "hash"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "mp") "ma_keys") (.unop .addr (.var "empty_keys_struct"))) (.ret (.call "insert_to_emptydict" [(.var "mp"), (.call "_Py_NewRef" [(.var "key")]), (.var "hash"), (.call "_Py_NewRef" [(.var "value")])])) .nop) (.ret (.call "insertdict" [(.var "mp"), (.call "_Py_NewRef" [(.var "key")]), (.var "hash"), (.call "_Py_NewRef" [(.var "value")])]))) }

def c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat) (a_key : CVal) (a_value : CVal) (a_hash : CVal),
    (((evalBinOp .eq (h.fields o_mp "ma_keys") (evalUnOp .addr .null))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_fn [(.ptr o_mp), a_key, a_value, a_hash] h = (defaultCEnv "insert_to_emptydict" [(.ptr o_mp), (defaultCEnv "_Py_NewRef" [a_key] h).1, a_hash, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).2).1)) ∧
    (((evalBinOp .eq (h.fields o_mp "ma_keys") (evalUnOp .addr .null))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_fn [(.ptr o_mp), a_key, a_value, a_hash] h = (defaultCEnv "insertdict" [(.ptr o_mp), (defaultCEnv "_Py_NewRef" [a_key] h).1, a_hash, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "_Py_NewRef" [a_key] h).2).2).1))

theorem c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_thm : c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_spec := by unfold c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_spec c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2840-2862` (`_PyDict_SetItem_KnownHash`). -/
def c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn : CFunc :=
  { name := "_PyDict_SetItem_KnownHash"
    pyFile := "Objects/dictobject.c"
    lineStart := 2840
    lineEnd := 2862
    params := ["op", "key", "value", "hash"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "frozendict object does not support item assignment")])) (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 2852)]))) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "_PyDict_SetItem_KnownHash_LockHeld" [(.var "op"), (.var "key"), (.var "value"), (.var "hash")]) (.ret (.var "res"))))))) }

def c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_value : CVal) (a_hash : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1)).truthy = true → ((defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1).truthy = true → ((callCFuncHeap c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn [a_op, a_key, a_value, a_hash] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn [a_op, a_key, a_value, a_hash] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1)).truthy = true → ((defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn [a_op, a_key, a_value, a_hash] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1)).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn [a_op, a_key, a_value, a_hash] h = (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_op, a_key, a_value, a_hash] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (.int 1) (.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1))

theorem c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_thm : c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_spec := by unfold c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_spec c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:21-26` (`simplequeue_get_state`). -/
def c_Modules__queuemodule_c_simplequeue_get_state_L21_fn : CFunc :=
  { name := "simplequeue_get_state"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 21
    lineEnd := 26
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.var "state")])) (.ret (.var "state")))) }

def c_Modules__queuemodule_c_simplequeue_get_state_L21_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__queuemodule_c_simplequeue_get_state_L21_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules__queuemodule_c_simplequeue_get_state_L21_thm : c_Modules__queuemodule_c_simplequeue_get_state_L21_spec := by unfold c_Modules__queuemodule_c_simplequeue_get_state_L21_spec c_Modules__queuemodule_c_simplequeue_get_state_L21_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-qsize-impl-L496"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue_qsize_impl"]
    statement := "_queue_SimpleQueue_qsize_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:496-500"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue_qsize_impl_L496_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-free-L537"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["queue_free"]
    statement := "queue_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_queuemodule.c:537-540"
    status := .proven
    prop := ``c_Modules__queuemodule_c_queue_free_L537_spec
    thm := some ``c_Modules__queuemodule_c_queue_free_L537_thm },
  { id := "c-wp-Objects-dictobject-c-split-keys-entry-added-L265"
    pyFile := "Objects/dictobject.c"
    pyFns := ["split_keys_entry_added"]
    statement := "split_keys_entry_added satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Objects/dictobject.c:265-269"
    status := .proven
    prop := ``c_Objects_dictobject_c_split_keys_entry_added_L265_spec
    thm := some ``c_Objects_dictobject_c_split_keys_entry_added_L265_thm },
  { id := "c-wp-Objects-dictobject-c-unicode-get-hash-L441"
    pyFile := "Objects/dictobject.c"
    pyFns := ["unicode_get_hash"]
    statement := "unicode_get_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:441-444"
    status := .proven
    prop := ``c_Objects_dictobject_c_unicode_get_hash_L441_spec
    thm := some ``c_Objects_dictobject_c_unicode_get_hash_L441_thm },
  { id := "c-wp-Objects-dictobject-c-get-index-from-order-L663"
    pyFile := "Objects/dictobject.c"
    pyFns := ["get_index_from_order"]
    statement := "get_index_from_order satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:663-669"
    status := .proven
    prop := ``c_Objects_dictobject_c_get_index_from_order_L663_spec
    thm := some ``c_Objects_dictobject_c_get_index_from_order_L663_thm },
  { id := "c-wp-Objects-dictobject-c-values-size-from-count-L867"
    pyFile := "Objects/dictobject.c"
    pyFns := ["values_size_from_count"]
    statement := "values_size_from_count satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:867-874"
    status := .proven
    prop := ``c_Objects_dictobject_c_values_size_from_count_L867_spec
    thm := some ``c_Objects_dictobject_c_values_size_from_count_L867_thm },
  { id := "c-wp-Objects-dictobject-c-new-values-L879"
    pyFile := "Objects/dictobject.c"
    pyFns := ["new_values"]
    statement := "new_values satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:879-891"
    status := .proven
    prop := ``c_Objects_dictobject_c_new_values_L879_spec
    thm := some ``c_Objects_dictobject_c_new_values_L879_thm },
  { id := "c-wp-Objects-dictobject-c-new-frozendict-untracked-L964"
    pyFile := "Objects/dictobject.c"
    pyFns := ["new_frozendict_untracked"]
    statement := "new_frozendict_untracked satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:964-969"
    status := .proven
    prop := ``c_Objects_dictobject_c_new_frozendict_untracked_L964_spec
    thm := some ``c_Objects_dictobject_c_new_frozendict_untracked_L964_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-New-L1053"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_New"]
    statement := "PyDict_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1053-1057"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_New_L1053_spec
    thm := some ``c_Objects_dictobject_c_PyDict_New_L1053_thm },
  { id := "c-wp-Objects-dictobject-c-unicodekeys-lookup-unicode-L1176"
    pyFile := "Objects/dictobject.c"
    pyFns := ["unicodekeys_lookup_unicode"]
    statement := "unicodekeys_lookup_unicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1176-1179"
    status := .proven
    prop := ``c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_spec
    thm := some ``c_Objects_dictobject_c_unicodekeys_lookup_unicode_L1176_thm },
  { id := "c-wp-Objects-dictobject-c-check-keys-unicode-L1216"
    pyFile := "Objects/dictobject.c"
    pyFns := ["check_keys_unicode"]
    statement := "check_keys_unicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1216-1219"
    status := .proven
    prop := ``c_Objects_dictobject_c_check_keys_unicode_L1216_spec
    thm := some ``c_Objects_dictobject_c_check_keys_unicode_L1216_thm },
  { id := "c-wp-Objects-dictobject-c-hash-unicode-key-L1222"
    pyFile := "Objects/dictobject.c"
    pyFns := ["hash_unicode_key"]
    statement := "hash_unicode_key satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:1222-1231"
    status := .proven
    prop := ``c_Objects_dictobject_c_hash_unicode_key_L1222_spec
    thm := some ``c_Objects_dictobject_c_hash_unicode_key_L1222_thm },
  { id := "c-wp-Objects-dictobject-c-unicodekeys-lookup-split-L1240"
    pyFile := "Objects/dictobject.c"
    pyFns := ["unicodekeys_lookup_split"]
    statement := "unicodekeys_lookup_split satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1240-1260"
    status := .proven
    prop := ``c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_spec
    thm := some ``c_Objects_dictobject_c_unicodekeys_lookup_split_L1240_thm },
  { id := "c-wp-Objects-dictobject-c-PyDictKeys-StringLookup-L1269"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDictKeys_StringLookup"]
    statement := "_PyDictKeys_StringLookup satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:1269-1276"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_spec
    thm := some ``c_Objects_dictobject_c__PyDictKeys_StringLookup_L1269_thm },
  { id := "c-wp-Objects-dictobject-c-PyDictKeys-StringLookupAndVersion-L1279"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDictKeys_StringLookupAndVersion"]
    statement := "_PyDictKeys_StringLookupAndVersion satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:1279-1291"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_spec
    thm := some ``c_Objects_dictobject_c__PyDictKeys_StringLookupAndVersion_L1279_thm },
  { id := "c-wp-Objects-dictobject-c-PyDictKeys-StringLookupSplit-L1297"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDictKeys_StringLookupSplit"]
    statement := "_PyDictKeys_StringLookupSplit satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:1297-1310"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_spec
    thm := some ``c_Objects_dictobject_c__PyDictKeys_StringLookupSplit_L1297_thm },
  { id := "c-wp-Objects-dictobject-c-Py-dict-lookup-threadsafe-L1726"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_Py_dict_lookup_threadsafe"]
    statement := "_Py_dict_lookup_threadsafe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1726-1731"
    status := .proven
    prop := ``c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_spec
    thm := some ``c_Objects_dictobject_c__Py_dict_lookup_threadsafe_L1726_thm },
  { id := "c-wp-Objects-dictobject-c-Py-dict-lookup-threadsafe-stackref-L1734"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_Py_dict_lookup_threadsafe_stackref"]
    statement := "_Py_dict_lookup_threadsafe_stackref satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:1734-1745"
    status := .proven
    prop := ``c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_spec
    thm := some ``c_Objects_dictobject_c__Py_dict_lookup_threadsafe_stackref_L1734_thm },
  { id := "c-wp-Objects-dictobject-c-insertion-resize-L1862"
    pyFile := "Objects/dictobject.c"
    pyFns := ["insertion_resize"]
    statement := "insertion_resize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:1862-1865"
    status := .proven
    prop := ``c_Objects_dictobject_c_insertion_resize_L1862_spec
    thm := some ``c_Objects_dictobject_c_insertion_resize_L1862_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-NewPresized-L2336"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_NewPresized"]
    statement := "_PyDict_NewPresized satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2336-2339"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_NewPresized_L2336_spec
    thm := some ``c_Objects_dictobject_c__PyDict_NewPresized_L2336_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItem-L2434"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_GetItem"]
    statement := "PyDict_GetItem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2434-2439"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_GetItem_L2434_spec
    thm := some ``c_Objects_dictobject_c_PyDict_GetItem_L2434_thm },
  { id := "c-wp-Objects-dictobject-c-dict-unhashable-type-L2442"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_unhashable_type"]
    statement := "dict_unhashable_type satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:2442-2460"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_unhashable_type_L2442_spec
    thm := some ``c_Objects_dictobject_c_dict_unhashable_type_L2442_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-LookupIndexAndValue-L2463"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_LookupIndexAndValue"]
    statement := "_PyDict_LookupIndexAndValue satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:2463-2476"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_spec
    thm := some ``c_Objects_dictobject_c__PyDict_LookupIndexAndValue_L2463_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-LookupIndex-L2479"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_LookupIndex"]
    statement := "_PyDict_LookupIndex satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2479-2483"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_LookupIndex_L2479_spec
    thm := some ``c_Objects_dictobject_c__PyDict_LookupIndex_L2479_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemRef-KnownHash-LockHeld-L2516"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetItemRef_KnownHash_LockHeld"]
    statement := "_PyDict_GetItemRef_KnownHash_LockHeld satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:2516-2532"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetItemRef_KnownHash_LockHeld_L2516_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemRef-Unicode-LockHeld-L2584"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetItemRef_Unicode_LockHeld"]
    statement := "_PyDict_GetItemRef_Unicode_LockHeld satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:2584-2609"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetItemRef_Unicode_LockHeld_L2584_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemWithError-L2644"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetItemWithError"]
    statement := "_PyDict_GetItemWithError satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:2644-2652"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetItemWithError_L2644_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemStringWithError-L2655"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetItemStringWithError"]
    statement := "_PyDict_GetItemStringWithError satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:2655-2665"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetItemStringWithError_L2655_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItem-Take2-L2763"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SetItem_Take2"]
    statement := "_PyDict_SetItem_Take2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2763-2770"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SetItem_Take2_L2763_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItem-Take2-KnownHash-L2773"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SetItem_Take2_KnownHash"]
    statement := "_PyDict_SetItem_Take2_KnownHash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2773-2780"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SetItem_Take2_KnownHash_L2773_thm },
  { id := "c-wp-Objects-dictobject-c-PyAnyDict-SetItem-L2809"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyAnyDict_SetItem"]
    statement := "_PyAnyDict_SetItem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2809-2816"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_spec
    thm := some ``c_Objects_dictobject_c__PyAnyDict_SetItem_L2809_thm },
  { id := "c-wp-Objects-dictobject-c-setitem-lock-held-L2819"
    pyFile := "Objects/dictobject.c"
    pyFns := ["setitem_lock_held"]
    statement := "setitem_lock_held satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2819-2825"
    status := .proven
    prop := ``c_Objects_dictobject_c_setitem_lock_held_L2819_spec
    thm := some ``c_Objects_dictobject_c_setitem_lock_held_L2819_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItem-KnownHash-LockHeld-L2829"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SetItem_KnownHash_LockHeld"]
    statement := "_PyDict_SetItem_KnownHash_LockHeld satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:2829-2837"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SetItem_KnownHash_LockHeld_L2829_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItem-KnownHash-L2840"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SetItem_KnownHash"]
    statement := "_PyDict_SetItem_KnownHash satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:2840-2862"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SetItem_KnownHash_L2840_thm },
  { id := "c-wp-Modules-queuemodule-c-simplequeue-get-state-L21"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["simplequeue_get_state"]
    statement := "simplequeue_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:21-26"
    status := .proven
    prop := ``c_Modules__queuemodule_c_simplequeue_get_state_L21_spec
    thm := some ``c_Modules__queuemodule_c_simplequeue_get_state_L21_thm }
]

end PyLean.CWP.CWave1a
