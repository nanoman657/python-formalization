import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave1b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_queuemodule.c:177-180` (`RingBuf_Len`). -/
def c_Modules__queuemodule_c_RingBuf_Len_L177_fn : CFunc :=
  { name := "RingBuf_Len"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 177
    lineEnd := 180
    params := ["buf"]
    body := (.ret (.field (.var "buf") "num_items")) }

def c_Modules__queuemodule_c_RingBuf_Len_L177_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    callCFuncRet c_Modules__queuemodule_c_RingBuf_Len_L177_fn [(.ptr o_buf)] h = (h.fields o_buf "num_items")

theorem c_Modules__queuemodule_c_RingBuf_Len_L177_thm : c_Modules__queuemodule_c_RingBuf_Len_L177_spec := by unfold c_Modules__queuemodule_c_RingBuf_Len_L177_spec c_Modules__queuemodule_c_RingBuf_Len_L177_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:183-186` (`RingBuf_IsEmpty`). -/
def c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_fn : CFunc :=
  { name := "RingBuf_IsEmpty"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 183
    lineEnd := 186
    params := ["buf"]
    body := (.ret (.binop .eq (.field (.var "buf") "num_items") (.int 0))) }

def c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    callCFuncRet c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_fn [(.ptr o_buf)] h = (evalBinOp .eq (h.fields o_buf "num_items") (.int 0))

theorem c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_thm : c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_spec := by unfold c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_spec c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:209-214` (`simplequeue_clear`). -/
def c_Modules__queuemodule_c_simplequeue_clear_L209_fn : CFunc :=
  { name := "simplequeue_clear"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 209
    lineEnd := 214
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "RingBuf_Fini" [(.unop .addr (.field (.var "self") "buf"))])) (.ret (.int 0)))) }

def c_Modules__queuemodule_c_simplequeue_clear_L209_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules__queuemodule_c_simplequeue_clear_L209_fn [(.ptr o_op)] h = (.int 0)

theorem c_Modules__queuemodule_c_simplequeue_clear_L209_thm : c_Modules__queuemodule_c_simplequeue_clear_L209_spec := by unfold c_Modules__queuemodule_c_simplequeue_clear_L209_spec c_Modules__queuemodule_c_simplequeue_clear_L209_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:338-342` (`_queue_SimpleQueue_put_nowait_impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_fn : CFunc :=
  { name := "_queue_SimpleQueue_put_nowait_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 338
    lineEnd := 342
    params := ["self", "item"]
    body := (.ret (.call "_queue_SimpleQueue_put_impl" [(.var "self"), (.var "item"), (.int 0), (.unop .addr (.opaque "Py_None" []))])) }

def c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_item : CVal),
    callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_fn [a_self, a_item] h = (defaultCEnv "_queue_SimpleQueue_put_impl" [a_self, a_item, (.int 0), (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_thm : c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_spec c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:345-352` (`empty_error`). -/
def c_Modules__queuemodule_c_empty_error_L345_fn : CFunc :=
  { name := "empty_error"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 345
    lineEnd := 352
    params := ["cls"]
    body := (.seq (.callAssign "module" "PyType_GetModule" [(.var "cls")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "module") (.int 0))])) (.seq (.callAssign "state" "simplequeue_get_state" [(.var "module")]) (.seq (.exprStmt (.call "PyErr_SetNone" [(.field (.var "state") "EmptyError")])) (.ret (.int 0)))))) }

def c_Modules__queuemodule_c_empty_error_L345_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal),
    (callCFuncHeap c_Modules__queuemodule_c_empty_error_L345_fn [a_cls] h).exc.isSome = true ∧
    callCFuncRet c_Modules__queuemodule_c_empty_error_L345_fn [a_cls] h = (.int 0)

theorem c_Modules__queuemodule_c_empty_error_L345_thm : c_Modules__queuemodule_c_empty_error_L345_spec := by unfold c_Modules__queuemodule_c_empty_error_L345_spec c_Modules__queuemodule_c_empty_error_L345_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:467-472` (`_queue_SimpleQueue_get_nowait_impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_fn : CFunc :=
  { name := "_queue_SimpleQueue_get_nowait_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 467
    lineEnd := 472
    params := ["self", "cls"]
    body := (.ret (.call "_queue_SimpleQueue_get_impl" [(.var "self"), (.var "cls"), (.int 0), (.unop .addr (.opaque "Py_None" []))])) }

def c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_fn [a_self, a_cls] h = (defaultCEnv "_queue_SimpleQueue_get_impl" [a_self, a_cls, (.int 0), (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_thm : c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_spec c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_fn; c_wp

/-- Mirror of `Modules/_queuemodule.c:482-486` (`_queue_SimpleQueue_empty_impl`). -/
def c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_fn : CFunc :=
  { name := "_queue_SimpleQueue_empty_impl"
    pyFile := "Modules/_queuemodule.c"
    lineStart := 482
    lineEnd := 486
    params := ["self"]
    body := (.ret (.call "RingBuf_IsEmpty" [(.unop .addr (.field (.var "self") "buf"))])) }

def c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_fn [(.ptr o_self)] h = (defaultCEnv "RingBuf_IsEmpty" [(evalUnOp .addr (h.fields o_self "buf"))] h).1

theorem c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_thm : c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_spec := by unfold c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_spec c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_fn; c_wp

/-- Mirror of `Objects/dictobject.c:2972-2979` (`_PyDict_DelItem_KnownHash`). -/
def c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_fn : CFunc :=
  { name := "_PyDict_DelItem_KnownHash"
    pyFile := "Objects/dictobject.c"
    lineStart := 2972
    lineEnd := 2979
    params := ["op", "key", "hash"]
    body := (.seq (.callAssign "res" "_PyDict_DelItem_KnownHash_LockHeld" [(.var "op"), (.var "key"), (.var "hash")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_hash : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_fn [a_op, a_key, a_hash] h = (defaultCEnv "_PyDict_DelItem_KnownHash_LockHeld" [a_op, a_key, a_hash] h).1

theorem c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_thm : c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_spec := by unfold c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_spec c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3024-3034` (`_PyDict_DelItemIf`). -/
def c_Objects_dictobject_c__PyDict_DelItemIf_L3024_fn : CFunc :=
  { name := "_PyDict_DelItemIf"
    pyFile := "Objects/dictobject.c"
    lineStart := 3024
    lineEnd := 3034
    params := ["op", "key", "predicate", "arg"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "res" "delitemif_lock_held" [(.var "op"), (.var "key"), (.var "predicate"), (.var "arg")]) (.ret (.var "res")))) }

def c_Objects_dictobject_c__PyDict_DelItemIf_L3024_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_predicate : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_DelItemIf_L3024_fn [a_op, a_key, a_predicate, a_arg] h = (defaultCEnv "delitemif_lock_held" [a_op, a_key, a_predicate, a_arg] h).1

theorem c_Objects_dictobject_c__PyDict_DelItemIf_L3024_thm : c_Objects_dictobject_c__PyDict_DelItemIf_L3024_spec := by unfold c_Objects_dictobject_c__PyDict_DelItemIf_L3024_spec c_Objects_dictobject_c__PyDict_DelItemIf_L3024_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3037-3063` (`_PyDict_ReplaceItemIf`). -/
def c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn : CFunc :=
  { name := "_PyDict_ReplaceItemIf"
    pyFile := "Objects/dictobject.c"
    lineStart := 3037
    lineEnd := 3063
    params := ["op", "key", "expected", "replacement"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "mp" (.var "op")) (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.unop .addr (.var "current"))]) (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.assignLocal "result" (.unop .neg (.int 1))) (.ifElse (.binop .eq (.var "current") (.var "expected")) (.seq (.exprStmt (.call "replace_value" [(.var "mp"), (.var "key"), (.var "ix"), (.var "current"), (.call "_Py_NewRef" [(.var "replacement")])])) (.assignLocal "result" (.int 1))) .nop)))) (.ret (.var "result"))))))))) }

def c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_expected : CVal) (a_replacement : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn [a_op, a_key, a_expected, a_replacement] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "PyObject_Hash" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn [a_op, a_key, a_expected, a_replacement] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "PyObject_Hash" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null a_expected)).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn [a_op, a_key, a_expected, a_replacement] h = (.int 1))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_dict_lookup" [a_op, a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1, (evalUnOp .addr .null)] (defaultCEnv "PyObject_Hash" [a_key] h).2).1 (evalUnOp .neg (.int 3)))).truthy = false → ((evalBinOp .eq .null a_expected)).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn [a_op, a_key, a_expected, a_replacement] h = (.int 0)))

theorem c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_thm : c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_spec := by unfold c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_spec c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3127-3129` (`_PyDict_Clear_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_fn : CFunc :=
  { name := "_PyDict_Clear_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 3127
    lineEnd := 3129
    params := ["op"]
    body := (.exprStmt (.call "clear_lock_held" [(.var "op")])) }

def c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (callCFuncHeap c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_fn [a_op] h).fields = ((defaultCEnv "clear_lock_held" [a_op] h).2).fields ∧
    (callCFuncHeap c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_fn [a_op] h).exc = ((defaultCEnv "clear_lock_held" [a_op] h).2).exc

theorem c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_thm : c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_spec := by unfold c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_spec c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3132-3137` (`PyDict_Clear`). -/
def c_Objects_dictobject_c_PyDict_Clear_L3132_fn : CFunc :=
  { name := "PyDict_Clear"
    pyFile := "Objects/dictobject.c"
    lineStart := 3132
    lineEnd := 3137
    params := ["op"]
    body := (.exprStmt (.call "clear_lock_held" [(.var "op")])) }

def c_Objects_dictobject_c_PyDict_Clear_L3132_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (callCFuncHeap c_Objects_dictobject_c_PyDict_Clear_L3132_fn [a_op] h).fields = ((defaultCEnv "clear_lock_held" [a_op] h).2).fields ∧
    (callCFuncHeap c_Objects_dictobject_c_PyDict_Clear_L3132_fn [a_op] h).exc = ((defaultCEnv "clear_lock_held" [a_op] h).2).exc

theorem c_Objects_dictobject_c_PyDict_Clear_L3132_thm : c_Objects_dictobject_c_PyDict_Clear_L3132_spec := by unfold c_Objects_dictobject_c_PyDict_Clear_L3132_spec c_Objects_dictobject_c_PyDict_Clear_L3132_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3226-3229` (`PyDict_Next`). -/
def c_Objects_dictobject_c_PyDict_Next_L3226_fn : CFunc :=
  { name := "PyDict_Next"
    pyFile := "Objects/dictobject.c"
    lineStart := 3226
    lineEnd := 3229
    params := ["op", "ppos", "pkey", "pvalue"]
    body := (.ret (.call "_PyDict_Next" [(.var "op"), (.var "ppos"), (.var "pkey"), (.var "pvalue"), (.int 0)])) }

def c_Objects_dictobject_c_PyDict_Next_L3226_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_ppos : CVal) (a_pkey : CVal) (a_pvalue : CVal),
    callCFuncRet c_Objects_dictobject_c_PyDict_Next_L3226_fn [a_op, a_ppos, a_pkey, a_pvalue] h = (defaultCEnv "_PyDict_Next" [a_op, a_ppos, a_pkey, a_pvalue, (.int 0)] h).1

theorem c_Objects_dictobject_c_PyDict_Next_L3226_thm : c_Objects_dictobject_c_PyDict_Next_L3226_spec := by unfold c_Objects_dictobject_c_PyDict_Next_L3226_spec c_Objects_dictobject_c_PyDict_Next_L3226_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3797-3803` (`_PyDict_StoreSubscript`). -/
def c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_fn : CFunc :=
  { name := "_PyDict_StoreSubscript"
    pyFile := "Objects/dictobject.c"
    lineStart := 3797
    lineEnd := 3803
    params := ["mp", "v", "w"]
    body := (.ifElse (.binop .eq (.var "w") (.int 0)) (.ret (.call "PyDict_DelItem" [(.var "mp"), (.var "v")])) (.ret (.call "PyDict_SetItem" [(.var "mp"), (.var "v"), (.var "w")]))) }

def c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_v : CVal) (a_w : CVal),
    (((evalBinOp .eq a_w (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_fn [a_mp, a_v, a_w] h = (defaultCEnv "PyDict_DelItem" [a_mp, a_v] h).1)) ∧
    (((evalBinOp .eq a_w (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_fn [a_mp, a_v, a_w] h = (defaultCEnv "PyDict_SetItem" [a_mp, a_v, a_w] h).1))

theorem c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_thm : c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_spec := by unfold c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_spec c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3850-3858` (`PyDict_Keys`). -/
def c_Objects_dictobject_c_PyDict_Keys_L3850_fn : CFunc :=
  { name := "PyDict_Keys"
    pyFile := "Objects/dictobject.c"
    lineStart := 3850
    lineEnd := 3858
    params := ["dict"]
    body := (.seq (.callAssign "res" "keys_lock_held" [(.var "dict")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c_PyDict_Keys_L3850_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal),
    callCFuncRet c_Objects_dictobject_c_PyDict_Keys_L3850_fn [a_dict] h = (defaultCEnv "keys_lock_held" [a_dict] h).1

theorem c_Objects_dictobject_c_PyDict_Keys_L3850_thm : c_Objects_dictobject_c_PyDict_Keys_L3850_spec := by unfold c_Objects_dictobject_c_PyDict_Keys_L3850_spec c_Objects_dictobject_c_PyDict_Keys_L3850_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3899-3906` (`PyDict_Values`). -/
def c_Objects_dictobject_c_PyDict_Values_L3899_fn : CFunc :=
  { name := "PyDict_Values"
    pyFile := "Objects/dictobject.c"
    lineStart := 3899
    lineEnd := 3906
    params := ["dict"]
    body := (.seq (.callAssign "res" "values_lock_held" [(.var "dict")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c_PyDict_Values_L3899_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal),
    callCFuncRet c_Objects_dictobject_c_PyDict_Values_L3899_fn [a_dict] h = (defaultCEnv "values_lock_held" [a_dict] h).1

theorem c_Objects_dictobject_c_PyDict_Values_L3899_thm : c_Objects_dictobject_c_PyDict_Values_L3899_spec := by unfold c_Objects_dictobject_c_PyDict_Values_L3899_spec c_Objects_dictobject_c_PyDict_Values_L3899_fn; c_wp

/-- Mirror of `Objects/dictobject.c:3962-3970` (`PyDict_Items`). -/
def c_Objects_dictobject_c_PyDict_Items_L3962_fn : CFunc :=
  { name := "PyDict_Items"
    pyFile := "Objects/dictobject.c"
    lineStart := 3962
    lineEnd := 3970
    params := ["dict"]
    body := (.seq (.callAssign "res" "items_lock_held" [(.var "dict")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c_PyDict_Items_L3962_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal),
    callCFuncRet c_Objects_dictobject_c_PyDict_Items_L3962_fn [a_dict] h = (defaultCEnv "items_lock_held" [a_dict] h).1

theorem c_Objects_dictobject_c_PyDict_Items_L3962_thm : c_Objects_dictobject_c_PyDict_Items_L3962_spec := by unfold c_Objects_dictobject_c_PyDict_Items_L3962_spec c_Objects_dictobject_c_PyDict_Items_L3962_fn; c_wp

/-- Mirror of `Objects/dictobject.c:4726-4737` (`dict___contains___impl`). -/
def c_Objects_dictobject_c_dict___contains___impl_L4726_fn : CFunc :=
  { name := "dict___contains___impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 4726
    lineEnd := 4737
    params := ["self", "key"]
    body := (.seq (.callAssign "contains" "dict_contains" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .lt (.var "contains") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "contains") (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))))) }

def c_Objects_dictobject_c_dict___contains___impl_L4726_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal),
    (((evalBinOp .lt (defaultCEnv "dict_contains" [a_self, a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict___contains___impl_L4726_fn [a_self, a_key] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "dict_contains" [a_self, a_key] h).1 (.int 0))).truthy = false → ((defaultCEnv "dict_contains" [a_self, a_key] h).1).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict___contains___impl_L4726_fn [a_self, a_key] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .lt (defaultCEnv "dict_contains" [a_self, a_key] h).1 (.int 0))).truthy = false → ((defaultCEnv "dict_contains" [a_self, a_key] h).1).truthy = false → (callCFuncRet c_Objects_dictobject_c_dict___contains___impl_L4726_fn [a_self, a_key] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_dictobject_c_dict___contains___impl_L4726_thm : c_Objects_dictobject_c_dict___contains___impl_L4726_spec := by unfold c_Objects_dictobject_c_dict___contains___impl_L4726_spec c_Objects_dictobject_c_dict___contains___impl_L4726_fn; c_wp

/-- Mirror of `Objects/dictobject.c:4925-4930` (`dict_clear_impl`). -/
def c_Objects_dictobject_c_dict_clear_impl_L4925_fn : CFunc :=
  { name := "dict_clear_impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 4925
    lineEnd := 4930
    params := ["self"]
    body := (.seq (.exprStmt (.call "PyDict_Clear" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_dictobject_c_dict_clear_impl_L4925_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_clear_impl_L4925_fn [a_self] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_dictobject_c_dict_clear_impl_L4925_thm : c_Objects_dictobject_c_dict_clear_impl_L4925_spec := by unfold c_Objects_dictobject_c_dict_clear_impl_L4925_spec c_Objects_dictobject_c_dict_clear_impl_L4925_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5116-5124` (`_PyDict_SizeOf`). -/
def c_Objects_dictobject_c__PyDict_SizeOf_L5116_fn : CFunc :=
  { name := "_PyDict_SizeOf"
    pyFile := "Objects/dictobject.c"
    lineStart := 5116
    lineEnd := 5124
    params := ["mp"]
    body := (.seq (.callAssign "res" "_PyDict_SizeOf_LockHeld" [(.var "mp")]) (.ret (.var "res"))) }

def c_Objects_dictobject_c__PyDict_SizeOf_L5116_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal),
    callCFuncRet c_Objects_dictobject_c__PyDict_SizeOf_L5116_fn [a_mp] h = (defaultCEnv "_PyDict_SizeOf_LockHeld" [a_mp] h).1

theorem c_Objects_dictobject_c__PyDict_SizeOf_L5116_thm : c_Objects_dictobject_c__PyDict_SizeOf_L5116_spec := by unfold c_Objects_dictobject_c__PyDict_SizeOf_L5116_spec c_Objects_dictobject_c__PyDict_SizeOf_L5116_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5144-5148` (`dict___sizeof___impl`). -/
def c_Objects_dictobject_c_dict___sizeof___impl_L5144_fn : CFunc :=
  { name := "dict___sizeof___impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 5144
    lineEnd := 5148
    params := ["self"]
    body := (.ret (.call "PyLong_FromSsize_t" [(.call "_PyDict_SizeOf" [(.var "self")])])) }

def c_Objects_dictobject_c_dict___sizeof___impl_L5144_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_dictobject_c_dict___sizeof___impl_L5144_fn [a_self] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "_PyDict_SizeOf" [a_self] h).1] (defaultCEnv "_PyDict_SizeOf" [a_self] h).2).1

theorem c_Objects_dictobject_c_dict___sizeof___impl_L5144_thm : c_Objects_dictobject_c_dict___sizeof___impl_L5144_spec := by unfold c_Objects_dictobject_c_dict___sizeof___impl_L5144_spec c_Objects_dictobject_c_dict___sizeof___impl_L5144_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5259-5268` (`PyDict_ContainsString`). -/
def c_Objects_dictobject_c_PyDict_ContainsString_L5259_fn : CFunc :=
  { name := "PyDict_ContainsString"
    pyFile := "Objects/dictobject.c"
    lineStart := 5259
    lineEnd := 5268
    params := ["op", "key"]
    body := (.seq (.callAssign "key_obj" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyDict_Contains" [(.var "op"), (.var "key_obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key_obj")])) (.ret (.var "res")))))) }

def c_Objects_dictobject_c_PyDict_ContainsString_L5259_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_ContainsString_L5259_fn [a_op, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_ContainsString_L5259_fn [a_op, a_key] h = (defaultCEnv "PyDict_Contains" [a_op, (defaultCEnv "PyUnicode_FromString" [a_key] h).1] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_dictobject_c_PyDict_ContainsString_L5259_thm : c_Objects_dictobject_c_PyDict_ContainsString_L5259_spec := by unfold c_Objects_dictobject_c_PyDict_ContainsString_L5259_spec c_Objects_dictobject_c_PyDict_ContainsString_L5259_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5314-5334` (`anydict_new_untracked`). -/
def c_Objects_dictobject_c_anydict_new_untracked_L5314_fn : CFunc :=
  { name := "anydict_new_untracked"
    pyFile := "Objects/dictobject.c"
    lineStart := 5314
    lineEnd := 5334
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "_PyType_AllocNoTrack" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "d" (.var "self")) (.seq (.assignField (.var "d") "ma_used" (.int 0)) (.seq (.assignField (.var "d") "_ma_watcher_tag" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "d") "ma_keys" (.unop .addr (.var "empty_keys_struct"))) (.seq (.assignField (.var "d") "ma_values" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "self"))))))))))))) }

def c_Objects_dictobject_c_anydict_new_untracked_L5314_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyType_AllocNoTrack" [a_type, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_anydict_new_untracked_L5314_fn [a_type] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyType_AllocNoTrack" [a_type, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_anydict_new_untracked_L5314_fn [a_type] h = (defaultCEnv "_PyType_AllocNoTrack" [a_type, (.int 0)] h).1))

theorem c_Objects_dictobject_c_anydict_new_untracked_L5314_thm : c_Objects_dictobject_c_anydict_new_untracked_L5314_spec := by unfold c_Objects_dictobject_c_anydict_new_untracked_L5314_spec c_Objects_dictobject_c_anydict_new_untracked_L5314_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5337-5342` (`dict_new_untracked`). -/
def c_Objects_dictobject_c_dict_new_untracked_L5337_fn : CFunc :=
  { name := "dict_new_untracked"
    pyFile := "Objects/dictobject.c"
    lineStart := 5337
    lineEnd := 5342
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "anydict_new_untracked" [(.var "type")]))) }

def c_Objects_dictobject_c_dict_new_untracked_L5337_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_new_untracked_L5337_fn [a_type] h = (defaultCEnv "anydict_new_untracked" [a_type] h).1

theorem c_Objects_dictobject_c_dict_new_untracked_L5337_thm : c_Objects_dictobject_c_dict_new_untracked_L5337_spec := by unfold c_Objects_dictobject_c_dict_new_untracked_L5337_spec c_Objects_dictobject_c_dict_new_untracked_L5337_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5345-5354` (`dict_new`). -/
def c_Objects_dictobject_c_dict_new_L5345_fn : CFunc :=
  { name := "dict_new"
    pyFile := "Objects/dictobject.c"
    lineStart := 5345
    lineEnd := 5354
    params := ["type", "_unused_args", "_unused_kwds"]
    body := (.seq (.callAssign "self" "dict_new_untracked" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 5352), (.var "self")])) (.ret (.var "self"))))) }

def c_Objects_dictobject_c_dict_new_L5345_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a__unused_args : CVal) (a__unused_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "dict_new_untracked" [a_type] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict_new_L5345_fn [a_type, a__unused_args, a__unused_kwds] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "dict_new_untracked" [a_type] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dict_new_L5345_fn [a_type, a__unused_args, a__unused_kwds] h = (defaultCEnv "dict_new_untracked" [a_type] h).1))

theorem c_Objects_dictobject_c_dict_new_L5345_thm : c_Objects_dictobject_c_dict_new_L5345_spec := by unfold c_Objects_dictobject_c_dict_new_L5345_spec c_Objects_dictobject_c_dict_new_L5345_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5357-5360` (`dict_init`). -/
def c_Objects_dictobject_c_dict_init_L5357_fn : CFunc :=
  { name := "dict_init"
    pyFile := "Objects/dictobject.c"
    lineStart := 5357
    lineEnd := 5360
    params := ["self", "args", "kwds"]
    body := (.ret (.call "dict_update_common" [(.var "self"), (.var "args"), (.var "kwds"), (.str "dict")])) }

def c_Objects_dictobject_c_dict_init_L5357_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_init_L5357_fn [a_self, a_args, a_kwds] h = (defaultCEnv "dict_update_common" [a_self, a_args, a_kwds, (.str "dict")] h).1

theorem c_Objects_dictobject_c_dict_init_L5357_thm : c_Objects_dictobject_c_dict_init_L5357_spec := by unfold c_Objects_dictobject_c_dict_init_L5357_spec c_Objects_dictobject_c_dict_init_L5357_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5506-5521` (`PyDict_GetItemString`). -/
def c_Objects_dictobject_c_PyDict_GetItemString_L5506_fn : CFunc :=
  { name := "PyDict_GetItemString"
    pyFile := "Objects/dictobject.c"
    lineStart := 5506
    lineEnd := 5521
    params := ["v", "key"]
    body := (.seq (.callAssign "kv" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "kv") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyDict_GetItemString(); consider using PyDict_GetItemString")])) (.ret (.int 0))) .nop) (.seq (.callAssign "rv" "dict_getitem" [(.var "v"), (.var "kv"), (.str "Exception ignored in PyDict_GetItemString(); consider using PyDict_GetItemString")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kv")])) (.ret (.var "rv")))))) }

def c_Objects_dictobject_c_PyDict_GetItemString_L5506_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_GetItemString_L5506_fn [a_v, a_key] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_GetItemString_L5506_fn [a_v, a_key] h = (defaultCEnv "dict_getitem" [a_v, (defaultCEnv "PyUnicode_FromString" [a_key] h).1, (.str "Exception ignored in PyDict_GetItemString(); consider using PyDict_GetItemString")] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_dictobject_c_PyDict_GetItemString_L5506_thm : c_Objects_dictobject_c_PyDict_GetItemString_L5506_spec := by unfold c_Objects_dictobject_c_PyDict_GetItemString_L5506_spec c_Objects_dictobject_c_PyDict_GetItemString_L5506_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5524-5534` (`PyDict_GetItemStringRef`). -/
def c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_fn : CFunc :=
  { name := "PyDict_GetItemStringRef"
    pyFile := "Objects/dictobject.c"
    lineStart := 5524
    lineEnd := 5534
    params := ["v", "key", "result"]
    body := (.seq (.callAssign "key_obj" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_obj") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PyDict_GetItemRef" [(.var "v"), (.var "key_obj"), (.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key_obj")])) (.ret (.var "res")))))) }

def c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_key : CVal) (a_result : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_fn [a_v, a_key, a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_fn [a_v, a_key, a_result] h = (defaultCEnv "PyDict_GetItemRef" [a_v, (defaultCEnv "PyUnicode_FromString" [a_key] h).1, a_result] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_thm : c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_spec := by unfold c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_spec c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5537-5549` (`PyDict_SetItemString`). -/
def c_Objects_dictobject_c_PyDict_SetItemString_L5537_fn : CFunc :=
  { name := "PyDict_SetItemString"
    pyFile := "Objects/dictobject.c"
    lineStart := 5537
    lineEnd := 5549
    params := ["v", "key", "item"]
    body := (.seq (.callAssign "kv" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "kv") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "kv"))])) (.seq (.callAssign "err" "PyDict_SetItem" [(.var "v"), (.var "kv"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kv")])) (.ret (.var "err")))))))) }

def c_Objects_dictobject_c_PyDict_SetItemString_L5537_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_key : CVal) (a_item : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_SetItemString_L5537_fn [a_v, a_key, a_item] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_SetItemString_L5537_fn [a_v, a_key, a_item] h = (defaultCEnv "PyDict_SetItem" [a_v, (defaultCEnv "PyUnicode_FromString" [a_key] h).1, a_item] (defaultCEnv "_PyUnicode_InternImmortal" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1, (evalUnOp .addr (defaultCEnv "PyUnicode_FromString" [a_key] h).1)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).2).2).1))

theorem c_Objects_dictobject_c_PyDict_SetItemString_L5537_thm : c_Objects_dictobject_c_PyDict_SetItemString_L5537_spec := by unfold c_Objects_dictobject_c_PyDict_SetItemString_L5537_spec c_Objects_dictobject_c_PyDict_SetItemString_L5537_fn; c_wp

/-- Mirror of `Objects/dictobject.c:5552-5562` (`PyDict_DelItemString`). -/
def c_Objects_dictobject_c_PyDict_DelItemString_L5552_fn : CFunc :=
  { name := "PyDict_DelItemString"
    pyFile := "Objects/dictobject.c"
    lineStart := 5552
    lineEnd := 5562
    params := ["v", "key"]
    body := (.seq (.callAssign "kv" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "kv") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "err" "PyDict_DelItem" [(.var "v"), (.var "kv")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kv")])) (.ret (.var "err")))))) }

def c_Objects_dictobject_c_PyDict_DelItemString_L5552_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_DelItemString_L5552_fn [a_v, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_DelItemString_L5552_fn [a_v, a_key] h = (defaultCEnv "PyDict_DelItem" [a_v, (defaultCEnv "PyUnicode_FromString" [a_key] h).1] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_dictobject_c_PyDict_DelItemString_L5552_thm : c_Objects_dictobject_c_PyDict_DelItemString_L5552_spec := by unfold c_Objects_dictobject_c_PyDict_DelItemString_L5552_spec c_Objects_dictobject_c_PyDict_DelItemString_L5552_fn; c_wp

/-- Mirror of `Objects/dictobject.c:6457-6464` (`dictview_mapping`). -/
def c_Objects_dictobject_c_dictview_mapping_L6457_fn : CFunc :=
  { name := "dictview_mapping"
    pyFile := "Objects/dictobject.c"
    lineStart := 6457
    lineEnd := 6464
    params := ["view", "_unused_ignored"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "mapping" (.field (.var "view") "dv_dict")) (.ret (.call "PyDictProxy_New" [(.var "mapping")]))))) }

def c_Objects_dictobject_c_dictview_mapping_L6457_spec : Prop :=
  ∀ (h : CHeap) (o_view : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_dictobject_c_dictview_mapping_L6457_fn [(.ptr o_view), a__unused_ignored] h = (defaultCEnv "PyDictProxy_New" [(h.fields o_view "dv_dict")] h).1

theorem c_Objects_dictobject_c_dictview_mapping_L6457_thm : c_Objects_dictobject_c_dictview_mapping_L6457_spec := by unfold c_Objects_dictobject_c_dictview_mapping_L6457_spec c_Objects_dictobject_c_dictview_mapping_L6457_fn; c_wp

/-- Mirror of `Objects/dictobject.c:6602-6608` (`dictkeys_contains`). -/
def c_Objects_dictobject_c_dictkeys_contains_L6602_fn : CFunc :=
  { name := "dictkeys_contains"
    pyFile := "Objects/dictobject.c"
    lineStart := 6602
    lineEnd := 6608
    params := ["self", "obj"]
    body := (.seq (.assignLocal "dv" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "dict_contains" [(.field (.var "dv") "dv_dict"), (.var "obj")])))) }

def c_Objects_dictobject_c_dictkeys_contains_L6602_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (((evalBinOp .eq (h.fields o_self "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictkeys_contains_L6602_fn [(.ptr o_self), a_obj] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictkeys_contains_L6602_fn [(.ptr o_self), a_obj] h = (defaultCEnv "dict_contains" [(h.fields o_self "dv_dict"), a_obj] h).1))

theorem c_Objects_dictobject_c_dictkeys_contains_L6602_thm : c_Objects_dictobject_c_dictkeys_contains_L6602_spec := by unfold c_Objects_dictobject_c_dictkeys_contains_L6602_spec c_Objects_dictobject_c_dictkeys_contains_L6602_fn; c_wp

/-- Mirror of `Objects/dictobject.c:6746-6758` (`dictviews_or`). -/
def c_Objects_dictobject_c_dictviews_or_L6746_fn : CFunc :=
  { name := "dictviews_or"
    pyFile := "Objects/dictobject.c"
    lineStart := 6746
    lineEnd := 6758
    params := ["self", "other"]
    body := (.seq (.callAssign "result" "dictviews_to_set" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PySet_Update" [(.var "result"), (.var "other")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))) }

def c_Objects_dictobject_c_dictviews_or_L6746_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .eq (defaultCEnv "dictviews_to_set" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_or_L6746_fn [a_self, a_other] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "dictviews_to_set" [a_self] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PySet_Update" [(defaultCEnv "dictviews_to_set" [a_self] h).1, a_other] (defaultCEnv "dictviews_to_set" [a_self] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictviews_or_L6746_fn [a_self, a_other] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "dictviews_to_set" [a_self] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PySet_Update" [(defaultCEnv "dictviews_to_set" [a_self] h).1, a_other] (defaultCEnv "dictviews_to_set" [a_self] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictviews_or_L6746_fn [a_self, a_other] h = (defaultCEnv "dictviews_to_set" [a_self] h).1))

theorem c_Objects_dictobject_c_dictviews_or_L6746_thm : c_Objects_dictobject_c_dictviews_or_L6746_spec := by unfold c_Objects_dictobject_c_dictviews_or_L6746_spec c_Objects_dictobject_c_dictviews_or_L6746_fn; c_wp

/-- Mirror of `Objects/dictobject.c:6847-6860` (`dictitems_xor`). -/
def c_Objects_dictobject_c_dictitems_xor_L6847_fn : CFunc :=
  { name := "dictitems_xor"
    pyFile := "Objects/dictobject.c"
    lineStart := 6847
    lineEnd := 6860
    params := ["self", "other"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "d1" (.field (.var "self") "dv_dict")) (.seq (.assignLocal "d2" (.field (.var "other") "dv_dict")) (.seq (.callAssign "res" "dictitems_xor_lock_held" [(.var "d1"), (.var "d2")]) (.ret (.var "res"))))))) }

def c_Objects_dictobject_c_dictitems_xor_L6847_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_other : Nat),
    callCFuncRet c_Objects_dictobject_c_dictitems_xor_L6847_fn [(.ptr o_self), (.ptr o_other)] h = (defaultCEnv "dictitems_xor_lock_held" [(h.fields o_self "dv_dict"), (h.fields o_other "dv_dict")] h).1

theorem c_Objects_dictobject_c_dictitems_xor_L6847_thm : c_Objects_dictobject_c_dictitems_xor_L6847_spec := by unfold c_Objects_dictobject_c_dictitems_xor_L6847_spec c_Objects_dictobject_c_dictitems_xor_L6847_fn; c_wp

/-- Mirror of `Objects/dictobject.c:7010-7014` (`dict_keys_impl`). -/
def c_Objects_dictobject_c_dict_keys_impl_L7010_fn : CFunc :=
  { name := "dict_keys_impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 7010
    lineEnd := 7014
    params := ["self"]
    body := (.ret (.call "_PyDictView_New" [(.var "self"), (.unop .addr (.var "PyDictKeys_Type"))])) }

def c_Objects_dictobject_c_dict_keys_impl_L7010_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_dictobject_c_dict_keys_impl_L7010_fn [a_self] h = (defaultCEnv "_PyDictView_New" [a_self, (evalUnOp .addr .null)] h).1

theorem c_Objects_dictobject_c_dict_keys_impl_L7010_thm : c_Objects_dictobject_c_dict_keys_impl_L7010_spec := by unfold c_Objects_dictobject_c_dict_keys_impl_L7010_spec c_Objects_dictobject_c_dict_keys_impl_L7010_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-queuemodule-c-RingBuf-Len-L177"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_Len"]
    statement := "RingBuf_Len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:177-180"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_Len_L177_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_Len_L177_thm },
  { id := "c-wp-Modules-queuemodule-c-RingBuf-IsEmpty-L183"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["RingBuf_IsEmpty"]
    statement := "RingBuf_IsEmpty satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:183-186"
    status := .proven
    prop := ``c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_spec
    thm := some ``c_Modules__queuemodule_c_RingBuf_IsEmpty_L183_thm },
  { id := "c-wp-Modules-queuemodule-c-simplequeue-clear-L209"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["simplequeue_clear"]
    statement := "simplequeue_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:209-214"
    status := .proven
    prop := ``c_Modules__queuemodule_c_simplequeue_clear_L209_spec
    thm := some ``c_Modules__queuemodule_c_simplequeue_clear_L209_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-put-nowait-impl-L338"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue_put_nowait_impl"]
    statement := "_queue_SimpleQueue_put_nowait_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:338-342"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue_put_nowait_impl_L338_thm },
  { id := "c-wp-Modules-queuemodule-c-empty-error-L345"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["empty_error"]
    statement := "empty_error satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_queuemodule.c:345-352"
    status := .proven
    prop := ``c_Modules__queuemodule_c_empty_error_L345_spec
    thm := some ``c_Modules__queuemodule_c_empty_error_L345_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-get-nowait-impl-L467"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue_get_nowait_impl"]
    statement := "_queue_SimpleQueue_get_nowait_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:467-472"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue_get_nowait_impl_L467_thm },
  { id := "c-wp-Modules-queuemodule-c-queue-SimpleQueue-empty-impl-L482"
    pyFile := "Modules/_queuemodule.c"
    pyFns := ["_queue_SimpleQueue_empty_impl"]
    statement := "_queue_SimpleQueue_empty_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_queuemodule.c:482-486"
    status := .proven
    prop := ``c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_spec
    thm := some ``c_Modules__queuemodule_c__queue_SimpleQueue_empty_impl_L482_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-DelItem-KnownHash-L2972"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_DelItem_KnownHash"]
    statement := "_PyDict_DelItem_KnownHash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:2972-2979"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_spec
    thm := some ``c_Objects_dictobject_c__PyDict_DelItem_KnownHash_L2972_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-DelItemIf-L3024"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_DelItemIf"]
    statement := "_PyDict_DelItemIf satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:3024-3034"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_DelItemIf_L3024_spec
    thm := some ``c_Objects_dictobject_c__PyDict_DelItemIf_L3024_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-ReplaceItemIf-L3037"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_ReplaceItemIf"]
    statement := "_PyDict_ReplaceItemIf satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:3037-3063"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_spec
    thm := some ``c_Objects_dictobject_c__PyDict_ReplaceItemIf_L3037_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Clear-LockHeld-L3127"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_Clear_LockHeld"]
    statement := "_PyDict_Clear_LockHeld satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/dictobject.c:3127-3129"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_spec
    thm := some ``c_Objects_dictobject_c__PyDict_Clear_LockHeld_L3127_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Clear-L3132"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Clear"]
    statement := "PyDict_Clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/dictobject.c:3132-3137"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Clear_L3132_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Clear_L3132_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Next-L3226"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Next"]
    statement := "PyDict_Next satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:3226-3229"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Next_L3226_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Next_L3226_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-StoreSubscript-L3797"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_StoreSubscript"]
    statement := "_PyDict_StoreSubscript satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:3797-3803"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_spec
    thm := some ``c_Objects_dictobject_c__PyDict_StoreSubscript_L3797_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Keys-L3850"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Keys"]
    statement := "PyDict_Keys satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:3850-3858"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Keys_L3850_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Keys_L3850_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Values-L3899"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Values"]
    statement := "PyDict_Values satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:3899-3906"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Values_L3899_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Values_L3899_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Items-L3962"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Items"]
    statement := "PyDict_Items satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:3962-3970"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Items_L3962_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Items_L3962_thm },
  { id := "c-wp-Objects-dictobject-c-dict-contains-impl-L4726"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict___contains___impl"]
    statement := "dict___contains___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:4726-4737"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict___contains___impl_L4726_spec
    thm := some ``c_Objects_dictobject_c_dict___contains___impl_L4726_thm },
  { id := "c-wp-Objects-dictobject-c-dict-clear-impl-L4925"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_clear_impl"]
    statement := "dict_clear_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:4925-4930"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_clear_impl_L4925_spec
    thm := some ``c_Objects_dictobject_c_dict_clear_impl_L4925_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SizeOf-L5116"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SizeOf"]
    statement := "_PyDict_SizeOf satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:5116-5124"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SizeOf_L5116_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SizeOf_L5116_thm },
  { id := "c-wp-Objects-dictobject-c-dict-sizeof-impl-L5144"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict___sizeof___impl"]
    statement := "dict___sizeof___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:5144-5148"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict___sizeof___impl_L5144_spec
    thm := some ``c_Objects_dictobject_c_dict___sizeof___impl_L5144_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-ContainsString-L5259"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_ContainsString"]
    statement := "PyDict_ContainsString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5259-5268"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_ContainsString_L5259_spec
    thm := some ``c_Objects_dictobject_c_PyDict_ContainsString_L5259_thm },
  { id := "c-wp-Objects-dictobject-c-anydict-new-untracked-L5314"
    pyFile := "Objects/dictobject.c"
    pyFns := ["anydict_new_untracked"]
    statement := "anydict_new_untracked satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5314-5334"
    status := .proven
    prop := ``c_Objects_dictobject_c_anydict_new_untracked_L5314_spec
    thm := some ``c_Objects_dictobject_c_anydict_new_untracked_L5314_thm },
  { id := "c-wp-Objects-dictobject-c-dict-new-untracked-L5337"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_new_untracked"]
    statement := "dict_new_untracked satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:5337-5342"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_new_untracked_L5337_spec
    thm := some ``c_Objects_dictobject_c_dict_new_untracked_L5337_thm },
  { id := "c-wp-Objects-dictobject-c-dict-new-L5345"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_new"]
    statement := "dict_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5345-5354"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_new_L5345_spec
    thm := some ``c_Objects_dictobject_c_dict_new_L5345_thm },
  { id := "c-wp-Objects-dictobject-c-dict-init-L5357"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_init"]
    statement := "dict_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:5357-5360"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_init_L5357_spec
    thm := some ``c_Objects_dictobject_c_dict_init_L5357_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemString-L5506"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_GetItemString"]
    statement := "PyDict_GetItemString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5506-5521"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_GetItemString_L5506_spec
    thm := some ``c_Objects_dictobject_c_PyDict_GetItemString_L5506_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItemStringRef-L5524"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_GetItemStringRef"]
    statement := "PyDict_GetItemStringRef satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5524-5534"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_spec
    thm := some ``c_Objects_dictobject_c_PyDict_GetItemStringRef_L5524_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SetItemString-L5537"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_SetItemString"]
    statement := "PyDict_SetItemString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5537-5549"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_SetItemString_L5537_spec
    thm := some ``c_Objects_dictobject_c_PyDict_SetItemString_L5537_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-DelItemString-L5552"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_DelItemString"]
    statement := "PyDict_DelItemString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:5552-5562"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_DelItemString_L5552_spec
    thm := some ``c_Objects_dictobject_c_PyDict_DelItemString_L5552_thm },
  { id := "c-wp-Objects-dictobject-c-dictview-mapping-L6457"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictview_mapping"]
    statement := "dictview_mapping satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:6457-6464"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictview_mapping_L6457_spec
    thm := some ``c_Objects_dictobject_c_dictview_mapping_L6457_thm },
  { id := "c-wp-Objects-dictobject-c-dictkeys-contains-L6602"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictkeys_contains"]
    statement := "dictkeys_contains satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:6602-6608"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictkeys_contains_L6602_spec
    thm := some ``c_Objects_dictobject_c_dictkeys_contains_L6602_thm },
  { id := "c-wp-Objects-dictobject-c-dictviews-or-L6746"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictviews_or"]
    statement := "dictviews_or satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:6746-6758"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictviews_or_L6746_spec
    thm := some ``c_Objects_dictobject_c_dictviews_or_L6746_thm },
  { id := "c-wp-Objects-dictobject-c-dictitems-xor-L6847"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictitems_xor"]
    statement := "dictitems_xor satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:6847-6860"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictitems_xor_L6847_spec
    thm := some ``c_Objects_dictobject_c_dictitems_xor_L6847_thm },
  { id := "c-wp-Objects-dictobject-c-dict-keys-impl-L7010"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_keys_impl"]
    statement := "dict_keys_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:7010-7014"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_keys_impl_L7010_spec
    thm := some ``c_Objects_dictobject_c_dict_keys_impl_L7010_thm }
]

end PyLean.CWP.CWave1b
