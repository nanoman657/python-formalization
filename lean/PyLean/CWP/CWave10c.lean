import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave10c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/hamt.c:2607-2611` (`_PyHamt_NewIterValues`). -/
def c_Python_hamt_c__PyHamt_NewIterValues_L2607_fn : CFunc :=
  { name := "_PyHamt_NewIterValues"
    pyFile := "Python/hamt.c"
    lineStart := 2607
    lineEnd := 2611
    params := ["o"]
    body := (.ret (.call "hamt_baseiter_new" [(.unop .addr (.var "_PyHamtValues_Type")), (.var "hamt_iter_yield_values"), (.var "o")])) }

def c_Python_hamt_c__PyHamt_NewIterValues_L2607_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    callCFuncRet c_Python_hamt_c__PyHamt_NewIterValues_L2607_fn [a_o] h = (defaultCEnv "hamt_baseiter_new" [(evalUnOp .addr .null), .null, a_o] h).1

theorem c_Python_hamt_c__PyHamt_NewIterValues_L2607_thm : c_Python_hamt_c__PyHamt_NewIterValues_L2607_spec := by unfold c_Python_hamt_c__PyHamt_NewIterValues_L2607_spec c_Python_hamt_c__PyHamt_NewIterValues_L2607_fn; c_wp

/-- Mirror of `Python/hamt.c:2626-2629` (`hamt_tp_new`). -/
def c_Python_hamt_c_hamt_tp_new_L2626_fn : CFunc :=
  { name := "hamt_tp_new"
    pyFile := "Python/hamt.c"
    lineStart := 2626
    lineEnd := 2629
    params := ["type", "args", "kwds"]
    body := (.ret (.call "_PyHamt_New" [])) }

def c_Python_hamt_c_hamt_tp_new_L2626_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Python_hamt_c_hamt_tp_new_L2626_fn [a_type, a_args, a_kwds] h = (defaultCEnv "_PyHamt_New" [] h).1

theorem c_Python_hamt_c_hamt_tp_new_L2626_thm : c_Python_hamt_c_hamt_tp_new_L2626_spec := by unfold c_Python_hamt_c_hamt_tp_new_L2626_spec c_Python_hamt_c_hamt_tp_new_L2626_fn; c_wp

/-- Mirror of `Python/hamt.c:2695-2700` (`hamt_tp_contains`). -/
def c_Python_hamt_c_hamt_tp_contains_L2695_fn : CFunc :=
  { name := "hamt_tp_contains"
    pyFile := "Python/hamt.c"
    lineStart := 2695
    lineEnd := 2700
    params := ["op", "key"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_Find" [(.var "self"), (.var "key"), (.unop .addr (.var "val"))]))) }

def c_Python_hamt_c_hamt_tp_contains_L2695_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    callCFuncRet c_Python_hamt_c_hamt_tp_contains_L2695_fn [a_op, a_key] h = (defaultCEnv "_PyHamt_Find" [a_op, a_key, (evalUnOp .addr .null)] h).1

theorem c_Python_hamt_c_hamt_tp_contains_L2695_thm : c_Python_hamt_c_hamt_tp_contains_L2695_spec := by unfold c_Python_hamt_c_hamt_tp_contains_L2695_spec c_Python_hamt_c_hamt_tp_contains_L2695_fn; c_wp

/-- Mirror of `Python/hamt.c:2722-2726` (`hamt_tp_len`). -/
def c_Python_hamt_c_hamt_tp_len_L2722_fn : CFunc :=
  { name := "hamt_tp_len"
    pyFile := "Python/hamt.c"
    lineStart := 2722
    lineEnd := 2726
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_Len" [(.var "self")]))) }

def c_Python_hamt_c_hamt_tp_len_L2722_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Python_hamt_c_hamt_tp_len_L2722_fn [a_op] h = (defaultCEnv "_PyHamt_Len" [a_op] h).1

theorem c_Python_hamt_c_hamt_tp_len_L2722_thm : c_Python_hamt_c_hamt_tp_len_L2722_spec := by unfold c_Python_hamt_c_hamt_tp_len_L2722_spec c_Python_hamt_c_hamt_tp_len_L2722_fn; c_wp

/-- Mirror of `Python/hamt.c:2729-2733` (`hamt_tp_iter`). -/
def c_Python_hamt_c_hamt_tp_iter_L2729_fn : CFunc :=
  { name := "hamt_tp_iter"
    pyFile := "Python/hamt.c"
    lineStart := 2729
    lineEnd := 2733
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_NewIterKeys" [(.var "self")]))) }

def c_Python_hamt_c_hamt_tp_iter_L2729_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Python_hamt_c_hamt_tp_iter_L2729_fn [a_op] h = (defaultCEnv "_PyHamt_NewIterKeys" [a_op] h).1

theorem c_Python_hamt_c_hamt_tp_iter_L2729_thm : c_Python_hamt_c_hamt_tp_iter_L2729_spec := by unfold c_Python_hamt_c_hamt_tp_iter_L2729_spec c_Python_hamt_c_hamt_tp_iter_L2729_fn; c_wp

/-- Mirror of `Python/hamt.c:2736-2747` (`hamt_py_set`). -/
def c_Python_hamt_c_hamt_py_set_L2736_fn : CFunc :=
  { name := "hamt_py_set"
    pyFile := "Python/hamt.c"
    lineStart := 2736
    lineEnd := 2747
    params := ["op", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "set"), (.int 2), (.int 2), (.unop .addr (.var "key")), (.unop .addr (.var "val"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_Assoc" [(.var "self"), (.var "key"), (.var "val")])))) }

def c_Python_hamt_c_hamt_py_set_L2736_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "set"), (.int 2), (.int 2), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_py_set_L2736_fn [a_op, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "set"), (.int 2), (.int 2), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_py_set_L2736_fn [a_op, a_args] h = (defaultCEnv "_PyHamt_Assoc" [a_op, .null, .null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "set"), (.int 2), (.int 2), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).2).1))

theorem c_Python_hamt_c_hamt_py_set_L2736_thm : c_Python_hamt_c_hamt_py_set_L2736_spec := by unfold c_Python_hamt_c_hamt_py_set_L2736_spec c_Python_hamt_c_hamt_py_set_L2736_fn; c_wp

/-- Mirror of `Python/hamt.c:2778-2782` (`hamt_py_delete`). -/
def c_Python_hamt_c_hamt_py_delete_L2778_fn : CFunc :=
  { name := "hamt_py_delete"
    pyFile := "Python/hamt.c"
    lineStart := 2778
    lineEnd := 2782
    params := ["op", "key"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_Without" [(.var "self"), (.var "key")]))) }

def c_Python_hamt_c_hamt_py_delete_L2778_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    callCFuncRet c_Python_hamt_c_hamt_py_delete_L2778_fn [a_op, a_key] h = (defaultCEnv "_PyHamt_Without" [a_op, a_key] h).1

theorem c_Python_hamt_c_hamt_py_delete_L2778_thm : c_Python_hamt_c_hamt_py_delete_L2778_spec := by unfold c_Python_hamt_c_hamt_py_delete_L2778_spec c_Python_hamt_c_hamt_py_delete_L2778_fn; c_wp

/-- Mirror of `Python/hamt.c:2785-2789` (`hamt_py_items`). -/
def c_Python_hamt_c_hamt_py_items_L2785_fn : CFunc :=
  { name := "hamt_py_items"
    pyFile := "Python/hamt.c"
    lineStart := 2785
    lineEnd := 2789
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_NewIterItems" [(.var "self")]))) }

def c_Python_hamt_c_hamt_py_items_L2785_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal),
    callCFuncRet c_Python_hamt_c_hamt_py_items_L2785_fn [a_op, a_args] h = (defaultCEnv "_PyHamt_NewIterItems" [a_op] h).1

theorem c_Python_hamt_c_hamt_py_items_L2785_thm : c_Python_hamt_c_hamt_py_items_L2785_spec := by unfold c_Python_hamt_c_hamt_py_items_L2785_spec c_Python_hamt_c_hamt_py_items_L2785_fn; c_wp

/-- Mirror of `Python/hamt.c:2792-2796` (`hamt_py_values`). -/
def c_Python_hamt_c_hamt_py_values_L2792_fn : CFunc :=
  { name := "hamt_py_values"
    pyFile := "Python/hamt.c"
    lineStart := 2792
    lineEnd := 2796
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_NewIterValues" [(.var "self")]))) }

def c_Python_hamt_c_hamt_py_values_L2792_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal),
    callCFuncRet c_Python_hamt_c_hamt_py_values_L2792_fn [a_op, a_args] h = (defaultCEnv "_PyHamt_NewIterValues" [a_op] h).1

theorem c_Python_hamt_c_hamt_py_values_L2792_thm : c_Python_hamt_c_hamt_py_values_L2792_spec := by unfold c_Python_hamt_c_hamt_py_values_L2792_spec c_Python_hamt_c_hamt_py_values_L2792_fn; c_wp

/-- Mirror of `Python/hamt.c:2799-2803` (`hamt_py_keys`). -/
def c_Python_hamt_c_hamt_py_keys_L2799_fn : CFunc :=
  { name := "hamt_py_keys"
    pyFile := "Python/hamt.c"
    lineStart := 2799
    lineEnd := 2803
    params := ["op", "_unused_args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyHamt_NewIterKeys" [(.var "self")]))) }

def c_Python_hamt_c_hamt_py_keys_L2799_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_args : CVal),
    callCFuncRet c_Python_hamt_c_hamt_py_keys_L2799_fn [a_op, a__unused_args] h = (defaultCEnv "_PyHamt_NewIterKeys" [a_op] h).1

theorem c_Python_hamt_c_hamt_py_keys_L2799_thm : c_Python_hamt_c_hamt_py_keys_L2799_spec := by unfold c_Python_hamt_c_hamt_py_keys_L2799_spec c_Python_hamt_c_hamt_py_keys_L2799_fn; c_wp

/-- Mirror of `Python/optimizer.c:255-261` (`_PyExecutor_Free`). -/
def c_Python_optimizer_c__PyExecutor_Free_L255_fn : CFunc :=
  { name := "_PyExecutor_Free"
    pyFile := "Python/optimizer.c"
    lineStart := 255
    lineEnd := 261
    params := ["self"]
    body := (.exprStmt (.call "__builtin_unreachable" [])) }

def c_Python_optimizer_c__PyExecutor_Free_L255_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (callCFuncHeap c_Python_optimizer_c__PyExecutor_Free_L255_fn [a_self] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧
    (callCFuncHeap c_Python_optimizer_c__PyExecutor_Free_L255_fn [a_self] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc

theorem c_Python_optimizer_c__PyExecutor_Free_L255_thm : c_Python_optimizer_c__PyExecutor_Free_L255_spec := by unfold c_Python_optimizer_c__PyExecutor_Free_L255_spec c_Python_optimizer_c__PyExecutor_Free_L255_fn; c_wp

/-- Mirror of `Python/optimizer.c:2269-2280` (`_PyDumpExecutors`). -/
def c_Python_optimizer_c__PyDumpExecutors_L2269_fn : CFunc :=
  { name := "_PyDumpExecutors"
    pyFile := "Python/optimizer.c"
    lineStart := 2269
    lineEnd := 2280
    params := ["out"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_NotImplementedError"), (.str "No JIT available")])) (.ret (.unop .neg (.int 1)))) }

def c_Python_optimizer_c__PyDumpExecutors_L2269_spec : Prop :=
  ∀ (h : CHeap) (a_out : CVal),
    (callCFuncHeap c_Python_optimizer_c__PyDumpExecutors_L2269_fn [a_out] h).exc.isSome = true ∧
    callCFuncRet c_Python_optimizer_c__PyDumpExecutors_L2269_fn [a_out] h = (evalUnOp .neg (.int 1))

theorem c_Python_optimizer_c__PyDumpExecutors_L2269_thm : c_Python_optimizer_c__PyDumpExecutors_L2269_spec := by unfold c_Python_optimizer_c__PyDumpExecutors_L2269_spec c_Python_optimizer_c__PyDumpExecutors_L2269_fn; c_wp

/-- Mirror of `Python/optimizer.c:2285-2289` (`_PyDumpExecutors`). -/
def c_Python_optimizer_c__PyDumpExecutors_L2285_fn : CFunc :=
  { name := "_PyDumpExecutors"
    pyFile := "Python/optimizer.c"
    lineStart := 2285
    lineEnd := 2289
    params := ["out"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_NotImplementedError"), (.str "No JIT available")])) (.ret (.unop .neg (.int 1)))) }

def c_Python_optimizer_c__PyDumpExecutors_L2285_spec : Prop :=
  ∀ (h : CHeap) (a_out : CVal),
    (callCFuncHeap c_Python_optimizer_c__PyDumpExecutors_L2285_fn [a_out] h).exc.isSome = true ∧
    callCFuncRet c_Python_optimizer_c__PyDumpExecutors_L2285_fn [a_out] h = (evalUnOp .neg (.int 1))

theorem c_Python_optimizer_c__PyDumpExecutors_L2285_thm : c_Python_optimizer_c__PyDumpExecutors_L2285_spec := by unfold c_Python_optimizer_c__PyDumpExecutors_L2285_spec c_Python_optimizer_c__PyDumpExecutors_L2285_fn; c_wp

/-- Mirror of `Python/hamt.c:2291-2303` (`hamt_find`). -/
def c_Python_hamt_c_hamt_find_L2291_fn : CFunc :=
  { name := "hamt_find"
    pyFile := "Python/hamt.c"
    lineStart := 2291
    lineEnd := 2303
    params := ["o", "key", "val"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "o") "h_count") (.int 0)) (.ret (.var "F_NOT_FOUND")) .nop) (.seq (.callAssign "key_hash" "hamt_hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_hash") (.unop .neg (.int 1))) (.ret (.var "F_ERROR")) .nop) (.ret (.call "hamt_node_find" [(.field (.var "o") "h_root"), (.int 0), (.var "key_hash"), (.var "key"), (.var "val")]))))) }

def c_Python_hamt_c_hamt_find_L2291_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat) (a_key : CVal) (a_val : CVal),
    (((evalBinOp .eq (h.fields o_o "h_count") (.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_find_L2291_fn [(.ptr o_o), a_key, a_val] h = .null)) ∧
    (((evalBinOp .eq (h.fields o_o "h_count") (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "hamt_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_find_L2291_fn [(.ptr o_o), a_key, a_val] h = .null)) ∧
    (((evalBinOp .eq (h.fields o_o "h_count") (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "hamt_hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_find_L2291_fn [(.ptr o_o), a_key, a_val] h = (defaultCEnv "hamt_node_find" [((defaultCEnv "hamt_hash" [a_key] h).2.fields o_o "h_root"), (.int 0), (defaultCEnv "hamt_hash" [a_key] h).1, a_key, a_val] (defaultCEnv "hamt_hash" [a_key] h).2).1))

theorem c_Python_hamt_c_hamt_find_L2291_thm : c_Python_hamt_c_hamt_find_L2291_spec := by unfold c_Python_hamt_c_hamt_find_L2291_spec c_Python_hamt_c_hamt_find_L2291_fn; c_wp

/-- Mirror of `Python/hamt.c:2388-2391` (`_PyHamt_Len`). -/
def c_Python_hamt_c__PyHamt_Len_L2388_fn : CFunc :=
  { name := "_PyHamt_Len"
    pyFile := "Python/hamt.c"
    lineStart := 2388
    lineEnd := 2391
    params := ["o"]
    body := (.ret (.field (.var "o") "h_count")) }

def c_Python_hamt_c__PyHamt_Len_L2388_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat),
    callCFuncRet c_Python_hamt_c__PyHamt_Len_L2388_fn [(.ptr o_o)] h = (h.fields o_o "h_count")

theorem c_Python_hamt_c__PyHamt_Len_L2388_thm : c_Python_hamt_c__PyHamt_Len_L2388_spec := by unfold c_Python_hamt_c__PyHamt_Len_L2388_spec c_Python_hamt_c__PyHamt_Len_L2388_fn; c_wp

/-- Mirror of `Python/hamt.c:2412-2417` (`_PyHamt_New`). -/
def c_Python_hamt_c__PyHamt_New_L2412_fn : CFunc :=
  { name := "_PyHamt_New"
    pyFile := "Python/hamt.c"
    lineStart := 2412
    lineEnd := 2417
    params := []
    body := (.ret (.call "__cwp_Py_NewRef" [(.unop .addr (.field (.field (.field (.call "_PyInterpreterState_GET" []) "static_objects") "singletons") "hamt_empty"))])) }

def c_Python_hamt_c__PyHamt_New_L2412_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_hamt_c__PyHamt_New_L2412_fn [] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (match (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "static_objects" | v => CVal.opaque "field:static_objects" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "singletons" | v => CVal.opaque "field:singletons" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "hamt_empty" | v => CVal.opaque "field:hamt_empty" [v]))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Python_hamt_c__PyHamt_New_L2412_thm : c_Python_hamt_c__PyHamt_New_L2412_spec := by unfold c_Python_hamt_c__PyHamt_New_L2412_spec c_Python_hamt_c__PyHamt_New_L2412_fn; c_wp

/-- Mirror of `Python/hamt.c:2555-2558` (`hamt_iter_yield_items`). -/
def c_Python_hamt_c_hamt_iter_yield_items_L2555_fn : CFunc :=
  { name := "hamt_iter_yield_items"
    pyFile := "Python/hamt.c"
    lineStart := 2555
    lineEnd := 2558
    params := ["key", "val"]
    body := (.ret (.call "_PyTuple_FromPair" [(.var "key"), (.var "val")])) }

def c_Python_hamt_c_hamt_iter_yield_items_L2555_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_val : CVal),
    callCFuncRet c_Python_hamt_c_hamt_iter_yield_items_L2555_fn [a_key, a_val] h = (defaultCEnv "_PyTuple_FromPair" [a_key, a_val] h).1

theorem c_Python_hamt_c_hamt_iter_yield_items_L2555_thm : c_Python_hamt_c_hamt_iter_yield_items_L2555_spec := by unfold c_Python_hamt_c_hamt_iter_yield_items_L2555_spec c_Python_hamt_c_hamt_iter_yield_items_L2555_fn; c_wp

/-- Mirror of `Python/hamt.c:2561-2565` (`_PyHamt_NewIterItems`). -/
def c_Python_hamt_c__PyHamt_NewIterItems_L2561_fn : CFunc :=
  { name := "_PyHamt_NewIterItems"
    pyFile := "Python/hamt.c"
    lineStart := 2561
    lineEnd := 2565
    params := ["o"]
    body := (.ret (.call "hamt_baseiter_new" [(.unop .addr (.var "_PyHamtItems_Type")), (.var "hamt_iter_yield_items"), (.var "o")])) }

def c_Python_hamt_c__PyHamt_NewIterItems_L2561_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    callCFuncRet c_Python_hamt_c__PyHamt_NewIterItems_L2561_fn [a_o] h = (defaultCEnv "hamt_baseiter_new" [(evalUnOp .addr .null), .null, a_o] h).1

theorem c_Python_hamt_c__PyHamt_NewIterItems_L2561_thm : c_Python_hamt_c__PyHamt_NewIterItems_L2561_spec := by unfold c_Python_hamt_c__PyHamt_NewIterItems_L2561_spec c_Python_hamt_c__PyHamt_NewIterItems_L2561_fn; c_wp

/-- Mirror of `Python/hamt.c:2578-2581` (`hamt_iter_yield_keys`). -/
def c_Python_hamt_c_hamt_iter_yield_keys_L2578_fn : CFunc :=
  { name := "hamt_iter_yield_keys"
    pyFile := "Python/hamt.c"
    lineStart := 2578
    lineEnd := 2581
    params := ["key", "val"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "key")])) }

def c_Python_hamt_c_hamt_iter_yield_keys_L2578_spec : Prop :=
  ∀ (h : CHeap) (o_key : Nat) (a_val : CVal),
    callCFuncRet c_Python_hamt_c_hamt_iter_yield_keys_L2578_fn [(.ptr o_key), a_val] h = (.ptr o_key)

theorem c_Python_hamt_c_hamt_iter_yield_keys_L2578_thm : c_Python_hamt_c_hamt_iter_yield_keys_L2578_spec := by unfold c_Python_hamt_c_hamt_iter_yield_keys_L2578_spec c_Python_hamt_c_hamt_iter_yield_keys_L2578_fn; c_wp

/-- Mirror of `Python/hamt.c:2584-2588` (`_PyHamt_NewIterKeys`). -/
def c_Python_hamt_c__PyHamt_NewIterKeys_L2584_fn : CFunc :=
  { name := "_PyHamt_NewIterKeys"
    pyFile := "Python/hamt.c"
    lineStart := 2584
    lineEnd := 2588
    params := ["o"]
    body := (.ret (.call "hamt_baseiter_new" [(.unop .addr (.var "_PyHamtKeys_Type")), (.var "hamt_iter_yield_keys"), (.var "o")])) }

def c_Python_hamt_c__PyHamt_NewIterKeys_L2584_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    callCFuncRet c_Python_hamt_c__PyHamt_NewIterKeys_L2584_fn [a_o] h = (defaultCEnv "hamt_baseiter_new" [(evalUnOp .addr .null), .null, a_o] h).1

theorem c_Python_hamt_c__PyHamt_NewIterKeys_L2584_thm : c_Python_hamt_c__PyHamt_NewIterKeys_L2584_spec := by unfold c_Python_hamt_c__PyHamt_NewIterKeys_L2584_spec c_Python_hamt_c__PyHamt_NewIterKeys_L2584_fn; c_wp

/-- Mirror of `Python/fileutils.c:960-971` (`_Py_GetLocaleEncodingObject`). -/
def c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn : CFunc :=
  { name := "_Py_GetLocaleEncodingObject"
    pyFile := "Python/fileutils.c"
    lineStart := 960
    lineEnd := 971
    params := []
    body := (.seq (.callAssign "encoding" "_Py_GetLocaleEncoding" []) (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "str" "PyUnicode_FromWideChar" [(.var "encoding"), (.unop .neg (.int 1))]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "encoding")])) (.ret (.var "str")))))) }

def c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_Py_GetLocaleEncoding" [] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_GetLocaleEncoding" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn [] h = (defaultCEnv "PyUnicode_FromWideChar" [(defaultCEnv "_Py_GetLocaleEncoding" [] h).1, (evalUnOp .neg (.int 1))] (defaultCEnv "_Py_GetLocaleEncoding" [] h).2).1))

theorem c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_thm : c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_spec := by unfold c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_spec c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_fn; c_wp

/-- Mirror of `Python/fileutils.c:1257-1313` (`_Py_fstat_noraise`). -/
def c_Python_fileutils_c__Py_fstat_noraise_L1257_fn : CFunc :=
  { name := "_Py_fstat_noraise"
    pyFile := "Python/fileutils.c"
    lineStart := 1257
    lineEnd := 1313
    params := ["fd", "status"]
    body := (.ret (.call "fstat" [(.var "fd"), (.var "status")])) }

def c_Python_fileutils_c__Py_fstat_noraise_L1257_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_status : CVal),
    callCFuncRet c_Python_fileutils_c__Py_fstat_noraise_L1257_fn [a_fd, a_status] h = (defaultCEnv "fstat" [a_fd, a_status] h).1

theorem c_Python_fileutils_c__Py_fstat_noraise_L1257_thm : c_Python_fileutils_c__Py_fstat_noraise_L1257_spec := by unfold c_Python_fileutils_c__Py_fstat_noraise_L1257_spec c_Python_fileutils_c__Py_fstat_noraise_L1257_fn; c_wp

/-- Mirror of `Python/fileutils.c:1331-1350` (`_Py_fstat`). -/
def c_Python_fileutils_c__Py_fstat_L1331_fn : CFunc :=
  { name := "_Py_fstat"
    pyFile := "Python/fileutils.c"
    lineStart := 1331
    lineEnd := 1350
    params := ["fd", "status"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "res" "_Py_fstat_noraise" [(.var "fd"), (.var "status")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_fileutils_c__Py_fstat_L1331_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_status : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_fstat_noraise" [a_fd, a_status] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_fstat_L1331_fn [a_fd, a_status] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_fstat_noraise" [a_fd, a_status] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_fstat_L1331_fn [a_fd, a_status] h = (.int 0)))

theorem c_Python_fileutils_c__Py_fstat_L1331_thm : c_Python_fileutils_c__Py_fstat_L1331_spec := by unfold c_Python_fileutils_c__Py_fstat_L1331_spec c_Python_fileutils_c__Py_fstat_L1331_fn; c_wp

/-- Mirror of `Python/fileutils.c:1354-1374` (`_Py_wstat`). -/
def c_Python_fileutils_c__Py_wstat_L1354_fn : CFunc :=
  { name := "_Py_wstat"
    pyFile := "Python/fileutils.c"
    lineStart := 1354
    lineEnd := 1374
    params := ["path", "buf"]
    body := (.seq (.callAssign "fname" "_Py_EncodeLocaleRaw" [(.var "path"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "fname") (.int 0)) (.seq (.exprStmt (.int 22)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "err" "stat" [(.var "fname"), (.var "buf")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "fname")])) (.ret (.var "err")))))) }

def c_Python_fileutils_c__Py_wstat_L1354_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_buf : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wstat_L1354_fn [a_path, a_buf] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_wstat_L1354_fn [a_path, a_buf] h = (defaultCEnv "stat" [(defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (.int 0)] h).1, a_buf] (defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (.int 0)] h).2).1))

theorem c_Python_fileutils_c__Py_wstat_L1354_thm : c_Python_fileutils_c__Py_wstat_L1354_spec := by unfold c_Python_fileutils_c__Py_wstat_L1354_spec c_Python_fileutils_c__Py_wstat_L1354_fn; c_wp

/-- Mirror of `Python/fileutils.c:1384-1415` (`_Py_stat`). -/
def c_Python_fileutils_c__Py_stat_L1384_fn : CFunc :=
  { name := "_Py_stat"
    pyFile := "Python/fileutils.c"
    lineStart := 1384
    lineEnd := 1415
    params := ["path", "statbuf"]
    body := (.seq (.callAssign "bytes" "PyUnicode_EncodeFSDefault" [(.var "path")]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.ret (.unop .neg (.int 2))) .nop) (.seq (.ifElse (.binop .eq (.call "PyBytes_AsStringAndSize" [(.var "bytes"), (.unop .addr (.var "cpath")), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.ret (.unop .neg (.int 2)))) .nop) (.seq (.callAssign "ret" "stat" [(.var "cpath"), (.var "statbuf")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.ret (.var "ret"))))))) }

def c_Python_fileutils_c__Py_stat_L1384_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_statbuf : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_stat_L1384_fn [a_path, a_statbuf] h = (evalUnOp .neg (.int 2)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyBytes_AsStringAndSize" [(defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_stat_L1384_fn [a_path, a_statbuf] h = (evalUnOp .neg (.int 2)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyBytes_AsStringAndSize" [(defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_stat_L1384_fn [a_path, a_statbuf] h = (defaultCEnv "stat" [.null, a_statbuf] (defaultCEnv "PyBytes_AsStringAndSize" [(defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).1, (evalUnOp .addr .null), (.int 0)] (defaultCEnv "PyUnicode_EncodeFSDefault" [a_path] h).2).2).1))

theorem c_Python_fileutils_c__Py_stat_L1384_thm : c_Python_fileutils_c__Py_stat_L1384_spec := by unfold c_Python_fileutils_c__Py_stat_L1384_spec c_Python_fileutils_c__Py_stat_L1384_fn; c_wp

/-- Mirror of `Python/fileutils.c:1427-1458` (`get_inheritable`). -/
def c_Python_fileutils_c_get_inheritable_L1427_fn : CFunc :=
  { name := "get_inheritable"
    pyFile := "Python/fileutils.c"
    lineStart := 1427
    lineEnd := 1458
    params := ["fd", "raise"]
    body := (.seq (.callAssign "flags" "fcntl" [(.var "fd"), (.int 1), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.seq (.ifElse (.var "raise") (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.unop .not (.binop .band (.var "flags") (.int 1)))))) }

def c_Python_fileutils_c_get_inheritable_L1427_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_raise : CVal),
    (((evalBinOp .eq (defaultCEnv "fcntl" [a_fd, (.int 1), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (a_raise).truthy = true → (callCFuncRet c_Python_fileutils_c_get_inheritable_L1427_fn [a_fd, a_raise] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "fcntl" [a_fd, (.int 1), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (a_raise).truthy = false → (callCFuncRet c_Python_fileutils_c_get_inheritable_L1427_fn [a_fd, a_raise] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "fcntl" [a_fd, (.int 1), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_fileutils_c_get_inheritable_L1427_fn [a_fd, a_raise] h = (evalUnOp .not (evalBinOp .band (defaultCEnv "fcntl" [a_fd, (.int 1), (.int 0)] h).1 (.int 1)))))

theorem c_Python_fileutils_c_get_inheritable_L1427_thm : c_Python_fileutils_c_get_inheritable_L1427_spec := by unfold c_Python_fileutils_c_get_inheritable_L1427_spec c_Python_fileutils_c_get_inheritable_L1427_fn; c_wp

/-- Mirror of `Python/fileutils.c:1464-1467` (`_Py_get_inheritable`). -/
def c_Python_fileutils_c__Py_get_inheritable_L1464_fn : CFunc :=
  { name := "_Py_get_inheritable"
    pyFile := "Python/fileutils.c"
    lineStart := 1464
    lineEnd := 1467
    params := ["fd"]
    body := (.ret (.call "get_inheritable" [(.var "fd"), (.int 1)])) }

def c_Python_fileutils_c__Py_get_inheritable_L1464_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    callCFuncRet c_Python_fileutils_c__Py_get_inheritable_L1464_fn [a_fd] h = (defaultCEnv "get_inheritable" [a_fd, (.int 1)] h).1

theorem c_Python_fileutils_c__Py_get_inheritable_L1464_thm : c_Python_fileutils_c__Py_get_inheritable_L1464_spec := by unfold c_Python_fileutils_c__Py_get_inheritable_L1464_spec c_Python_fileutils_c__Py_get_inheritable_L1464_fn; c_wp

/-- Mirror of `Python/fileutils.c:1604-1607` (`make_non_inheritable`). -/
def c_Python_fileutils_c_make_non_inheritable_L1604_fn : CFunc :=
  { name := "make_non_inheritable"
    pyFile := "Python/fileutils.c"
    lineStart := 1604
    lineEnd := 1607
    params := ["fd"]
    body := (.ret (.call "set_inheritable" [(.var "fd"), (.int 0), (.int 0), (.int 0)])) }

def c_Python_fileutils_c_make_non_inheritable_L1604_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    callCFuncRet c_Python_fileutils_c_make_non_inheritable_L1604_fn [a_fd] h = (defaultCEnv "set_inheritable" [a_fd, (.int 0), (.int 0), (.int 0)] h).1

theorem c_Python_fileutils_c_make_non_inheritable_L1604_thm : c_Python_fileutils_c_make_non_inheritable_L1604_spec := by unfold c_Python_fileutils_c_make_non_inheritable_L1604_spec c_Python_fileutils_c_make_non_inheritable_L1604_fn; c_wp

/-- Mirror of `Python/fileutils.c:1626-1629` (`_Py_set_inheritable`). -/
def c_Python_fileutils_c__Py_set_inheritable_L1626_fn : CFunc :=
  { name := "_Py_set_inheritable"
    pyFile := "Python/fileutils.c"
    lineStart := 1626
    lineEnd := 1629
    params := ["fd", "inheritable", "atomic_flag_works"]
    body := (.ret (.call "set_inheritable" [(.var "fd"), (.var "inheritable"), (.int 1), (.var "atomic_flag_works")])) }

def c_Python_fileutils_c__Py_set_inheritable_L1626_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_inheritable : CVal) (a_atomic_flag_works : CVal),
    callCFuncRet c_Python_fileutils_c__Py_set_inheritable_L1626_fn [a_fd, a_inheritable, a_atomic_flag_works] h = (defaultCEnv "set_inheritable" [a_fd, a_inheritable, (.int 1), a_atomic_flag_works] h).1

theorem c_Python_fileutils_c__Py_set_inheritable_L1626_thm : c_Python_fileutils_c__Py_set_inheritable_L1626_spec := by unfold c_Python_fileutils_c__Py_set_inheritable_L1626_spec c_Python_fileutils_c__Py_set_inheritable_L1626_fn; c_wp

/-- Mirror of `Python/fileutils.c:1635-1638` (`_Py_set_inheritable_async_safe`). -/
def c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_fn : CFunc :=
  { name := "_Py_set_inheritable_async_safe"
    pyFile := "Python/fileutils.c"
    lineStart := 1635
    lineEnd := 1638
    params := ["fd", "inheritable", "atomic_flag_works"]
    body := (.ret (.call "set_inheritable" [(.var "fd"), (.var "inheritable"), (.int 0), (.var "atomic_flag_works")])) }

def c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_inheritable : CVal) (a_atomic_flag_works : CVal),
    callCFuncRet c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_fn [a_fd, a_inheritable, a_atomic_flag_works] h = (defaultCEnv "set_inheritable" [a_fd, a_inheritable, (.int 0), a_atomic_flag_works] h).1

theorem c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_thm : c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_spec := by unfold c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_spec c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_fn; c_wp

/-- Mirror of `Python/fileutils.c:1712-1717` (`_Py_open`). -/
def c_Python_fileutils_c__Py_open_L1712_fn : CFunc :=
  { name := "_Py_open"
    pyFile := "Python/fileutils.c"
    lineStart := 1712
    lineEnd := 1717
    params := ["pathname", "flags"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.ret (.call "_Py_open_impl" [(.var "pathname"), (.var "flags"), (.int 1)]))) }

def c_Python_fileutils_c__Py_open_L1712_spec : Prop :=
  ∀ (h : CHeap) (a_pathname : CVal) (a_flags : CVal),
    callCFuncRet c_Python_fileutils_c__Py_open_L1712_fn [a_pathname, a_flags] h = (defaultCEnv "_Py_open_impl" [a_pathname, a_flags, (.int 1)] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).1

theorem c_Python_fileutils_c__Py_open_L1712_thm : c_Python_fileutils_c__Py_open_L1712_spec := by unfold c_Python_fileutils_c__Py_open_L1712_spec c_Python_fileutils_c__Py_open_L1712_fn; c_wp

/-- Mirror of `Python/fileutils.c:1726-1729` (`_Py_open_noraise`). -/
def c_Python_fileutils_c__Py_open_noraise_L1726_fn : CFunc :=
  { name := "_Py_open_noraise"
    pyFile := "Python/fileutils.c"
    lineStart := 1726
    lineEnd := 1729
    params := ["pathname", "flags"]
    body := (.ret (.call "_Py_open_impl" [(.var "pathname"), (.var "flags"), (.int 0)])) }

def c_Python_fileutils_c__Py_open_noraise_L1726_spec : Prop :=
  ∀ (h : CHeap) (a_pathname : CVal) (a_flags : CVal),
    callCFuncRet c_Python_fileutils_c__Py_open_noraise_L1726_fn [a_pathname, a_flags] h = (defaultCEnv "_Py_open_impl" [a_pathname, a_flags, (.int 0)] h).1

theorem c_Python_fileutils_c__Py_open_noraise_L1726_thm : c_Python_fileutils_c__Py_open_noraise_L1726_spec := by unfold c_Python_fileutils_c__Py_open_noraise_L1726_spec c_Python_fileutils_c__Py_open_noraise_L1726_fn; c_wp

/-- Mirror of `Python/fileutils.c:1871-1874` (`Py_fclose`). -/
def c_Python_fileutils_c_Py_fclose_L1871_fn : CFunc :=
  { name := "Py_fclose"
    pyFile := "Python/fileutils.c"
    lineStart := 1871
    lineEnd := 1874
    params := ["file"]
    body := (.ret (.call "fclose" [(.var "file")])) }

def c_Python_fileutils_c_Py_fclose_L1871_spec : Prop :=
  ∀ (h : CHeap) (a_file : CVal),
    callCFuncRet c_Python_fileutils_c_Py_fclose_L1871_fn [a_file] h = (defaultCEnv "fclose" [a_file] h).1

theorem c_Python_fileutils_c_Py_fclose_L1871_thm : c_Python_fileutils_c_Py_fclose_L1871_spec := by unfold c_Python_fileutils_c_Py_fclose_L1871_spec c_Python_fileutils_c_Py_fclose_L1871_fn; c_wp

/-- Mirror of `Python/fileutils.c:2061-2071` (`_Py_write`). -/
def c_Python_fileutils_c__Py_write_L2061_fn : CFunc :=
  { name := "_Py_write"
    pyFile := "Python/fileutils.c"
    lineStart := 2061
    lineEnd := 2071
    params := ["fd", "buf", "count"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_Py_write_impl" [(.var "fd"), (.var "buf"), (.var "count"), (.int 1)])))) }

def c_Python_fileutils_c__Py_write_L2061_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_buf : CVal) (a_count : CVal),
    callCFuncRet c_Python_fileutils_c__Py_write_L2061_fn [a_fd, a_buf, a_count] h = (defaultCEnv "_Py_write_impl" [a_fd, a_buf, a_count, (.int 1)] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).1

theorem c_Python_fileutils_c__Py_write_L2061_thm : c_Python_fileutils_c__Py_write_L2061_spec := by unfold c_Python_fileutils_c__Py_write_L2061_spec c_Python_fileutils_c__Py_write_L2061_fn; c_wp

/-- Mirror of `Python/fileutils.c:2081-2084` (`_Py_write_noraise`). -/
def c_Python_fileutils_c__Py_write_noraise_L2081_fn : CFunc :=
  { name := "_Py_write_noraise"
    pyFile := "Python/fileutils.c"
    lineStart := 2081
    lineEnd := 2084
    params := ["fd", "buf", "count"]
    body := (.ret (.call "_Py_write_impl" [(.var "fd"), (.var "buf"), (.var "count"), (.int 0)])) }

def c_Python_fileutils_c__Py_write_noraise_L2081_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_buf : CVal) (a_count : CVal),
    callCFuncRet c_Python_fileutils_c__Py_write_noraise_L2081_fn [a_fd, a_buf, a_count] h = (defaultCEnv "_Py_write_impl" [a_fd, a_buf, a_count, (.int 0)] h).1

theorem c_Python_fileutils_c__Py_write_noraise_L2081_thm : c_Python_fileutils_c__Py_write_noraise_L2081_spec := by unfold c_Python_fileutils_c__Py_write_noraise_L2081_spec c_Python_fileutils_c__Py_write_noraise_L2081_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-hamt-c-PyHamt-NewIterValues-L2607"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_NewIterValues"]
    statement := "_PyHamt_NewIterValues satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2607-2611"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_NewIterValues_L2607_spec
    thm := some ``c_Python_hamt_c__PyHamt_NewIterValues_L2607_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-new-L2626"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_new"]
    statement := "hamt_tp_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2626-2629"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_new_L2626_spec
    thm := some ``c_Python_hamt_c_hamt_tp_new_L2626_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-contains-L2695"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_contains"]
    statement := "hamt_tp_contains satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2695-2700"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_contains_L2695_spec
    thm := some ``c_Python_hamt_c_hamt_tp_contains_L2695_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-len-L2722"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_len"]
    statement := "hamt_tp_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2722-2726"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_len_L2722_spec
    thm := some ``c_Python_hamt_c_hamt_tp_len_L2722_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-iter-L2729"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_iter"]
    statement := "hamt_tp_iter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2729-2733"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_iter_L2729_spec
    thm := some ``c_Python_hamt_c_hamt_tp_iter_L2729_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-set-L2736"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_set"]
    statement := "hamt_py_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:2736-2747"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_set_L2736_spec
    thm := some ``c_Python_hamt_c_hamt_py_set_L2736_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-delete-L2778"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_delete"]
    statement := "hamt_py_delete satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2778-2782"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_delete_L2778_spec
    thm := some ``c_Python_hamt_c_hamt_py_delete_L2778_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-items-L2785"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_items"]
    statement := "hamt_py_items satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2785-2789"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_items_L2785_spec
    thm := some ``c_Python_hamt_c_hamt_py_items_L2785_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-values-L2792"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_values"]
    statement := "hamt_py_values satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2792-2796"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_values_L2792_spec
    thm := some ``c_Python_hamt_c_hamt_py_values_L2792_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-keys-L2799"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_keys"]
    statement := "hamt_py_keys satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2799-2803"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_keys_L2799_spec
    thm := some ``c_Python_hamt_c_hamt_py_keys_L2799_thm },
  { id := "c-wp-Python-optimizer-c-PyExecutor-Free-L255"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyExecutor_Free"]
    statement := "_PyExecutor_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:255-261"
    status := .proven
    prop := ``c_Python_optimizer_c__PyExecutor_Free_L255_spec
    thm := some ``c_Python_optimizer_c__PyExecutor_Free_L255_thm },
  { id := "c-wp-Python-optimizer-c-PyDumpExecutors-L2269"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyDumpExecutors"]
    statement := "_PyDumpExecutors satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:2269-2280"
    status := .proven
    prop := ``c_Python_optimizer_c__PyDumpExecutors_L2269_spec
    thm := some ``c_Python_optimizer_c__PyDumpExecutors_L2269_thm },
  { id := "c-wp-Python-optimizer-c-PyDumpExecutors-L2285"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyDumpExecutors"]
    statement := "_PyDumpExecutors satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:2285-2289"
    status := .proven
    prop := ``c_Python_optimizer_c__PyDumpExecutors_L2285_spec
    thm := some ``c_Python_optimizer_c__PyDumpExecutors_L2285_thm },
  { id := "c-wp-Python-hamt-c-hamt-find-L2291"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_find"]
    statement := "hamt_find satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/hamt.c:2291-2303"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_find_L2291_spec
    thm := some ``c_Python_hamt_c_hamt_find_L2291_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-Len-L2388"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_Len"]
    statement := "_PyHamt_Len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2388-2391"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_Len_L2388_spec
    thm := some ``c_Python_hamt_c__PyHamt_Len_L2388_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-New-L2412"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_New"]
    statement := "_PyHamt_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2412-2417"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_New_L2412_spec
    thm := some ``c_Python_hamt_c__PyHamt_New_L2412_thm },
  { id := "c-wp-Python-hamt-c-hamt-iter-yield-items-L2555"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_iter_yield_items"]
    statement := "hamt_iter_yield_items satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2555-2558"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_iter_yield_items_L2555_spec
    thm := some ``c_Python_hamt_c_hamt_iter_yield_items_L2555_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-NewIterItems-L2561"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_NewIterItems"]
    statement := "_PyHamt_NewIterItems satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2561-2565"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_NewIterItems_L2561_spec
    thm := some ``c_Python_hamt_c__PyHamt_NewIterItems_L2561_thm },
  { id := "c-wp-Python-hamt-c-hamt-iter-yield-keys-L2578"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_iter_yield_keys"]
    statement := "hamt_iter_yield_keys satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2578-2581"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_iter_yield_keys_L2578_spec
    thm := some ``c_Python_hamt_c_hamt_iter_yield_keys_L2578_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-NewIterKeys-L2584"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_NewIterKeys"]
    statement := "_PyHamt_NewIterKeys satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hamt.c:2584-2588"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_NewIterKeys_L2584_spec
    thm := some ``c_Python_hamt_c__PyHamt_NewIterKeys_L2584_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetLocaleEncodingObject-L960"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetLocaleEncodingObject"]
    statement := "_Py_GetLocaleEncodingObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:960-971"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_spec
    thm := some ``c_Python_fileutils_c__Py_GetLocaleEncodingObject_L960_thm },
  { id := "c-wp-Python-fileutils-c-Py-fstat-noraise-L1257"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_fstat_noraise"]
    statement := "_Py_fstat_noraise satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1257-1313"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_fstat_noraise_L1257_spec
    thm := some ``c_Python_fileutils_c__Py_fstat_noraise_L1257_thm },
  { id := "c-wp-Python-fileutils-c-Py-fstat-L1331"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_fstat"]
    statement := "_Py_fstat satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:1331-1350"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_fstat_L1331_spec
    thm := some ``c_Python_fileutils_c__Py_fstat_L1331_thm },
  { id := "c-wp-Python-fileutils-c-Py-wstat-L1354"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_wstat"]
    statement := "_Py_wstat satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:1354-1374"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_wstat_L1354_spec
    thm := some ``c_Python_fileutils_c__Py_wstat_L1354_thm },
  { id := "c-wp-Python-fileutils-c-Py-stat-L1384"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_stat"]
    statement := "_Py_stat satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:1384-1415"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_stat_L1384_spec
    thm := some ``c_Python_fileutils_c__Py_stat_L1384_thm },
  { id := "c-wp-Python-fileutils-c-get-inheritable-L1427"
    pyFile := "Python/fileutils.c"
    pyFns := ["get_inheritable"]
    statement := "get_inheritable satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:1427-1458"
    status := .proven
    prop := ``c_Python_fileutils_c_get_inheritable_L1427_spec
    thm := some ``c_Python_fileutils_c_get_inheritable_L1427_thm },
  { id := "c-wp-Python-fileutils-c-Py-get-inheritable-L1464"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_get_inheritable"]
    statement := "_Py_get_inheritable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1464-1467"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_get_inheritable_L1464_spec
    thm := some ``c_Python_fileutils_c__Py_get_inheritable_L1464_thm },
  { id := "c-wp-Python-fileutils-c-make-non-inheritable-L1604"
    pyFile := "Python/fileutils.c"
    pyFns := ["make_non_inheritable"]
    statement := "make_non_inheritable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1604-1607"
    status := .proven
    prop := ``c_Python_fileutils_c_make_non_inheritable_L1604_spec
    thm := some ``c_Python_fileutils_c_make_non_inheritable_L1604_thm },
  { id := "c-wp-Python-fileutils-c-Py-set-inheritable-L1626"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_set_inheritable"]
    statement := "_Py_set_inheritable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1626-1629"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_set_inheritable_L1626_spec
    thm := some ``c_Python_fileutils_c__Py_set_inheritable_L1626_thm },
  { id := "c-wp-Python-fileutils-c-Py-set-inheritable-async-safe-L1635"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_set_inheritable_async_safe"]
    statement := "_Py_set_inheritable_async_safe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1635-1638"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_spec
    thm := some ``c_Python_fileutils_c__Py_set_inheritable_async_safe_L1635_thm },
  { id := "c-wp-Python-fileutils-c-Py-open-L1712"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_open"]
    statement := "_Py_open satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1712-1717"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_open_L1712_spec
    thm := some ``c_Python_fileutils_c__Py_open_L1712_thm },
  { id := "c-wp-Python-fileutils-c-Py-open-noraise-L1726"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_open_noraise"]
    statement := "_Py_open_noraise satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1726-1729"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_open_noraise_L1726_spec
    thm := some ``c_Python_fileutils_c__Py_open_noraise_L1726_thm },
  { id := "c-wp-Python-fileutils-c-Py-fclose-L1871"
    pyFile := "Python/fileutils.c"
    pyFns := ["Py_fclose"]
    statement := "Py_fclose satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:1871-1874"
    status := .proven
    prop := ``c_Python_fileutils_c_Py_fclose_L1871_spec
    thm := some ``c_Python_fileutils_c_Py_fclose_L1871_thm },
  { id := "c-wp-Python-fileutils-c-Py-write-L2061"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_write"]
    statement := "_Py_write satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:2061-2071"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_write_L2061_spec
    thm := some ``c_Python_fileutils_c__Py_write_L2061_thm },
  { id := "c-wp-Python-fileutils-c-Py-write-noraise-L2081"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_write_noraise"]
    statement := "_Py_write_noraise satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/fileutils.c:2081-2084"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_write_noraise_L2081_spec
    thm := some ``c_Python_fileutils_c__Py_write_noraise_L2081_thm }
]

end PyLean.CWP.CWave10c
