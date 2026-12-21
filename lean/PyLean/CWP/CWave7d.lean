import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/zlibmodule.c:171-176` (`OutputBuffer_WindowFinish`). -/
def c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_fn : CFunc :=
  { name := "OutputBuffer_WindowFinish"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 171
    lineEnd := 176
    params := ["buffer", "window", "avail_out"]
    body := (.seq (.assignLocal "real_avail_out" (.binop .add (.var "avail_out") (.field (.var "window") "left_bytes"))) (.ret (.call "_BlocksOutputBuffer_Finish" [(.var "buffer"), (.var "real_avail_out")]))) }

def c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (o_window : Nat) (a_avail_out : CVal),
    callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_fn [a_buffer, (.ptr o_window), a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Finish" [a_buffer, (evalBinOp .add a_avail_out (h.fields o_window "left_bytes"))] h).1

theorem c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_thm : c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_spec c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:179-182` (`OutputBuffer_WindowOnError`). -/
def c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_fn : CFunc :=
  { name := "OutputBuffer_WindowOnError"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 179
    lineEnd := 182
    params := ["buffer", "window"]
    body := (.exprStmt (.call "_BlocksOutputBuffer_OnError" [(.var "buffer")])) }

def c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_window : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_fn [a_buffer, a_window] h).fields = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_fn [a_buffer, a_window] h).exc = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).exc

theorem c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_thm : c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_spec c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:207-212` (`get_zlib_state`). -/
def c_Modules_zlibmodule_c_get_zlib_state_L207_fn : CFunc :=
  { name := "get_zlib_state"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 207
    lineEnd := 212
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_zlibmodule_c_get_zlib_state_L207_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_zlibmodule_c_get_zlib_state_L207_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_zlibmodule_c_get_zlib_state_L207_thm : c_Modules_zlibmodule_c_get_zlib_state_L207_spec := by unfold c_Modules_zlibmodule_c_get_zlib_state_L207_spec c_Modules_zlibmodule_c_get_zlib_state_L207_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:291-298` (`PyZlib_Malloc`). -/
def c_Modules_zlibmodule_c_PyZlib_Malloc_L291_fn : CFunc :=
  { name := "PyZlib_Malloc"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 291
    lineEnd := 298
    params := ["ctx", "items", "size"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "size") (.int 0)) (.binop .gt (.var "items") (.binop .div (.int 9223372036854775807) (.var "size")))) (.ret (.int 0)) .nop) (.ret (.call "PyMem_RawMalloc" [(.binop .mul (.var "items") (.var "size"))]))) }

def c_Modules_zlibmodule_c_PyZlib_Malloc_L291_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_items : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_PyZlib_Malloc_L291_fn [a_ctx, a_items, a_size] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_PyZlib_Malloc_L291_fn [a_ctx, a_items, a_size] h = (defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul a_items a_size)] h).1))

theorem c_Modules_zlibmodule_c_PyZlib_Malloc_L291_thm : c_Modules_zlibmodule_c_PyZlib_Malloc_L291_spec := by unfold c_Modules_zlibmodule_c_PyZlib_Malloc_L291_spec c_Modules_zlibmodule_c_PyZlib_Malloc_L291_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:301-304` (`PyZlib_Free`). -/
def c_Modules_zlibmodule_c_PyZlib_Free_L301_fn : CFunc :=
  { name := "PyZlib_Free"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 301
    lineEnd := 304
    params := ["ctx", "ptr"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "ptr")])) }

def c_Modules_zlibmodule_c_PyZlib_Free_L301_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ptr : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_PyZlib_Free_L301_fn [a_ctx, a_ptr] h).fields = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_PyZlib_Free_L301_fn [a_ctx, a_ptr] h).exc = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).exc

theorem c_Modules_zlibmodule_c_PyZlib_Free_L301_thm : c_Modules_zlibmodule_c_PyZlib_Free_L301_spec := by unfold c_Modules_zlibmodule_c_PyZlib_Free_L301_spec c_Modules_zlibmodule_c_PyZlib_Free_L301_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1631-1634` (`PyODict_New`). -/
def c_Objects_odictobject_c_PyODict_New_L1631_fn : CFunc :=
  { name := "PyODict_New"
    pyFile := "Objects/odictobject.c"
    lineStart := 1631
    lineEnd := 1634
    params := []
    body := (.ret (.call "tp_new" [(.unop .addr (.var "PyODict_Type")), (.int 0), (.int 0)])) }

def c_Objects_odictobject_c_PyODict_New_L1631_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_odictobject_c_PyODict_New_L1631_fn [] h = (defaultCEnv "tp_new" [(evalUnOp .addr .null), (.int 0), (.int 0)] h).1

theorem c_Objects_odictobject_c_PyODict_New_L1631_thm : c_Objects_odictobject_c_PyODict_New_L1631_spec := by unfold c_Objects_odictobject_c_PyODict_New_L1631_spec c_Objects_odictobject_c_PyODict_New_L1631_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1637-1652` (`_PyODict_SetItem_KnownHash_LockHeld`). -/
def c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn : CFunc :=
  { name := "_PyODict_SetItem_KnownHash_LockHeld"
    pyFile := "Objects/odictobject.c"
    lineStart := 1637
    lineEnd := 1652
    params := ["od", "key", "value", "hash"]
    body := (.seq (.callAssign "res" "_PyDict_SetItem_KnownHash_LockHeld" [(.var "od"), (.var "key"), (.var "value"), (.var "hash")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.callAssign "res" "_odict_add_new_node" [(.var "od"), (.var "key"), (.var "hash")]) (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "_PyDict_DelItem_KnownHash" [(.var "od"), (.var "key"), (.var "hash")])) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])))) .nop)) .nop) (.ret (.var "res")))) }

def c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_key : CVal) (a_value : CVal) (a_hash : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).1 (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_odict_add_new_node" [a_od, a_key, a_hash] (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn [a_od, a_key, a_value, a_hash] h = (defaultCEnv "_odict_add_new_node" [a_od, a_key, a_hash] (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).1 (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_odict_add_new_node" [a_od, a_key, a_hash] (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn [a_od, a_key, a_value, a_hash] h = (defaultCEnv "_odict_add_new_node" [a_od, a_key, a_hash] (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn [a_od, a_key, a_value, a_hash] h = (defaultCEnv "_PyDict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, a_hash] h).1))

theorem c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_thm : c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_spec := by unfold c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_spec c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1656-1664` (`PyODict_SetItem_LockHeld`). -/
def c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_fn : CFunc :=
  { name := "PyODict_SetItem_LockHeld"
    pyFile := "Objects/odictobject.c"
    lineStart := 1656
    lineEnd := 1664
    params := ["od", "key", "value"]
    body := (.seq (.callAssign "hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "_PyODict_SetItem_KnownHash_LockHeld" [(.var "od"), (.var "key"), (.var "value"), (.var "hash")])))) }

def c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_fn [a_od, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_fn [a_od, a_key, a_value] h = (defaultCEnv "_PyODict_SetItem_KnownHash_LockHeld" [a_od, a_key, a_value, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "PyObject_Hash" [a_key] h).2).1))

theorem c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_thm : c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_spec := by unfold c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_spec c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1667-1674` (`PyODict_SetItem`). -/
def c_Objects_odictobject_c_PyODict_SetItem_L1667_fn : CFunc :=
  { name := "PyODict_SetItem"
    pyFile := "Objects/odictobject.c"
    lineStart := 1667
    lineEnd := 1674
    params := ["od", "key", "value"]
    body := (.seq (.callAssign "res" "PyODict_SetItem_LockHeld" [(.var "od"), (.var "key"), (.var "value")]) (.ret (.var "res"))) }

def c_Objects_odictobject_c_PyODict_SetItem_L1667_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Objects_odictobject_c_PyODict_SetItem_L1667_fn [a_od, a_key, a_value] h = (defaultCEnv "PyODict_SetItem_LockHeld" [a_od, a_key, a_value] h).1

theorem c_Objects_odictobject_c_PyODict_SetItem_L1667_thm : c_Objects_odictobject_c_PyODict_SetItem_L1667_spec := by unfold c_Objects_odictobject_c_PyODict_SetItem_L1667_spec c_Objects_odictobject_c_PyODict_SetItem_L1667_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1677-1688` (`PyODict_DelItem_LockHeld`). -/
def c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_fn : CFunc :=
  { name := "PyODict_DelItem_LockHeld"
    pyFile := "Objects/odictobject.c"
    lineStart := 1677
    lineEnd := 1688
    params := ["od", "key"]
    body := (.seq (.callAssign "hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "_odict_clear_node" [(.var "od"), (.int 0), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "_PyDict_DelItem_KnownHash_LockHeld" [(.var "od"), (.var "key"), (.var "hash")])))))) }

def c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_fn [a_od, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_odict_clear_node" [a_od, (.int 0), a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "PyObject_Hash" [a_key] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_fn [a_od, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_odict_clear_node" [a_od, (.int 0), a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "PyObject_Hash" [a_key] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_fn [a_od, a_key] h = (defaultCEnv "_PyDict_DelItem_KnownHash_LockHeld" [a_od, a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "_odict_clear_node" [a_od, (.int 0), a_key, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "PyObject_Hash" [a_key] h).2).2).1))

theorem c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_thm : c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_spec := by unfold c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_spec c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1691-1698` (`PyODict_DelItem`). -/
def c_Objects_odictobject_c_PyODict_DelItem_L1691_fn : CFunc :=
  { name := "PyODict_DelItem"
    pyFile := "Objects/odictobject.c"
    lineStart := 1691
    lineEnd := 1698
    params := ["od", "key"]
    body := (.seq (.callAssign "res" "PyODict_DelItem_LockHeld" [(.var "od"), (.var "key")]) (.ret (.var "res"))) }

def c_Objects_odictobject_c_PyODict_DelItem_L1691_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_key : CVal),
    callCFuncRet c_Objects_odictobject_c_PyODict_DelItem_L1691_fn [a_od, a_key] h = (defaultCEnv "PyODict_DelItem_LockHeld" [a_od, a_key] h).1

theorem c_Objects_odictobject_c_PyODict_DelItem_L1691_thm : c_Objects_odictobject_c_PyODict_DelItem_L1691_spec := by unfold c_Objects_odictobject_c_PyODict_DelItem_L1691_spec c_Objects_odictobject_c_PyODict_DelItem_L1691_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1794-1805` (`odictiter_nextkey`). -/
def c_Objects_odictobject_c_odictiter_nextkey_L1794_fn : CFunc :=
  { name := "odictiter_nextkey"
    pyFile := "Objects/odictobject.c"
    lineStart := 1794
    lineEnd := 1805
    params := ["di"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "di") "di_odict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "odictiter_nextkey_lock_held" [(.var "di")]) (.ret (.var "res")))) }

def c_Objects_odictobject_c_odictiter_nextkey_L1794_spec : Prop :=
  ∀ (h : CHeap) (o_di : Nat),
    (((evalBinOp .eq (h.fields o_di "di_odict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictiter_nextkey_L1794_fn [(.ptr o_di)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_di "di_odict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictiter_nextkey_L1794_fn [(.ptr o_di)] h = (defaultCEnv "odictiter_nextkey_lock_held" [(.ptr o_di)] h).1))

theorem c_Objects_odictobject_c_odictiter_nextkey_L1794_thm : c_Objects_odictobject_c_odictiter_nextkey_L1794_spec := by unfold c_Objects_odictobject_c_odictiter_nextkey_L1794_spec c_Objects_odictobject_c_odictiter_nextkey_L1794_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1866-1873` (`odictiter_iternext`). -/
def c_Objects_odictobject_c_odictiter_iternext_L1866_fn : CFunc :=
  { name := "odictiter_iternext"
    pyFile := "Objects/odictobject.c"
    lineStart := 1866
    lineEnd := 1873
    params := ["op"]
    body := (.seq (.callAssign "res" "odictiter_iternext_lock_held" [(.var "op")]) (.ret (.var "res"))) }

def c_Objects_odictobject_c_odictiter_iternext_L1866_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_odictobject_c_odictiter_iternext_L1866_fn [a_op] h = (defaultCEnv "odictiter_iternext_lock_held" [a_op] h).1

theorem c_Objects_odictobject_c_odictiter_iternext_L1866_thm : c_Objects_odictobject_c_odictiter_iternext_L1866_spec := by unfold c_Objects_odictobject_c_odictiter_iternext_L1866_spec c_Objects_odictobject_c_odictiter_iternext_L1866_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1973-1981` (`odictkeys_iter`). -/
def c_Objects_odictobject_c_odictkeys_iter_L1973_fn : CFunc :=
  { name := "odictkeys_iter"
    pyFile := "Objects/odictobject.c"
    lineStart := 1973
    lineEnd := 1981
    params := ["op"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.int 2)])))) }

def c_Objects_odictobject_c_odictkeys_iter_L1973_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictkeys_iter_L1973_fn [(.ptr o_op)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictkeys_iter_L1973_fn [(.ptr o_op)] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (.int 2)] h).1))

theorem c_Objects_odictobject_c_odictkeys_iter_L1973_thm : c_Objects_odictobject_c_odictkeys_iter_L1973_spec := by unfold c_Objects_odictobject_c_odictkeys_iter_L1973_spec c_Objects_odictobject_c_odictkeys_iter_L1973_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1984-1992` (`odictkeys_reversed`). -/
def c_Objects_odictobject_c_odictkeys_reversed_L1984_fn : CFunc :=
  { name := "odictkeys_reversed"
    pyFile := "Objects/odictobject.c"
    lineStart := 1984
    lineEnd := 1992
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.binop .bor (.int 2) (.int 1))])))) }

def c_Objects_odictobject_c_odictkeys_reversed_L1984_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictkeys_reversed_L1984_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictkeys_reversed_L1984_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (evalBinOp .bor (.int 2) (.int 1))] h).1))

theorem c_Objects_odictobject_c_odictkeys_reversed_L1984_thm : c_Objects_odictobject_c_odictkeys_reversed_L1984_spec := by unfold c_Objects_odictobject_c_odictkeys_reversed_L1984_spec c_Objects_odictobject_c_odictkeys_reversed_L1984_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2034-2037` (`odictkeys_new`). -/
def c_Objects_odictobject_c_odictkeys_new_L2034_fn : CFunc :=
  { name := "odictkeys_new"
    pyFile := "Objects/odictobject.c"
    lineStart := 2034
    lineEnd := 2037
    params := ["od", "_unused_ignored"]
    body := (.ret (.call "_PyDictView_New" [(.var "od"), (.unop .addr (.var "PyODictKeys_Type"))])) }

def c_Objects_odictobject_c_odictkeys_new_L2034_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_odictobject_c_odictkeys_new_L2034_fn [a_od, a__unused_ignored] h = (defaultCEnv "_PyDictView_New" [a_od, (evalUnOp .addr .null)] h).1

theorem c_Objects_odictobject_c_odictkeys_new_L2034_thm : c_Objects_odictobject_c_odictkeys_new_L2034_spec := by unfold c_Objects_odictobject_c_odictkeys_new_L2034_spec c_Objects_odictobject_c_odictkeys_new_L2034_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2042-2050` (`odictitems_iter`). -/
def c_Objects_odictobject_c_odictitems_iter_L2042_fn : CFunc :=
  { name := "odictitems_iter"
    pyFile := "Objects/odictobject.c"
    lineStart := 2042
    lineEnd := 2050
    params := ["op"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.binop .bor (.int 2) (.int 4))])))) }

def c_Objects_odictobject_c_odictitems_iter_L2042_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictitems_iter_L2042_fn [(.ptr o_op)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictitems_iter_L2042_fn [(.ptr o_op)] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (evalBinOp .bor (.int 2) (.int 4))] h).1))

theorem c_Objects_odictobject_c_odictitems_iter_L2042_thm : c_Objects_odictobject_c_odictitems_iter_L2042_spec := by unfold c_Objects_odictobject_c_odictitems_iter_L2042_spec c_Objects_odictobject_c_odictitems_iter_L2042_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2053-2061` (`odictitems_reversed`). -/
def c_Objects_odictobject_c_odictitems_reversed_L2053_fn : CFunc :=
  { name := "odictitems_reversed"
    pyFile := "Objects/odictobject.c"
    lineStart := 2053
    lineEnd := 2061
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.binop .bor (.binop .bor (.int 2) (.int 4)) (.int 1))])))) }

def c_Objects_odictobject_c_odictitems_reversed_L2053_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictitems_reversed_L2053_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictitems_reversed_L2053_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (evalBinOp .bor (evalBinOp .bor (.int 2) (.int 4)) (.int 1))] h).1))

theorem c_Objects_odictobject_c_odictitems_reversed_L2053_thm : c_Objects_odictobject_c_odictitems_reversed_L2053_spec := by unfold c_Objects_odictobject_c_odictitems_reversed_L2053_spec c_Objects_odictobject_c_odictitems_reversed_L2053_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2103-2106` (`odictitems_new`). -/
def c_Objects_odictobject_c_odictitems_new_L2103_fn : CFunc :=
  { name := "odictitems_new"
    pyFile := "Objects/odictobject.c"
    lineStart := 2103
    lineEnd := 2106
    params := ["od", "_unused_ignored"]
    body := (.ret (.call "_PyDictView_New" [(.var "od"), (.unop .addr (.var "PyODictItems_Type"))])) }

def c_Objects_odictobject_c_odictitems_new_L2103_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_odictobject_c_odictitems_new_L2103_fn [a_od, a__unused_ignored] h = (defaultCEnv "_PyDictView_New" [a_od, (evalUnOp .addr .null)] h).1

theorem c_Objects_odictobject_c_odictitems_new_L2103_thm : c_Objects_odictobject_c_odictitems_new_L2103_spec := by unfold c_Objects_odictobject_c_odictitems_new_L2103_spec c_Objects_odictobject_c_odictitems_new_L2103_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2111-2119` (`odictvalues_iter`). -/
def c_Objects_odictobject_c_odictvalues_iter_L2111_fn : CFunc :=
  { name := "odictvalues_iter"
    pyFile := "Objects/odictobject.c"
    lineStart := 2111
    lineEnd := 2119
    params := ["op"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.int 4)])))) }

def c_Objects_odictobject_c_odictvalues_iter_L2111_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictvalues_iter_L2111_fn [(.ptr o_op)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictvalues_iter_L2111_fn [(.ptr o_op)] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (.int 4)] h).1))

theorem c_Objects_odictobject_c_odictvalues_iter_L2111_thm : c_Objects_odictobject_c_odictvalues_iter_L2111_spec := by unfold c_Objects_odictobject_c_odictvalues_iter_L2111_spec c_Objects_odictobject_c_odictvalues_iter_L2111_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2122-2130` (`odictvalues_reversed`). -/
def c_Objects_odictobject_c_odictvalues_reversed_L2122_fn : CFunc :=
  { name := "odictvalues_reversed"
    pyFile := "Objects/odictobject.c"
    lineStart := 2122
    lineEnd := 2130
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "dv" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "dv") "dv_dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "odictiter_new" [(.field (.var "dv") "dv_dict"), (.binop .bor (.int 4) (.int 1))])))) }

def c_Objects_odictobject_c_odictvalues_reversed_L2122_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictvalues_reversed_L2122_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_op "dv_dict") (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictvalues_reversed_L2122_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "odictiter_new" [(h.fields o_op "dv_dict"), (evalBinOp .bor (.int 4) (.int 1))] h).1))

theorem c_Objects_odictobject_c_odictvalues_reversed_L2122_thm : c_Objects_odictobject_c_odictvalues_reversed_L2122_spec := by unfold c_Objects_odictobject_c_odictvalues_reversed_L2122_spec c_Objects_odictobject_c_odictvalues_reversed_L2122_fn; c_wp

/-- Mirror of `Objects/odictobject.c:2172-2175` (`odictvalues_new`). -/
def c_Objects_odictobject_c_odictvalues_new_L2172_fn : CFunc :=
  { name := "odictvalues_new"
    pyFile := "Objects/odictobject.c"
    lineStart := 2172
    lineEnd := 2175
    params := ["od", "_unused_ignored"]
    body := (.ret (.call "_PyDictView_New" [(.var "od"), (.unop .addr (.var "PyODictValues_Type"))])) }

def c_Objects_odictobject_c_odictvalues_new_L2172_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_odictobject_c_odictvalues_new_L2172_fn [a_od, a__unused_ignored] h = (defaultCEnv "_PyDictView_New" [a_od, (evalUnOp .addr .null)] h).1

theorem c_Objects_odictobject_c_odictvalues_new_L2172_thm : c_Objects_odictobject_c_odictvalues_new_L2172_spec := by unfold c_Objects_odictobject_c_odictvalues_new_L2172_spec c_Objects_odictobject_c_odictvalues_new_L2172_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:174-179` (`RemoteDebugging_GetState`). -/
def c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_fn : CFunc :=
  { name := "RemoteDebugging_GetState"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 174
    lineEnd := 179
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_thm : c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_spec := by unfold c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_spec c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:182-187` (`RemoteDebugging_GetStateFromType`). -/
def c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_fn : CFunc :=
  { name := "RemoteDebugging_GetStateFromType"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 182
    lineEnd := 187
    params := ["type"]
    body := (.seq (.callAssign "module" "PyType_GetModule" [(.var "type")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "RemoteDebugging_GetState" [(.var "module")])))) }

def c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_fn [a_type] h = (defaultCEnv "RemoteDebugging_GetState" [(defaultCEnv "PyType_GetModule" [a_type] h).1] (defaultCEnv "PyType_GetModule" [a_type] h).2).1

theorem c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_thm : c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_spec := by unfold c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_spec c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:200-203` (`RemoteDebugging_InitState`). -/
def c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_fn : CFunc :=
  { name := "RemoteDebugging_InitState"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 200
    lineEnd := 203
    params := ["st"]
    body := (.ret (.int 0)) }

def c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_fn [a_st] h = (.int 0)

theorem c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_thm : c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_spec := by unfold c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_spec c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:206-209` (`is_prerelease_version`). -/
def c_Modules__remote_debugging_module_c_is_prerelease_version_L206_fn : CFunc :=
  { name := "is_prerelease_version"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 206
    lineEnd := 209
    params := ["version"]
    body := (.ret (.binop .ne (.binop .band (.var "version") (.int 240)) (.int 240))) }

def c_Modules__remote_debugging_module_c_is_prerelease_version_L206_spec : Prop :=
  ∀ (h : CHeap) (a_version : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_is_prerelease_version_L206_fn [a_version] h = (evalBinOp .ne (evalBinOp .band a_version (.int 240)) (.int 240))

theorem c_Modules__remote_debugging_module_c_is_prerelease_version_L206_thm : c_Modules__remote_debugging_module_c_is_prerelease_version_L206_spec := by unfold c_Modules__remote_debugging_module_c_is_prerelease_version_L206_spec c_Modules__remote_debugging_module_c_is_prerelease_version_L206_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:487-494` (`interpreter_thread_cache_index`). -/
def c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_fn : CFunc :=
  { name := "interpreter_thread_cache_index"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 487
    lineEnd := 494
    params := ["interpreter_addr"]
    body := (.ret (.binop .band (.call "_Py_HashPointerRaw" [(.var "interpreter_addr")]) (.binop .sub (.int 32) (.int 1)))) }

def c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_spec : Prop :=
  ∀ (h : CHeap) (a_interpreter_addr : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_fn [a_interpreter_addr] h = (evalBinOp .band (defaultCEnv "_Py_HashPointerRaw" [a_interpreter_addr] h).1 (evalBinOp .sub (.int 32) (.int 1)))

theorem c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_thm : c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_spec := by unfold c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_spec c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1238-1258` (`_remote_debugging_RemoteUnwinder_pause_threads_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_fn : CFunc :=
  { name := "_remote_debugging_RemoteUnwinder_pause_threads_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1238
    lineEnd := 1258
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "threads_stopped") (.ret (.unop .addr (.bool false))) .nop) (.seq (.exprStmt (.call "_Py_RemoteDebug_InitThreadsState" [(.var "self"), (.unop .addr (.field (.var "self") "threads_state"))])) (.seq (.ifElse (.binop .lt (.call "_Py_RemoteDebug_StopAllThreads" [(.var "self"), (.unop .addr (.field (.var "self") "threads_state"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "threads_stopped" (.int 1)) (.ret (.unop .addr (.bool true))))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "threads_stopped")).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool false)))) ∧
    (((h.fields o_self "threads_stopped")).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_RemoteDebug_StopAllThreads" [(.ptr o_self), (evalUnOp .addr ((defaultCEnv "_Py_RemoteDebug_InitThreadsState" [(.ptr o_self), (evalUnOp .addr (h.fields o_self "threads_state"))] h).2.fields o_self "threads_state"))] (defaultCEnv "_Py_RemoteDebug_InitThreadsState" [(.ptr o_self), (evalUnOp .addr (h.fields o_self "threads_state"))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((h.fields o_self "threads_stopped")).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_RemoteDebug_StopAllThreads" [(.ptr o_self), (evalUnOp .addr ((defaultCEnv "_Py_RemoteDebug_InitThreadsState" [(.ptr o_self), (evalUnOp .addr (h.fields o_self "threads_state"))] h).2.fields o_self "threads_state"))] (defaultCEnv "_Py_RemoteDebug_InitThreadsState" [(.ptr o_self), (evalUnOp .addr (h.fields o_self "threads_state"))] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool true))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_thm : c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_spec c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_fn; c_wp

/-- Mirror of `Modules/zlibmodule.c:2201-2204` (`zlib_free`). -/
def c_Modules_zlibmodule_c_zlib_free_L2201_fn : CFunc :=
  { name := "zlib_free"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 2201
    lineEnd := 2204
    params := ["mod"]
    body := (.exprStmt (.call "zlib_clear" [(.var "mod")])) }

def c_Modules_zlibmodule_c_zlib_free_L2201_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_zlib_free_L2201_fn [a_mod] h).fields = ((defaultCEnv "zlib_clear" [a_mod] h).2).fields ∧
    (callCFuncHeap c_Modules_zlibmodule_c_zlib_free_L2201_fn [a_mod] h).exc = ((defaultCEnv "zlib_clear" [a_mod] h).2).exc

theorem c_Modules_zlibmodule_c_zlib_free_L2201_thm : c_Modules_zlibmodule_c_zlib_free_L2201_spec := by unfold c_Modules_zlibmodule_c_zlib_free_L2201_spec c_Modules_zlibmodule_c_zlib_free_L2201_fn; c_wp

/-- Mirror of `Objects/odictobject.c:873-879` (`odict_mp_ass_sub`). -/
def c_Objects_odictobject_c_odict_mp_ass_sub_L873_fn : CFunc :=
  { name := "odict_mp_ass_sub"
    pyFile := "Objects/odictobject.c"
    lineStart := 873
    lineEnd := 879
    params := ["od", "v", "w"]
    body := (.ifElse (.binop .eq (.var "w") (.int 0)) (.ret (.call "PyODict_DelItem" [(.var "od"), (.var "v")])) (.ret (.call "PyODict_SetItem" [(.var "od"), (.var "v"), (.var "w")]))) }

def c_Objects_odictobject_c_odict_mp_ass_sub_L873_spec : Prop :=
  ∀ (h : CHeap) (a_od : CVal) (a_v : CVal) (a_w : CVal),
    (((evalBinOp .eq a_w (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_mp_ass_sub_L873_fn [a_od, a_v, a_w] h = (defaultCEnv "PyODict_DelItem" [a_od, a_v] h).1)) ∧
    (((evalBinOp .eq a_w (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odict_mp_ass_sub_L873_fn [a_od, a_v, a_w] h = (defaultCEnv "PyODict_SetItem" [a_od, a_v, a_w] h).1))

theorem c_Objects_odictobject_c_odict_mp_ass_sub_L873_thm : c_Objects_odictobject_c_odict_mp_ass_sub_L873_spec := by unfold c_Objects_odictobject_c_odict_mp_ass_sub_L873_spec c_Objects_odictobject_c_odict_mp_ass_sub_L873_fn; c_wp

/-- Mirror of `Objects/odictobject.c:924-930` (`odict_inplace_or`). -/
def c_Objects_odictobject_c_odict_inplace_or_L924_fn : CFunc :=
  { name := "odict_inplace_or"
    pyFile := "Objects/odictobject.c"
    lineStart := 924
    lineEnd := 930
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .lt (.call "mutablemapping_update_arg" [(.var "self"), (.var "other")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "self")]))) }

def c_Objects_odictobject_c_odict_inplace_or_L924_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .lt (defaultCEnv "mutablemapping_update_arg" [a_self, a_other] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_inplace_or_L924_fn [a_self, a_other] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "mutablemapping_update_arg" [a_self, a_other] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odict_inplace_or_L924_fn [a_self, a_other] h = (defaultCEnv "_Py_NewRef" [a_self] (defaultCEnv "mutablemapping_update_arg" [a_self, a_other] h).2).1))

theorem c_Objects_odictobject_c_odict_inplace_or_L924_thm : c_Objects_odictobject_c_odict_inplace_or_L924_spec := by unfold c_Objects_odictobject_c_odict_inplace_or_L924_spec c_Objects_odictobject_c_odict_inplace_or_L924_fn; c_wp

/-- Mirror of `Objects/odictobject.c:958-962` (`OrderedDict_fromkeys_impl`). -/
def c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_fn : CFunc :=
  { name := "OrderedDict_fromkeys_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 958
    lineEnd := 962
    params := ["type", "seq", "value"]
    body := (.ret (.call "_PyDict_FromKeys" [(.var "type"), (.var "seq"), (.var "value")])) }

def c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_seq : CVal) (a_value : CVal),
    callCFuncRet c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_fn [a_type, a_seq, a_value] h = (defaultCEnv "_PyDict_FromKeys" [a_type, a_seq, a_value] h).1

theorem c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_thm : c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_spec := by unfold c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_spec c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_fn; c_wp

/-- Mirror of `Objects/odictobject.c:970-979` (`OrderedDict___sizeof___impl`). -/
def c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_fn : CFunc :=
  { name := "OrderedDict___sizeof___impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 970
    lineEnd := 979
    params := ["self"]
    body := (.seq (.callAssign "res" "_PyDict_SizeOf_LockHeld" [(.var "self")]) (.seq (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.opaque "sizeof__ODictNode__" []) (.field (.var "self") "od_fast_nodes_size")))) (.seq (.ifElse (.unop .not (.binop .eq (.field (.var "self") "od_first") (.int 0))) (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.opaque "sizeof__ODictNode" []) (.call "PyDict_GET_SIZE" [(.var "self")])))) .nop) (.ret (.var "res"))))) }

def c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (evalBinOp .eq ((defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).2.fields o_self "od_first") (.int 0)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_fn [(.ptr o_self)] h = (evalBinOp .add (evalBinOp .add (defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).1 (evalBinOp .mul (.opaque "sizeof__ODictNode__" []) ((defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).2.fields o_self "od_fast_nodes_size"))) (evalBinOp .mul (.opaque "sizeof__ODictNode" []) (defaultCEnv "PyDict_GET_SIZE" [(.ptr o_self)] (defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).2).1)))) ∧
    (((evalUnOp .not (evalBinOp .eq ((defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).2.fields o_self "od_first") (.int 0)))).truthy = false → (callCFuncRet c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_fn [(.ptr o_self)] h = (evalBinOp .add (defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).1 (evalBinOp .mul (.opaque "sizeof__ODictNode__" []) ((defaultCEnv "_PyDict_SizeOf_LockHeld" [(.ptr o_self)] h).2.fields o_self "od_fast_nodes_size")))))

theorem c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_thm : c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_spec := by unfold c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_spec c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1131-1139` (`OrderedDict_pop_impl`). -/
def c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_fn : CFunc :=
  { name := "OrderedDict_pop_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 1131
    lineEnd := 1139
    params := ["self", "key", "default_value"]
    body := (.seq (.callAssign "hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "_odict_popkey_hash" [(.var "self"), (.var "key"), (.var "default_value"), (.var "hash")])))) }

def c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_default_value : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_fn [a_self, a_key, a_default_value] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_fn [a_self, a_key, a_default_value] h = (defaultCEnv "_odict_popkey_hash" [a_self, a_key, a_default_value, (defaultCEnv "PyObject_Hash" [a_key] h).1] (defaultCEnv "PyObject_Hash" [a_key] h).2).1))

theorem c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_thm : c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_spec := by unfold c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_spec c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1222-1228` (`OrderedDict_clear_impl`). -/
def c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_fn : CFunc :=
  { name := "OrderedDict_clear_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 1222
    lineEnd := 1228
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyDict_Clear_LockHeld" [(.var "self")])) (.seq (.exprStmt (.call "_odict_clear_nodes" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_fn [a_self] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_thm : c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_spec := by unfold c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_spec c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-WindowFinish-L171"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_WindowFinish"]
    statement := "OutputBuffer_WindowFinish satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:171-176"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_WindowFinish_L171_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-WindowOnError-L179"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_WindowOnError"]
    statement := "OutputBuffer_WindowOnError satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:179-182"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_WindowOnError_L179_thm },
  { id := "c-wp-Modules-zlibmodule-c-get-zlib-state-L207"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["get_zlib_state"]
    statement := "get_zlib_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/zlibmodule.c:207-212"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_get_zlib_state_L207_spec
    thm := some ``c_Modules_zlibmodule_c_get_zlib_state_L207_thm },
  { id := "c-wp-Modules-zlibmodule-c-PyZlib-Malloc-L291"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["PyZlib_Malloc"]
    statement := "PyZlib_Malloc satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/zlibmodule.c:291-298"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_PyZlib_Malloc_L291_spec
    thm := some ``c_Modules_zlibmodule_c_PyZlib_Malloc_L291_thm },
  { id := "c-wp-Modules-zlibmodule-c-PyZlib-Free-L301"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["PyZlib_Free"]
    statement := "PyZlib_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:301-304"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_PyZlib_Free_L301_spec
    thm := some ``c_Modules_zlibmodule_c_PyZlib_Free_L301_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-New-L1631"
    pyFile := "Objects/odictobject.c"
    pyFns := ["PyODict_New"]
    statement := "PyODict_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1631-1634"
    status := .proven
    prop := ``c_Objects_odictobject_c_PyODict_New_L1631_spec
    thm := some ``c_Objects_odictobject_c_PyODict_New_L1631_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-SetItem-KnownHash-LockHeld-L1637"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_PyODict_SetItem_KnownHash_LockHeld"]
    statement := "_PyODict_SetItem_KnownHash_LockHeld satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/odictobject.c:1637-1652"
    status := .proven
    prop := ``c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_spec
    thm := some ``c_Objects_odictobject_c__PyODict_SetItem_KnownHash_LockHeld_L1637_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-SetItem-LockHeld-L1656"
    pyFile := "Objects/odictobject.c"
    pyFns := ["PyODict_SetItem_LockHeld"]
    statement := "PyODict_SetItem_LockHeld satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1656-1664"
    status := .proven
    prop := ``c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_spec
    thm := some ``c_Objects_odictobject_c_PyODict_SetItem_LockHeld_L1656_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-SetItem-L1667"
    pyFile := "Objects/odictobject.c"
    pyFns := ["PyODict_SetItem"]
    statement := "PyODict_SetItem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1667-1674"
    status := .proven
    prop := ``c_Objects_odictobject_c_PyODict_SetItem_L1667_spec
    thm := some ``c_Objects_odictobject_c_PyODict_SetItem_L1667_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-DelItem-LockHeld-L1677"
    pyFile := "Objects/odictobject.c"
    pyFns := ["PyODict_DelItem_LockHeld"]
    statement := "PyODict_DelItem_LockHeld satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/odictobject.c:1677-1688"
    status := .proven
    prop := ``c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_spec
    thm := some ``c_Objects_odictobject_c_PyODict_DelItem_LockHeld_L1677_thm },
  { id := "c-wp-Objects-odictobject-c-PyODict-DelItem-L1691"
    pyFile := "Objects/odictobject.c"
    pyFns := ["PyODict_DelItem"]
    statement := "PyODict_DelItem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1691-1698"
    status := .proven
    prop := ``c_Objects_odictobject_c_PyODict_DelItem_L1691_spec
    thm := some ``c_Objects_odictobject_c_PyODict_DelItem_L1691_thm },
  { id := "c-wp-Objects-odictobject-c-odictiter-nextkey-L1794"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictiter_nextkey"]
    statement := "odictiter_nextkey satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1794-1805"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictiter_nextkey_L1794_spec
    thm := some ``c_Objects_odictobject_c_odictiter_nextkey_L1794_thm },
  { id := "c-wp-Objects-odictobject-c-odictiter-iternext-L1866"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictiter_iternext"]
    statement := "odictiter_iternext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1866-1873"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictiter_iternext_L1866_spec
    thm := some ``c_Objects_odictobject_c_odictiter_iternext_L1866_thm },
  { id := "c-wp-Objects-odictobject-c-odictkeys-iter-L1973"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictkeys_iter"]
    statement := "odictkeys_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1973-1981"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictkeys_iter_L1973_spec
    thm := some ``c_Objects_odictobject_c_odictkeys_iter_L1973_thm },
  { id := "c-wp-Objects-odictobject-c-odictkeys-reversed-L1984"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictkeys_reversed"]
    statement := "odictkeys_reversed satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1984-1992"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictkeys_reversed_L1984_spec
    thm := some ``c_Objects_odictobject_c_odictkeys_reversed_L1984_thm },
  { id := "c-wp-Objects-odictobject-c-odictkeys-new-L2034"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictkeys_new"]
    statement := "odictkeys_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:2034-2037"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictkeys_new_L2034_spec
    thm := some ``c_Objects_odictobject_c_odictkeys_new_L2034_thm },
  { id := "c-wp-Objects-odictobject-c-odictitems-iter-L2042"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictitems_iter"]
    statement := "odictitems_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:2042-2050"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictitems_iter_L2042_spec
    thm := some ``c_Objects_odictobject_c_odictitems_iter_L2042_thm },
  { id := "c-wp-Objects-odictobject-c-odictitems-reversed-L2053"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictitems_reversed"]
    statement := "odictitems_reversed satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:2053-2061"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictitems_reversed_L2053_spec
    thm := some ``c_Objects_odictobject_c_odictitems_reversed_L2053_thm },
  { id := "c-wp-Objects-odictobject-c-odictitems-new-L2103"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictitems_new"]
    statement := "odictitems_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:2103-2106"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictitems_new_L2103_spec
    thm := some ``c_Objects_odictobject_c_odictitems_new_L2103_thm },
  { id := "c-wp-Objects-odictobject-c-odictvalues-iter-L2111"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictvalues_iter"]
    statement := "odictvalues_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:2111-2119"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictvalues_iter_L2111_spec
    thm := some ``c_Objects_odictobject_c_odictvalues_iter_L2111_thm },
  { id := "c-wp-Objects-odictobject-c-odictvalues-reversed-L2122"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictvalues_reversed"]
    statement := "odictvalues_reversed satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:2122-2130"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictvalues_reversed_L2122_spec
    thm := some ``c_Objects_odictobject_c_odictvalues_reversed_L2122_thm },
  { id := "c-wp-Objects-odictobject-c-odictvalues-new-L2172"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictvalues_new"]
    statement := "odictvalues_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:2172-2175"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictvalues_new_L2172_spec
    thm := some ``c_Objects_odictobject_c_odictvalues_new_L2172_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-RemoteDebugging-GetState-L174"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["RemoteDebugging_GetState"]
    statement := "RemoteDebugging_GetState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:174-179"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_spec
    thm := some ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetState_L174_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-RemoteDebugging-GetStateFromType-L182"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["RemoteDebugging_GetStateFromType"]
    statement := "RemoteDebugging_GetStateFromType satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:182-187"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_spec
    thm := some ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromType_L182_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-RemoteDebugging-InitState-L200"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["RemoteDebugging_InitState"]
    statement := "RemoteDebugging_InitState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:200-203"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_spec
    thm := some ``c_Modules__remote_debugging_module_c_RemoteDebugging_InitState_L200_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-is-prerelease-version-L206"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["is_prerelease_version"]
    statement := "is_prerelease_version satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:206-209"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_is_prerelease_version_L206_spec
    thm := some ``c_Modules__remote_debugging_module_c_is_prerelease_version_L206_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-interpreter-thread-cache-index-L487"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["interpreter_thread_cache_index"]
    statement := "interpreter_thread_cache_index satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:487-494"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_spec
    thm := some ``c_Modules__remote_debugging_module_c_interpreter_thread_cache_index_L487_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-RemoteUnwinder-90b928-L1238"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_RemoteUnwinder_pause_threads_impl"]
    statement := "_remote_debugging_RemoteUnwinder_pause_threads_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1238-1258"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_pause_threads_impl_L1238_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-free-L2201"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_free"]
    statement := "zlib_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:2201-2204"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_free_L2201_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_free_L2201_thm },
  { id := "c-wp-Objects-odictobject-c-odict-mp-ass-sub-L873"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_mp_ass_sub"]
    statement := "odict_mp_ass_sub satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:873-879"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_mp_ass_sub_L873_spec
    thm := some ``c_Objects_odictobject_c_odict_mp_ass_sub_L873_thm },
  { id := "c-wp-Objects-odictobject-c-odict-inplace-or-L924"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_inplace_or"]
    statement := "odict_inplace_or satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:924-930"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_inplace_or_L924_spec
    thm := some ``c_Objects_odictobject_c_odict_inplace_or_L924_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-fromkeys-impl-L958"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_fromkeys_impl"]
    statement := "OrderedDict_fromkeys_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:958-962"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_fromkeys_impl_L958_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-sizeof-impl-L970"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict___sizeof___impl"]
    statement := "OrderedDict___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:970-979"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict___sizeof___impl_L970_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-pop-impl-L1131"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_pop_impl"]
    statement := "OrderedDict_pop_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1131-1139"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_pop_impl_L1131_thm },
  { id := "c-wp-Objects-odictobject-c-OrderedDict-clear-impl-L1222"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_clear_impl"]
    statement := "OrderedDict_clear_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1222-1228"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_clear_impl_L1222_thm }
]

end PyLean.CWP.CWave7d
