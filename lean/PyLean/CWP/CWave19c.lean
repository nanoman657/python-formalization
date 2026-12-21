import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/optimizer.c:233-236` (`is_valid`). -/
def c_Python_optimizer_c_is_valid_L233_fn : CFunc :=
  { name := "is_valid"
    pyFile := "Python/optimizer.c"
    lineStart := 233
    lineEnd := 236
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "PyBool_FromLong" [(.field (.field (.var "self") "vm_data") "valid")])) }

def c_Python_optimizer_c_is_valid_L233_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Python_optimizer_c_is_valid_L233_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyBool_FromLong" [(fieldVal h (h.fields o_self "vm_data") "valid")] h).1

theorem c_Python_optimizer_c_is_valid_L233_thm : c_Python_optimizer_c_is_valid_L233_spec := by unfold c_Python_optimizer_c_is_valid_L233_spec c_Python_optimizer_c_is_valid_L233_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:239-242` (`get_opcode`). -/
def c_Python_optimizer_c_get_opcode_L239_fn : CFunc :=
  { name := "get_opcode"
    pyFile := "Python/optimizer.c"
    lineStart := 239
    lineEnd := 242
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "PyLong_FromUnsignedLong" [(.field (.field (.var "self") "vm_data") "opcode")])) }

def c_Python_optimizer_c_get_opcode_L239_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Python_optimizer_c_get_opcode_L239_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyLong_FromUnsignedLong" [(fieldVal h (h.fields o_self "vm_data") "opcode")] h).1

theorem c_Python_optimizer_c_get_opcode_L239_thm : c_Python_optimizer_c_get_opcode_L239_spec := by unfold c_Python_optimizer_c_get_opcode_L239_spec c_Python_optimizer_c_get_opcode_L239_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:245-248` (`get_oparg`). -/
def c_Python_optimizer_c_get_oparg_L245_fn : CFunc :=
  { name := "get_oparg"
    pyFile := "Python/optimizer.c"
    lineStart := 245
    lineEnd := 248
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "PyLong_FromUnsignedLong" [(.field (.field (.var "self") "vm_data") "oparg")])) }

def c_Python_optimizer_c_get_oparg_L245_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Python_optimizer_c_get_oparg_L245_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyLong_FromUnsignedLong" [(fieldVal h (h.fields o_self "vm_data") "oparg")] h).1

theorem c_Python_optimizer_c_get_oparg_L245_thm : c_Python_optimizer_c_get_oparg_L245_spec := by unfold c_Python_optimizer_c_get_oparg_L245_spec c_Python_optimizer_c_get_oparg_L245_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:333-338` (`uop_dealloc`). -/
def c_Python_optimizer_c_uop_dealloc_L333_fn : CFunc :=
  { name := "uop_dealloc"
    pyFile := "Python/optimizer.c"
    lineStart := 333
    lineEnd := 338
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "executor_invalidate" [(.var "op")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "self") "vm_data") "code") (.int 0))])) (.exprStmt (.call "add_to_pending_deletion_list" [(.var "self")]))))) }

def c_Python_optimizer_c_uop_dealloc_L333_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (callCFuncHeap c_Python_optimizer_c_uop_dealloc_L333_fn [(CVal.ptr o_op)] h).fields = ((defaultCEnv "add_to_pending_deletion_list" [(CVal.ptr o_op)] (defaultCEnv "executor_invalidate" [(CVal.ptr o_op)] h).2).2).fields ∧
    (callCFuncHeap c_Python_optimizer_c_uop_dealloc_L333_fn [(CVal.ptr o_op)] h).exc = ((defaultCEnv "add_to_pending_deletion_list" [(CVal.ptr o_op)] (defaultCEnv "executor_invalidate" [(CVal.ptr o_op)] h).2).2).exc

theorem c_Python_optimizer_c_uop_dealloc_L333_thm : c_Python_optimizer_c_uop_dealloc_L333_spec := by unfold c_Python_optimizer_c_uop_dealloc_L333_spec c_Python_optimizer_c_uop_dealloc_L333_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:341-347` (`_PyUOpName`). -/
def c_Python_optimizer_c__PyUOpName_L341_fn : CFunc :=
  { name := "_PyUOpName"
    pyFile := "Python/optimizer.c"
    lineStart := 341
    lineEnd := 347
    params := ["index"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .gt (.var "index") (.int 1663))) (.ret (.int 0)) .nop) (.ret (.index (.var "_PyOpcode_uop_name") (.var "index")))) }

def c_Python_optimizer_c__PyUOpName_L341_spec : Prop :=
  ∀ (h : CHeap) (i_index : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_index) (CVal.int 0)) (evalBinOp .gt (CVal.int i_index) (CVal.int 1663)))).truthy = true → (callCFuncRet c_Python_optimizer_c__PyUOpName_L341_fn [(CVal.int i_index)] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_index) (CVal.int 0)) (evalBinOp .gt (CVal.int i_index) (CVal.int 1663)))).truthy = false → (callCFuncRet c_Python_optimizer_c__PyUOpName_L341_fn [(CVal.int i_index)] h = (indexVal h CVal.null (CVal.int i_index))))

theorem c_Python_optimizer_c__PyUOpName_L341_thm : c_Python_optimizer_c__PyUOpName_L341_spec := by unfold c_Python_optimizer_c__PyUOpName_L341_spec c_Python_optimizer_c__PyUOpName_L341_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:387-391` (`uop_len`). -/
def c_Python_optimizer_c_uop_len_L387_fn : CFunc :=
  { name := "uop_len"
    pyFile := "Python/optimizer.c"
    lineStart := 387
    lineEnd := 391
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.field (.var "self") "code_size"))) }

def c_Python_optimizer_c_uop_len_L387_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Python_optimizer_c_uop_len_L387_fn [(CVal.ptr o_op)] h = (h.fields o_op "code_size")

theorem c_Python_optimizer_c_uop_len_L387_thm : c_Python_optimizer_c_uop_len_L387_spec := by unfold c_Python_optimizer_c_uop_len_L387_spec c_Python_optimizer_c_uop_len_L387_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1919-1930` (`executor_invalidate`). -/
def c_Python_optimizer_c_executor_invalidate_L1919_fn : CFunc :=
  { name := "executor_invalidate"
    pyFile := "Python/optimizer.c"
    lineStart := 1919
    lineEnd := 1930
    params := ["op"]
    body := (.seq (.assignLocal "executor" (.var "op")) (.seq (.ifElse (.unop .not (.field (.field (.var "executor") "vm_data") "valid")) (.ret .void) .nop) (.seq (.assignField (.field (.var "executor") "vm_data") "valid" (.int 0)) (.seq (.exprStmt (.call "unlink_executor" [(.var "executor")])) (.seq (.exprStmt (.call "executor_clear_exits" [(.var "executor")])) (.seq (.exprStmt (.call "_Py_ExecutorDetach" [(.var "executor")])) (.exprStmt (.call "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/optimizer.c"), (.int 1929), (.var "op")])))))))) }

def c_Python_optimizer_c_executor_invalidate_L1919_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (fieldVal h (h.fields o_op "vm_data") "valid"))).truthy = true → (callCFuncRet c_Python_optimizer_c_executor_invalidate_L1919_fn [(CVal.ptr o_op)] h = CVal.void)) ∧
    (((evalUnOp .not (fieldVal h (h.fields o_op "vm_data") "valid"))).truthy = false → ((callCFuncHeap c_Python_optimizer_c_executor_invalidate_L1919_fn [(CVal.ptr o_op)] h).fields = ((defaultCEnv "_PyObject_GC_UNTRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/optimizer.c"), (CVal.int 1929), (CVal.ptr o_op)] (defaultCEnv "_Py_ExecutorDetach" [(CVal.ptr o_op)] (defaultCEnv "executor_clear_exits" [(CVal.ptr o_op)] (defaultCEnv "unlink_executor" [(CVal.ptr o_op)] (setFieldVal h (h.fields o_op "vm_data") "valid" (CVal.int 0))).2).2).2).2).fields ∧ (callCFuncHeap c_Python_optimizer_c_executor_invalidate_L1919_fn [(CVal.ptr o_op)] h).exc = ((defaultCEnv "_PyObject_GC_UNTRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/optimizer.c"), (CVal.int 1929), (CVal.ptr o_op)] (defaultCEnv "_Py_ExecutorDetach" [(CVal.ptr o_op)] (defaultCEnv "executor_clear_exits" [(CVal.ptr o_op)] (defaultCEnv "unlink_executor" [(CVal.ptr o_op)] (setFieldVal h (h.fields o_op "vm_data") "valid" (CVal.int 0))).2).2).2).2).exc))

theorem c_Python_optimizer_c_executor_invalidate_L1919_thm : c_Python_optimizer_c_executor_invalidate_L1919_spec := by unfold c_Python_optimizer_c_executor_invalidate_L1919_spec c_Python_optimizer_c_executor_invalidate_L1919_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1933-1937` (`executor_clear`). -/
def c_Python_optimizer_c_executor_clear_L1933_fn : CFunc :=
  { name := "executor_clear"
    pyFile := "Python/optimizer.c"
    lineStart := 1933
    lineEnd := 1937
    params := ["op"]
    body := (.seq (.exprStmt (.call "executor_invalidate" [(.var "op")])) (.ret (.int 0))) }

def c_Python_optimizer_c_executor_clear_L1933_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Python_optimizer_c_executor_clear_L1933_fn [a_op] h = (CVal.int 0)

theorem c_Python_optimizer_c_executor_clear_L1933_thm : c_Python_optimizer_c_executor_clear_L1933_spec := by unfold c_Python_optimizer_c_executor_clear_L1933_spec c_Python_optimizer_c_executor_clear_L1933_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1940-1947` (`_Py_Executor_DependsOn`). -/
def c_Python_optimizer_c__Py_Executor_DependsOn_L1940_fn : CFunc :=
  { name := "_Py_Executor_DependsOn"
    pyFile := "Python/optimizer.c"
    lineStart := 1940
    lineEnd := 1947
    params := ["executor", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "executor") "vm_data") "valid")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "idx" (.field (.field (.var "executor") "vm_data") "bloom_array_idx")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "idx") (.int 0)) (.binop .lt (.var "idx") (.field (.var "interp") "executor_count")))])) (.exprStmt (.call "_Py_BloomFilter_Add" [(.unop .addr (.index (.field (.var "interp") "executor_blooms") (.var "idx"))), (.var "obj")])))))) }

def c_Python_optimizer_c__Py_Executor_DependsOn_L1940_spec : Prop :=
  ∀ (h : CHeap) (o_executor : Nat) (a_obj : CVal),
    (callCFuncHeap c_Python_optimizer_c__Py_Executor_DependsOn_L1940_fn [(CVal.ptr o_executor), a_obj] h).fields = ((defaultCEnv "_Py_BloomFilter_Add" [(evalUnOp .addr (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "executor_blooms") (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 ((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_executor "vm_data") "bloom_array_idx"))), a_obj] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_optimizer_c__Py_Executor_DependsOn_L1940_fn [(CVal.ptr o_executor), a_obj] h).exc = ((defaultCEnv "_Py_BloomFilter_Add" [(evalUnOp .addr (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "executor_blooms") (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 ((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_executor "vm_data") "bloom_array_idx"))), a_obj] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc

theorem c_Python_optimizer_c__Py_Executor_DependsOn_L1940_thm : c_Python_optimizer_c__Py_Executor_DependsOn_L1940_spec := by unfold c_Python_optimizer_c__Py_Executor_DependsOn_L1940_spec c_Python_optimizer_c__Py_Executor_DependsOn_L1940_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:2130-2141` (`get_background_color`). -/
def c_Python_optimizer_c_get_background_color_L2130_fn : CFunc :=
  { name := "get_background_color"
    pyFile := "Python/optimizer.c"
    lineStart := 2130
    lineEnd := 2141
    params := ["inst", "max_hotness"]
    body := (.seq (.assignLocal "hotness" (.field (.var "inst") "execution_count")) (.seq (.assignLocal "index" (.binop .div (.binop .mul (.var "hotness") (.int 10)) (.var "max_hotness"))) (.seq (.ifElse (.binop .gt (.var "index") (.int 9)) (.assignLocal "index" (.int 9)) .nop) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.assignLocal "index" (.int 0)) .nop) (.ret (.index (.var "COLORS") (.var "index"))))))) }

def c_Python_optimizer_c_get_background_color_L2130_spec : Prop :=
  ∀ (h : CHeap) (o_inst : Nat) (a_max_hotness : CVal),
    (((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 9))).truthy = true → ((evalBinOp .lt (CVal.int 9) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c_get_background_color_L2130_fn [(CVal.ptr o_inst), a_max_hotness] h = (indexVal h CVal.null (CVal.int 0)))) ∧
    (((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 9))).truthy = true → ((evalBinOp .lt (CVal.int 9) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c_get_background_color_L2130_fn [(CVal.ptr o_inst), a_max_hotness] h = (indexVal h CVal.null (CVal.int 9)))) ∧
    (((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 9))).truthy = false → ((evalBinOp .lt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c_get_background_color_L2130_fn [(CVal.ptr o_inst), a_max_hotness] h = (indexVal h CVal.null (CVal.int 0)))) ∧
    (((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 9))).truthy = false → ((evalBinOp .lt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c_get_background_color_L2130_fn [(CVal.ptr o_inst), a_max_hotness] h = (indexVal h CVal.null (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness))))

theorem c_Python_optimizer_c_get_background_color_L2130_thm : c_Python_optimizer_c_get_background_color_L2130_spec := by unfold c_Python_optimizer_c_get_background_color_L2130_spec c_Python_optimizer_c_get_background_color_L2130_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:2144-2155` (`get_foreground_color`). -/
def c_Python_optimizer_c_get_foreground_color_L2144_fn : CFunc :=
  { name := "get_foreground_color"
    pyFile := "Python/optimizer.c"
    lineStart := 2144
    lineEnd := 2155
    params := ["inst", "max_hotness"]
    body := (.seq (.ifElse (.binop .eq (.index (.var "_PyUop_Uncached") (.field (.var "inst") "opcode")) (.int 399)) (.ret (.str "#ff0000")) .nop) (.seq (.assignLocal "hotness" (.field (.var "inst") "execution_count")) (.seq (.assignLocal "index" (.binop .div (.binop .mul (.var "hotness") (.int 10)) (.var "max_hotness"))) (.seq (.ifElse (.binop .gt (.var "index") (.int 3)) (.ret (.str "#000000")) .nop) (.ret (.str "#ffffff")))))) }

def c_Python_optimizer_c_get_foreground_color_L2144_spec : Prop :=
  ∀ (h : CHeap) (o_inst : Nat) (a_max_hotness : CVal),
    (((evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 399))).truthy = true → (callCFuncRet c_Python_optimizer_c_get_foreground_color_L2144_fn [(CVal.ptr o_inst), a_max_hotness] h = (CVal.str "#ff0000"))) ∧
    (((evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 399))).truthy = false → ((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 3))).truthy = true → (callCFuncRet c_Python_optimizer_c_get_foreground_color_L2144_fn [(CVal.ptr o_inst), a_max_hotness] h = (CVal.str "#000000"))) ∧
    (((evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 399))).truthy = false → ((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (h.fields o_inst "execution_count") (CVal.int 10)) a_max_hotness) (CVal.int 3))).truthy = false → (callCFuncRet c_Python_optimizer_c_get_foreground_color_L2144_fn [(CVal.ptr o_inst), a_max_hotness] h = (CVal.str "#ffffff")))

theorem c_Python_optimizer_c_get_foreground_color_L2144_thm : c_Python_optimizer_c_get_foreground_color_L2144_spec := by unfold c_Python_optimizer_c_get_foreground_color_L2144_spec c_Python_optimizer_c_get_foreground_color_L2144_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:2181-2185` (`is_stop`). -/
def c_Python_optimizer_c_is_stop_L2181_fn : CFunc :=
  { name := "is_stop"
    pyFile := "Python/optimizer.c"
    lineStart := 2181
    lineEnd := 2185
    params := ["inst"]
    body := (.seq (.assignLocal "base_opcode" (.index (.var "_PyUop_Uncached") (.field (.var "inst") "opcode"))) (.ret (.binop .or (.binop .or (.binop .eq (.var "base_opcode") (.int 300)) (.binop .eq (.var "base_opcode") (.int 399))) (.binop .eq (.var "base_opcode") (.int 524))))) }

def c_Python_optimizer_c_is_stop_L2181_spec : Prop :=
  ∀ (h : CHeap) (o_inst : Nat),
    callCFuncRet c_Python_optimizer_c_is_stop_L2181_fn [(CVal.ptr o_inst)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 300)) (evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 399))) (evalBinOp .eq (indexVal h CVal.null (h.fields o_inst "opcode")) (CVal.int 524)))

theorem c_Python_optimizer_c_is_stop_L2181_thm : c_Python_optimizer_c_is_stop_L2181_spec := by unfold c_Python_optimizer_c_is_stop_L2181_spec c_Python_optimizer_c_is_stop_L2181_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:148-151` (`allocation_base`). -/
def c_Python_optimizer_symbols_c_allocation_base_L148_fn : CFunc :=
  { name := "allocation_base"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 148
    lineEnd := 151
    params := ["ctx"]
    body := (.ret (.field (.field (.var "ctx") "t_arena") "arena")) }

def c_Python_optimizer_symbols_c_allocation_base_L148_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    callCFuncRet c_Python_optimizer_symbols_c_allocation_base_L148_fn [(CVal.ptr o_ctx)] h = (fieldVal h (h.fields o_ctx "t_arena") "arena")

theorem c_Python_optimizer_symbols_c_allocation_base_L148_thm : c_Python_optimizer_symbols_c_allocation_base_L148_spec := by unfold c_Python_optimizer_symbols_c_allocation_base_L148_spec c_Python_optimizer_symbols_c_allocation_base_L148_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:154-159` (`out_of_space`). -/
def c_Python_optimizer_symbols_c_out_of_space_L154_fn : CFunc :=
  { name := "out_of_space"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 154
    lineEnd := 159
    params := ["ctx"]
    body := (.seq (.assignField (.var "ctx") "done" (.int 1)) (.seq (.assignField (.var "ctx") "out_of_space" (.int 1)) (.ret (.unop .addr (.var "NO_SPACE_SYMBOL"))))) }

def c_Python_optimizer_symbols_c_out_of_space_L154_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (callCFuncHeap c_Python_optimizer_symbols_c_out_of_space_L154_fn [(CVal.ptr o_ctx)] h).fields o_ctx "done" = (CVal.int 1) ∧
    (callCFuncHeap c_Python_optimizer_symbols_c_out_of_space_L154_fn [(CVal.ptr o_ctx)] h).fields o_ctx "out_of_space" = (CVal.int 1) ∧
    (∀ f' : String, f' ≠ "done" → f' ≠ "out_of_space" → (callCFuncHeap c_Python_optimizer_symbols_c_out_of_space_L154_fn [(CVal.ptr o_ctx)] h).fields o_ctx f' = h.fields o_ctx f') ∧
    callCFuncRet c_Python_optimizer_symbols_c_out_of_space_L154_fn [(CVal.ptr o_ctx)] h = (evalUnOp .addr CVal.null)

theorem c_Python_optimizer_symbols_c_out_of_space_L154_thm : c_Python_optimizer_symbols_c_out_of_space_L154_spec := by unfold c_Python_optimizer_symbols_c_out_of_space_L154_spec c_Python_optimizer_symbols_c_out_of_space_L154_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:162-165` (`out_of_space_ref`). -/
def c_Python_optimizer_symbols_c_out_of_space_ref_L162_fn : CFunc :=
  { name := "out_of_space_ref"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 162
    lineEnd := 165
    params := ["ctx"]
    body := (.ret (.call "PyJitRef_Wrap" [(.call "out_of_space" [(.var "ctx")])])) }

def c_Python_optimizer_symbols_c_out_of_space_ref_L162_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    callCFuncRet c_Python_optimizer_symbols_c_out_of_space_ref_L162_fn [a_ctx] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "out_of_space" [a_ctx] h).1] (defaultCEnv "out_of_space" [a_ctx] h).2).1

theorem c_Python_optimizer_symbols_c_out_of_space_ref_L162_thm : c_Python_optimizer_symbols_c_out_of_space_ref_L162_spec := by unfold c_Python_optimizer_symbols_c_out_of_space_ref_L162_spec c_Python_optimizer_symbols_c_out_of_space_ref_L162_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:181-185` (`make_const`). -/
def c_Python_optimizer_symbols_c_make_const_L181_fn : CFunc :=
  { name := "make_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 181
    lineEnd := 185
    params := ["sym", "val"]
    body := (.seq (.assignField (.var "sym") "tag" (.int 8)) (.assignField (.field (.var "sym") "value") "value" (.call "__cwp_Py_NewRef" [(.var "val")]))) }

def c_Python_optimizer_symbols_c_make_const_L181_spec : Prop :=
  ∀ (h : CHeap) (o_sym : Nat) (o_val : Nat),
    (callCFuncHeap c_Python_optimizer_symbols_c_make_const_L181_fn [(CVal.ptr o_sym), (CVal.ptr o_val)] h).fields = ((setFieldVal ((h.setField o_sym "tag" (CVal.int 8)).incRef o_val) ((h.setField o_sym "tag" (CVal.int 8)).fields o_sym "value") "value" (CVal.ptr o_val))).fields ∧
    (callCFuncHeap c_Python_optimizer_symbols_c_make_const_L181_fn [(CVal.ptr o_sym), (CVal.ptr o_val)] h).exc = ((setFieldVal ((h.setField o_sym "tag" (CVal.int 8)).incRef o_val) ((h.setField o_sym "tag" (CVal.int 8)).fields o_sym "value") "value" (CVal.ptr o_val))).exc

theorem c_Python_optimizer_symbols_c_make_const_L181_thm : c_Python_optimizer_symbols_c_make_const_L181_spec := by unfold c_Python_optimizer_symbols_c_make_const_L181_spec c_Python_optimizer_symbols_c_make_const_L181_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:196-200` (`_Py_uop_sym_is_bottom`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_fn : CFunc :=
  { name := "_Py_uop_sym_is_bottom"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 196
    lineEnd := 200
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.ret (.binop .eq (.field (.var "sym") "tag") (.int 4)))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_fn [a_ref] h = (evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 4))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:203-206` (`_Py_uop_sym_is_not_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_fn : CFunc :=
  { name := "_Py_uop_sym_is_not_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 203
    lineEnd := 206
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.ret (.binop .or (.binop .eq (.field (.var "sym") "tag") (.int 3)) (.binop .gt (.field (.var "sym") "tag") (.int 4))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_fn [a_ref] h = (evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 3)) (evalBinOp .gt (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 4)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:228-231` (`_Py_uop_sym_is_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_fn : CFunc :=
  { name := "_Py_uop_sym_is_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 228
    lineEnd := 231
    params := ["ref"]
    body := (.ret (.binop .eq (.field (.call "PyJitRef_Unwrap" [(.var "ref")]) "tag") (.int 2))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_fn [a_ref] h = (evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 2))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:255-262` (`_Py_uop_sym_get_const_as_stackref`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_fn : CFunc :=
  { name := "_Py_uop_sym_get_const_as_stackref"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 255
    lineEnd := 262
    params := ["ctx", "sym"]
    body := (.seq (.callAssign "const_val" "_Py_uop_sym_get_const" [(.var "ctx"), (.var "sym")]) (.seq (.ifElse (.binop .eq (.var "const_val") (.int 0)) (.ret (.var "PyStackRef_NULL")) .nop) (.ret (.call "PyStackRef_FromPyObjectBorrow" [(.var "const_val")])))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_sym : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_fn [a_ctx, a_sym] h = CVal.null)) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_fn [a_ctx, a_sym] h = (defaultCEnv "PyStackRef_FromPyObjectBorrow" [(defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h).1] (defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h).2).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:288-299` (`_Py_uop_sym_is_not_container`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_fn : CFunc :=
  { name := "_Py_uop_sym_is_not_container"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 288
    lineEnd := 299
    params := ["sym"]
    body := (.seq (.callAssign "typ" "_Py_uop_sym_get_type" [(.var "sym")]) (.seq (.ifElse (.binop .eq (.var "typ") (.int 0)) (.ret (.int 0)) .nop) (.ret (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "typ") (.unop .addr (.var "PyLong_Type"))) (.binop .eq (.var "typ") (.unop .addr (.var "PyFloat_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "PyUnicode_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "_PyNone_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "PyBool_Type"))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_spec : Prop :=
  ∀ (h : CHeap) (a_sym : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_fn [a_sym] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_fn [a_sym] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (evalUnOp .addr CVal.null)) (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (evalUnOp .addr CVal.null))) (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (evalUnOp .addr CVal.null))) (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (evalUnOp .addr CVal.null))) (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (evalUnOp .addr CVal.null)))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1291-1301` (`_PyJit_EnterExecutorShouldStopTracing`). -/
def c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_fn : CFunc :=
  { name := "_PyJit_EnterExecutorShouldStopTracing"
    pyFile := "Python/optimizer.c"
    lineStart := 1291
    lineEnd := 1301
    params := ["og_opcode"]
    body := (.ret (.binop .eq (.var "og_opcode") (.int 201))) }

def c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_spec : Prop :=
  ∀ (h : CHeap) (a_og_opcode : CVal),
    callCFuncRet c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_fn [a_og_opcode] h = (evalBinOp .eq a_og_opcode (CVal.int 201))

theorem c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_thm : c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_spec := by unfold c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_spec c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1304-1310` (`_PyJit_TracerFree`). -/
def c_Python_optimizer_c__PyJit_TracerFree_L1304_fn : CFunc :=
  { name := "_PyJit_TracerFree"
    pyFile := "Python/optimizer.c"
    lineStart := 1304
    lineEnd := 1310
    params := ["_tstate"]
    body := (.ifElse (.binop .ne (.field (.var "_tstate") "jit_tracer_state") (.int 0)) (.seq (.exprStmt (.call "_PyObject_VirtualFree" [(.field (.var "_tstate") "jit_tracer_state"), (.opaque "sizeof__PyJitTracerState" [])])) (.assignField (.var "_tstate") "jit_tracer_state" (.int 0))) .nop) }

def c_Python_optimizer_c__PyJit_TracerFree_L1304_spec : Prop :=
  ∀ (h : CHeap) (o__tstate : Nat),
    (((evalBinOp .ne (h.fields o__tstate "jit_tracer_state") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_optimizer_c__PyJit_TracerFree_L1304_fn [(CVal.ptr o__tstate)] h).fields = (((defaultCEnv "_PyObject_VirtualFree" [(h.fields o__tstate "jit_tracer_state"), (CVal.opaque "sizeof__PyJitTracerState" [])] h).2.setField o__tstate "jit_tracer_state" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_optimizer_c__PyJit_TracerFree_L1304_fn [(CVal.ptr o__tstate)] h).exc = (((defaultCEnv "_PyObject_VirtualFree" [(h.fields o__tstate "jit_tracer_state"), (CVal.opaque "sizeof__PyJitTracerState" [])] h).2.setField o__tstate "jit_tracer_state" (CVal.int 0))).exc)) ∧
    (((evalBinOp .ne (h.fields o__tstate "jit_tracer_state") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_optimizer_c__PyJit_TracerFree_L1304_fn [(CVal.ptr o__tstate)] h) = h))

theorem c_Python_optimizer_c__PyJit_TracerFree_L1304_thm : c_Python_optimizer_c__PyJit_TracerFree_L1304_spec := by unfold c_Python_optimizer_c__PyJit_TracerFree_L1304_spec c_Python_optimizer_c__PyJit_TracerFree_L1304_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1355-1368` (`make_exit`). -/
def c_Python_optimizer_c_make_exit_L1355_fn : CFunc :=
  { name := "make_exit"
    pyFile := "Python/optimizer.c"
    lineStart := 1355
    lineEnd := 1368
    params := ["inst", "opcode", "target", "is_control_flow"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "opcode") (.int 655)) (.binop .le (.var "opcode") (.int 1663)))])) (.seq (.assignField (.var "inst") "opcode" (.var "opcode")) (.seq (.assignField (.var "inst") "oparg" (.int 0)) (.seq (.assignField (.var "inst") "operand0" (.int 0)) (.seq (.assignField (.var "inst") "format" (.int 0)) (.seq (.assignField (.field (.var "inst") "") "target" (.var "target")) (.seq (.assignField (.var "inst") "operand1" (.var "is_control_flow")) (.seq (.assignField (.var "inst") "fitness" (.int 0)) (.assignField (.var "inst") "execution_count" (.int 0)))))))))) }

def c_Python_optimizer_c_make_exit_L1355_spec : Prop :=
  ∀ (h : CHeap) (o_inst : Nat) (a_opcode : CVal) (a_target : CVal) (a_is_control_flow : CVal),
    (callCFuncHeap c_Python_optimizer_c_make_exit_L1355_fn [(CVal.ptr o_inst), a_opcode, a_target, a_is_control_flow] h).fields = (((((setFieldVal ((((h.setField o_inst "opcode" a_opcode).setField o_inst "oparg" (CVal.int 0)).setField o_inst "operand0" (CVal.int 0)).setField o_inst "format" (CVal.int 0)) (((((h.setField o_inst "opcode" a_opcode).setField o_inst "oparg" (CVal.int 0)).setField o_inst "operand0" (CVal.int 0)).setField o_inst "format" (CVal.int 0)).fields o_inst "") "target" a_target).setField o_inst "operand1" a_is_control_flow).setField o_inst "fitness" (CVal.int 0)).setField o_inst "execution_count" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_optimizer_c_make_exit_L1355_fn [(CVal.ptr o_inst), a_opcode, a_target, a_is_control_flow] h).exc = (((((setFieldVal ((((h.setField o_inst "opcode" a_opcode).setField o_inst "oparg" (CVal.int 0)).setField o_inst "operand0" (CVal.int 0)).setField o_inst "format" (CVal.int 0)) (((((h.setField o_inst "opcode" a_opcode).setField o_inst "oparg" (CVal.int 0)).setField o_inst "operand0" (CVal.int 0)).setField o_inst "format" (CVal.int 0)).fields o_inst "") "target" a_target).setField o_inst "operand1" a_is_control_flow).setField o_inst "fitness" (CVal.int 0)).setField o_inst "execution_count" (CVal.int 0))).exc

theorem c_Python_optimizer_c_make_exit_L1355_thm : c_Python_optimizer_c_make_exit_L1355_spec := by unfold c_Python_optimizer_c_make_exit_L1355_spec c_Python_optimizer_c_make_exit_L1355_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1455-1467` (`allocate_executor`). -/
def c_Python_optimizer_c_allocate_executor_L1455_fn : CFunc :=
  { name := "allocate_executor"
    pyFile := "Python/optimizer.c"
    lineStart := 1455
    lineEnd := 1467
    params := ["exit_count", "length"]
    body := (.seq (.assignLocal "size" (.binop .add (.binop .mul (.var "exit_count") (.opaque "sizeof__PyExitData" [])) (.binop .mul (.var "length") (.opaque "sizeof__PyUOpInstruction" [])))) (.seq (.callAssign "res" "_PyObject_GC_NewVar" [(.unop .addr (.var "_PyUOpExecutor_Type")), (.var "size")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "res") "trace" (.binop .add (.field (.var "res") "exits") (.var "exit_count"))) (.seq (.assignField (.var "res") "code_size" (.var "length")) (.seq (.assignField (.var "res") "exit_count" (.var "exit_count")) (.seq (.assignField (.var "res") "jit_registration" (.int 0)) (.ret (.var "res"))))))))) }

def c_Python_optimizer_c_allocate_executor_L1455_spec : Prop :=
  ∀ (h : CHeap) (a_exit_count : CVal) (a_length : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), (evalBinOp .add (evalBinOp .mul a_exit_count (CVal.opaque "sizeof__PyExitData" [])) (evalBinOp .mul a_length (CVal.opaque "sizeof__PyUOpInstruction" [])))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c_allocate_executor_L1455_fn [a_exit_count, a_length] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), (evalBinOp .add (evalBinOp .mul a_exit_count (CVal.opaque "sizeof__PyExitData" [])) (evalBinOp .mul a_length (CVal.opaque "sizeof__PyUOpInstruction" [])))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c_allocate_executor_L1455_fn [a_exit_count, a_length] h = (defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), (evalBinOp .add (evalBinOp .mul a_exit_count (CVal.opaque "sizeof__PyExitData" [])) (evalBinOp .mul a_length (CVal.opaque "sizeof__PyUOpInstruction" [])))] h).1))

theorem c_Python_optimizer_c_allocate_executor_L1455_thm : c_Python_optimizer_c_allocate_executor_L1455_spec := by unfold c_Python_optimizer_c_allocate_executor_L1455_spec c_Python_optimizer_c_allocate_executor_L1455_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1819-1828` (`_Py_ExecutorInit`). -/
def c_Python_optimizer_c__Py_ExecutorInit_L1819_fn : CFunc :=
  { name := "_Py_ExecutorInit"
    pyFile := "Python/optimizer.c"
    lineStart := 1819
    lineEnd := 1828
    params := ["executor", "dependency_set"]
    body := (.seq (.assignField (.field (.var "executor") "vm_data") "valid" (.int 1)) (.seq (.assignField (.field (.var "executor") "vm_data") "pending_deletion" (.int 0)) (.seq (.assignField (.field (.var "executor") "vm_data") "code" (.int 0)) (.seq (.ifElse (.binop .lt (.call "link_executor" [(.var "executor"), (.var "dependency_set")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_optimizer_c__Py_ExecutorInit_L1819_spec : Prop :=
  ∀ (h : CHeap) (o_executor : Nat) (a_dependency_set : CVal),
    (((evalBinOp .lt (defaultCEnv "link_executor" [(CVal.ptr o_executor), a_dependency_set] (setFieldVal (setFieldVal (setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)) ((setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)).fields o_executor "vm_data") "pending_deletion" (CVal.int 0)) ((setFieldVal (setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)) ((setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)).fields o_executor "vm_data") "pending_deletion" (CVal.int 0)).fields o_executor "vm_data") "code" (CVal.int 0))).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c__Py_ExecutorInit_L1819_fn [(CVal.ptr o_executor), a_dependency_set] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "link_executor" [(CVal.ptr o_executor), a_dependency_set] (setFieldVal (setFieldVal (setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)) ((setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)).fields o_executor "vm_data") "pending_deletion" (CVal.int 0)) ((setFieldVal (setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)) ((setFieldVal h (h.fields o_executor "vm_data") "valid" (CVal.int 1)).fields o_executor "vm_data") "pending_deletion" (CVal.int 0)).fields o_executor "vm_data") "code" (CVal.int 0))).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c__Py_ExecutorInit_L1819_fn [(CVal.ptr o_executor), a_dependency_set] h = (CVal.int 0)))

theorem c_Python_optimizer_c__Py_ExecutorInit_L1819_thm : c_Python_optimizer_c__Py_ExecutorInit_L1819_spec := by unfold c_Python_optimizer_c__Py_ExecutorInit_L1819_spec c_Python_optimizer_c__Py_ExecutorInit_L1819_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1859-1866` (`_PyExecutor_GetColdExecutor`). -/
def c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_fn : CFunc :=
  { name := "_PyExecutor_GetColdExecutor"
    pyFile := "Python/optimizer.c"
    lineStart := 1859
    lineEnd := 1866
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "interp") "cold_executor") (.int 0)) (.ret (.call "make_cold_executor" [(.int 836)])) .nop) (.ret (.field (.var "interp") "cold_executor")))) }

def c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_executor") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_fn [] h = (defaultCEnv "make_cold_executor" [(CVal.int 836)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_executor") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_fn [] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_executor")))

theorem c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_thm : c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_spec := by unfold c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_spec c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:1869-1876` (`_PyExecutor_GetColdDynamicExecutor`). -/
def c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_fn : CFunc :=
  { name := "_PyExecutor_GetColdDynamicExecutor"
    pyFile := "Python/optimizer.c"
    lineStart := 1869
    lineEnd := 1876
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "interp") "cold_dynamic_executor") (.int 0)) (.assignField (.var "interp") "cold_dynamic_executor" (.call "make_cold_executor" [(.int 835)])) .nop) (.ret (.field (.var "interp") "cold_dynamic_executor")))) }

def c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_dynamic_executor") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_fn [] h = (fieldVal (setFieldVal (defaultCEnv "make_cold_executor" [(CVal.int 835)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_dynamic_executor" (defaultCEnv "make_cold_executor" [(CVal.int 835)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1) (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_dynamic_executor"))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_dynamic_executor") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_fn [] h = (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "cold_dynamic_executor")))

theorem c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_thm : c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_spec := by unfold c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_spec c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:580-589` (`_Py_uop_sym_set_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn : CFunc :=
  { name := "_Py_uop_sym_set_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 580
    lineEnd := 589
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 1)) (.assignField (.var "sym") "tag" (.int 2)) (.ifElse (.binop .gt (.field (.var "sym") "tag") (.int 2)) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).fields = ((setFieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag" (CVal.int 2))).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).exc = ((setFieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag" (CVal.int 2))).exc)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = false → ((evalBinOp .gt (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 2))).truthy = true → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).fields = ((defaultCEnv "sym_set_bottom" [a_ctx, (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).exc = ((defaultCEnv "sym_set_bottom" [a_ctx, (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).exc)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = false → ((evalBinOp .gt (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 2))).truthy = false → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn [a_ctx, a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:592-601` (`_Py_uop_sym_set_non_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn : CFunc :=
  { name := "_Py_uop_sym_set_non_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 592
    lineEnd := 601
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 1)) (.assignField (.var "sym") "tag" (.int 3)) (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 2)) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).fields = ((setFieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag" (CVal.int 3))).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).exc = ((setFieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag" (CVal.int 3))).exc)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 2))).truthy = true → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).fields = ((defaultCEnv "sym_set_bottom" [a_ctx, (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).exc = ((defaultCEnv "sym_set_bottom" [a_ctx, (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).exc)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 2))).truthy = false → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn [a_ctx, a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:604-611` (`_Py_uop_sym_new_unknown`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_fn : CFunc :=
  { name := "_Py_uop_sym_new_unknown"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 604
    lineEnd := 611
    params := ["ctx"]
    body := (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.ret (.call "PyJitRef_Wrap" [(.var "res")])))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_fn [a_ctx] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_fn [a_ctx] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (defaultCEnv "sym_new" [a_ctx] h).2).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:614-622` (`_Py_uop_sym_new_not_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_fn : CFunc :=
  { name := "_Py_uop_sym_new_not_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 614
    lineEnd := 622
    params := ["ctx"]
    body := (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.assignField (.var "res") "tag" (.int 3)) (.ret (.call "PyJitRef_Wrap" [(.var "res")]))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_fn [a_ctx] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_fn [a_ctx] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (setFieldVal (defaultCEnv "sym_new" [a_ctx] h).2 (defaultCEnv "sym_new" [a_ctx] h).1 "tag" (CVal.int 3))).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:625-634` (`_Py_uop_sym_new_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_fn : CFunc :=
  { name := "_Py_uop_sym_new_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 625
    lineEnd := 634
    params := ["ctx", "typ"]
    body := (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.callAssign "ref" "PyJitRef_Wrap" [(.var "res")]) (.seq (.exprStmt (.call "_Py_uop_sym_set_type" [(.var "ctx"), (.var "ref"), (.var "typ")])) (.ret (.var "ref")))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_typ : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_fn [a_ctx, a_typ] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_fn [a_ctx, a_typ] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (defaultCEnv "sym_new" [a_ctx] h).2).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:638-648` (`_Py_uop_sym_new_const`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_fn : CFunc :=
  { name := "_Py_uop_sym_new_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 638
    lineEnd := 648
    params := ["ctx", "const_val"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "const_val") (.int 0))])) (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.callAssign "ref" "PyJitRef_Wrap" [(.var "res")]) (.seq (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "ref"), (.var "const_val")])) (.ret (.var "ref"))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_const_val : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_fn [a_ctx, a_const_val] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_fn [a_ctx, a_const_val] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (defaultCEnv "sym_new" [a_ctx] h).2).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:651-658` (`_Py_uop_sym_new_const_steal`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_fn : CFunc :=
  { name := "_Py_uop_sym_new_const_steal"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 651
    lineEnd := 658
    params := ["ctx", "const_val"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "const_val") (.int 0))])) (.seq (.callAssign "res" "_Py_uop_sym_new_const" [(.var "ctx"), (.var "const_val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "const_val")])) (.ret (.var "res"))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (o_const_val : Nat),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_fn [a_ctx, (CVal.ptr o_const_val)] h = (defaultCEnv "_Py_uop_sym_new_const" [a_ctx, (CVal.ptr o_const_val)] h).1

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-optimizer-c-is-valid-L233"
    pyFile := "Python/optimizer.c"
    pyFns := ["is_valid"]
    statement := "is_valid satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:233-236"
    status := .proven
    prop := ``c_Python_optimizer_c_is_valid_L233_spec
    thm := some ``c_Python_optimizer_c_is_valid_L233_thm },
  { id := "c-wp-Python-optimizer-c-get-opcode-L239"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_opcode"]
    statement := "get_opcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:239-242"
    status := .proven
    prop := ``c_Python_optimizer_c_get_opcode_L239_spec
    thm := some ``c_Python_optimizer_c_get_opcode_L239_thm },
  { id := "c-wp-Python-optimizer-c-get-oparg-L245"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_oparg"]
    statement := "get_oparg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:245-248"
    status := .proven
    prop := ``c_Python_optimizer_c_get_oparg_L245_spec
    thm := some ``c_Python_optimizer_c_get_oparg_L245_thm },
  { id := "c-wp-Python-optimizer-c-uop-dealloc-L333"
    pyFile := "Python/optimizer.c"
    pyFns := ["uop_dealloc"]
    statement := "uop_dealloc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:333-338"
    status := .proven
    prop := ``c_Python_optimizer_c_uop_dealloc_L333_spec
    thm := some ``c_Python_optimizer_c_uop_dealloc_L333_thm },
  { id := "c-wp-Python-optimizer-c-PyUOpName-L341"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyUOpName"]
    statement := "_PyUOpName satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:341-347"
    status := .proven
    prop := ``c_Python_optimizer_c__PyUOpName_L341_spec
    thm := some ``c_Python_optimizer_c__PyUOpName_L341_thm },
  { id := "c-wp-Python-optimizer-c-uop-len-L387"
    pyFile := "Python/optimizer.c"
    pyFns := ["uop_len"]
    statement := "uop_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:387-391"
    status := .proven
    prop := ``c_Python_optimizer_c_uop_len_L387_spec
    thm := some ``c_Python_optimizer_c_uop_len_L387_thm },
  { id := "c-wp-Python-optimizer-c-executor-invalidate-L1919"
    pyFile := "Python/optimizer.c"
    pyFns := ["executor_invalidate"]
    statement := "executor_invalidate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1919-1930"
    status := .proven
    prop := ``c_Python_optimizer_c_executor_invalidate_L1919_spec
    thm := some ``c_Python_optimizer_c_executor_invalidate_L1919_thm },
  { id := "c-wp-Python-optimizer-c-executor-clear-L1933"
    pyFile := "Python/optimizer.c"
    pyFns := ["executor_clear"]
    statement := "executor_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:1933-1937"
    status := .proven
    prop := ``c_Python_optimizer_c_executor_clear_L1933_spec
    thm := some ``c_Python_optimizer_c_executor_clear_L1933_thm },
  { id := "c-wp-Python-optimizer-c-Py-Executor-DependsOn-L1940"
    pyFile := "Python/optimizer.c"
    pyFns := ["_Py_Executor_DependsOn"]
    statement := "_Py_Executor_DependsOn satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:1940-1947"
    status := .proven
    prop := ``c_Python_optimizer_c__Py_Executor_DependsOn_L1940_spec
    thm := some ``c_Python_optimizer_c__Py_Executor_DependsOn_L1940_thm },
  { id := "c-wp-Python-optimizer-c-get-background-color-L2130"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_background_color"]
    statement := "get_background_color satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer.c:2130-2141"
    status := .proven
    prop := ``c_Python_optimizer_c_get_background_color_L2130_spec
    thm := some ``c_Python_optimizer_c_get_background_color_L2130_thm },
  { id := "c-wp-Python-optimizer-c-get-foreground-color-L2144"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_foreground_color"]
    statement := "get_foreground_color satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer.c:2144-2155"
    status := .proven
    prop := ``c_Python_optimizer_c_get_foreground_color_L2144_spec
    thm := some ``c_Python_optimizer_c_get_foreground_color_L2144_thm },
  { id := "c-wp-Python-optimizer-c-is-stop-L2181"
    pyFile := "Python/optimizer.c"
    pyFns := ["is_stop"]
    statement := "is_stop satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:2181-2185"
    status := .proven
    prop := ``c_Python_optimizer_c_is_stop_L2181_spec
    thm := some ``c_Python_optimizer_c_is_stop_L2181_thm },
  { id := "c-wp-Python-optimizer-symbols-c-allocation-base-L148"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["allocation_base"]
    statement := "allocation_base satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:148-151"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_allocation_base_L148_spec
    thm := some ``c_Python_optimizer_symbols_c_allocation_base_L148_thm },
  { id := "c-wp-Python-optimizer-symbols-c-out-of-space-L154"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["out_of_space"]
    statement := "out_of_space satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Python/optimizer_symbols.c:154-159"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_out_of_space_L154_spec
    thm := some ``c_Python_optimizer_symbols_c_out_of_space_L154_thm },
  { id := "c-wp-Python-optimizer-symbols-c-out-of-space-ref-L162"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["out_of_space_ref"]
    statement := "out_of_space_ref satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:162-165"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_out_of_space_ref_L162_spec
    thm := some ``c_Python_optimizer_symbols_c_out_of_space_ref_L162_thm },
  { id := "c-wp-Python-optimizer-symbols-c-make-const-L181"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["make_const"]
    statement := "make_const satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer_symbols.c:181-185"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_make_const_L181_spec
    thm := some ``c_Python_optimizer_symbols_c_make_const_L181_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-bottom-L196"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_bottom"]
    statement := "_Py_uop_sym_is_bottom satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:196-200"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_bottom_L196_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-not-null-L203"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_not_null"]
    statement := "_Py_uop_sym_is_not_null satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:203-206"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_not_null_L203_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-null-L228"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_null"]
    statement := "_Py_uop_sym_is_null satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:228-231"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_null_L228_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-const-as-stackref-L255"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_const_as_stackref"]
    statement := "_Py_uop_sym_get_const_as_stackref satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:255-262"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_const_as_stackref_L255_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-not-container-L288"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_not_container"]
    statement := "_Py_uop_sym_is_not_container satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:288-299"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_not_container_L288_thm },
  { id := "c-wp-Python-optimizer-c-PyJit-EnterExecutorShouldStopTracing-L1291"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyJit_EnterExecutorShouldStopTracing"]
    statement := "_PyJit_EnterExecutorShouldStopTracing satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:1291-1301"
    status := .proven
    prop := ``c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_spec
    thm := some ``c_Python_optimizer_c__PyJit_EnterExecutorShouldStopTracing_L1291_thm },
  { id := "c-wp-Python-optimizer-c-PyJit-TracerFree-L1304"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyJit_TracerFree"]
    statement := "_PyJit_TracerFree satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1304-1310"
    status := .proven
    prop := ``c_Python_optimizer_c__PyJit_TracerFree_L1304_spec
    thm := some ``c_Python_optimizer_c__PyJit_TracerFree_L1304_thm },
  { id := "c-wp-Python-optimizer-c-make-exit-L1355"
    pyFile := "Python/optimizer.c"
    pyFns := ["make_exit"]
    statement := "make_exit satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:1355-1368"
    status := .proven
    prop := ``c_Python_optimizer_c_make_exit_L1355_spec
    thm := some ``c_Python_optimizer_c_make_exit_L1355_thm },
  { id := "c-wp-Python-optimizer-c-allocate-executor-L1455"
    pyFile := "Python/optimizer.c"
    pyFns := ["allocate_executor"]
    statement := "allocate_executor satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1455-1467"
    status := .proven
    prop := ``c_Python_optimizer_c_allocate_executor_L1455_spec
    thm := some ``c_Python_optimizer_c_allocate_executor_L1455_thm },
  { id := "c-wp-Python-optimizer-c-Py-ExecutorInit-L1819"
    pyFile := "Python/optimizer.c"
    pyFns := ["_Py_ExecutorInit"]
    statement := "_Py_ExecutorInit satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1819-1828"
    status := .proven
    prop := ``c_Python_optimizer_c__Py_ExecutorInit_L1819_spec
    thm := some ``c_Python_optimizer_c__Py_ExecutorInit_L1819_thm },
  { id := "c-wp-Python-optimizer-c-PyExecutor-GetColdExecutor-L1859"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyExecutor_GetColdExecutor"]
    statement := "_PyExecutor_GetColdExecutor satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1859-1866"
    status := .proven
    prop := ``c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_spec
    thm := some ``c_Python_optimizer_c__PyExecutor_GetColdExecutor_L1859_thm },
  { id := "c-wp-Python-optimizer-c-PyExecutor-GetColdDynamicExecutor-L1869"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyExecutor_GetColdDynamicExecutor"]
    statement := "_PyExecutor_GetColdDynamicExecutor satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:1869-1876"
    status := .proven
    prop := ``c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_spec
    thm := some ``c_Python_optimizer_c__PyExecutor_GetColdDynamicExecutor_L1869_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-null-L580"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_null"]
    statement := "_Py_uop_sym_set_null satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:580-589"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_null_L580_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-non-null-L592"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_non_null"]
    statement := "_Py_uop_sym_set_non_null satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:592-601"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_non_null_L592_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-unknown-L604"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_unknown"]
    statement := "_Py_uop_sym_new_unknown satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:604-611"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_unknown_L604_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-not-null-L614"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_not_null"]
    statement := "_Py_uop_sym_new_not_null satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:614-622"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_not_null_L614_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-type-L625"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_type"]
    statement := "_Py_uop_sym_new_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:625-634"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_type_L625_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-const-L638"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_const"]
    statement := "_Py_uop_sym_new_const satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:638-648"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_const_L638_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-const-steal-L651"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_const_steal"]
    statement := "_Py_uop_sym_new_const_steal satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:651-658"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_const_steal_L651_thm }
]

end PyLean.CWP.CWave19c
