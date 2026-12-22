import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_sqlite/cursor.c:640-652` (`need_adapt`). -/
def c_Modules__sqlite_cursor_c_need_adapt_L640_fn : CFunc :=
  { name := "need_adapt"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 640
    lineEnd := 652
    params := ["state", "obj"]
    body := (.seq (.ifElse (.field (.var "state") "BaseTypeAdapted") (.ret (.int 1)) .nop) (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyLong_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyFloat_Type"))])) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyUnicode_Type"))])) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyByteArray_Type"))])) (.ret (.int 0)) (.ret (.int 1)))) }

def c_Modules__sqlite_cursor_c_need_adapt_L640_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_obj : CVal),
    (((h.fields o_state "BaseTypeAdapted")).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_need_adapt_L640_fn [(CVal.ptr o_state), a_obj] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_state "BaseTypeAdapted")).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1) s_4.1)).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_need_adapt_L640_fn [(CVal.ptr o_state), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_state "BaseTypeAdapted")).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1) s_4.1)).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_need_adapt_L640_fn [(CVal.ptr o_state), a_obj] h = (CVal.int 1))))

theorem c_Modules__sqlite_cursor_c_need_adapt_L640_thm : c_Modules__sqlite_cursor_c_need_adapt_L640_spec := by unfold c_Modules__sqlite_cursor_c_need_adapt_L640_spec c_Modules__sqlite_cursor_c_need_adapt_L640_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/module.c:497-517` (`get_cached_tstate_for_interpreter`). -/
def c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn : CFunc :=
  { name := "get_cached_tstate_for_interpreter"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 497
    lineEnd := 517
    params := ["self", "interpreter_addr"]
    body := (.seq (.ifElse (.binop .eq (.var "interpreter_addr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "cached_tstate_interpreter_addr") (.var "interpreter_addr")) (.ret (.field (.var "self") "cached_tstate_addr")) .nop) (.seq (.assignLocal "entry" (.unop .addr (.index (.field (.var "self") "cached_tstates") (.call "interpreter_thread_cache_index" [(.var "interpreter_addr")])))) (.seq (.ifElse (.binop .eq (.field (.var "entry") "interpreter_addr") (.var "interpreter_addr")) (.seq (.assignField (.var "self") "cached_tstate_interpreter_addr" (.var "interpreter_addr")) (.seq (.assignField (.var "self") "cached_tstate_addr" (.field (.var "entry") "thread_state_addr")) (.ret (.field (.var "entry") "thread_state_addr")))) .nop) (.ret (.int 0)))))) }

def c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_interpreter_addr : CVal),
    (((evalBinOp .eq a_interpreter_addr (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_interpreter_addr (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "cached_tstate_interpreter_addr") a_interpreter_addr)).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h = (h.fields o_self "cached_tstate_addr"))) ∧
    (let s_1 := defaultCEnv "interpreter_thread_cache_index" [a_interpreter_addr] h; (((evalBinOp .eq a_interpreter_addr (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "cached_tstate_interpreter_addr") a_interpreter_addr)).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (h.fields o_self "cached_tstates") s_1.1)) "interpreter_addr") a_interpreter_addr)).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h).fields o_self "cached_tstate_interpreter_addr" = a_interpreter_addr ∧ (callCFuncHeap c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h).fields o_self "cached_tstate_addr" = (fieldVal (s_1.2.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr) (evalUnOp .addr (indexVal s_1.2 (h.fields o_self "cached_tstates") s_1.1)) "thread_state_addr") ∧ (∀ f' : String, f' ≠ "cached_tstate_addr" → f' ≠ "cached_tstate_interpreter_addr" → (callCFuncHeap c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h = (fieldVal ((s_1.2.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" (fieldVal (s_1.2.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr) (evalUnOp .addr (indexVal s_1.2 (h.fields o_self "cached_tstates") s_1.1)) "thread_state_addr")) (evalUnOp .addr (indexVal s_1.2 (h.fields o_self "cached_tstates") s_1.1)) "thread_state_addr")))) ∧
    (let s_1 := defaultCEnv "interpreter_thread_cache_index" [a_interpreter_addr] h; (((evalBinOp .eq a_interpreter_addr (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_self "cached_tstate_interpreter_addr") a_interpreter_addr)).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (h.fields o_self "cached_tstates") s_1.1)) "interpreter_addr") a_interpreter_addr)).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn [(CVal.ptr o_self), a_interpreter_addr] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_thm : c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_spec := by unfold c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_spec c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/module.c:520-536` (`set_cached_tstate_for_interpreter`). -/
def c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_fn : CFunc :=
  { name := "set_cached_tstate_for_interpreter"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 520
    lineEnd := 536
    params := ["self", "interpreter_addr", "thread_state_addr"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "interpreter_addr") (.int 0)) (.binop .eq (.var "thread_state_addr") (.int 0))) (.ret .void) .nop) (.seq (.assignField (.var "self") "cached_tstate_interpreter_addr" (.var "interpreter_addr")) (.seq (.assignField (.var "self") "cached_tstate_addr" (.var "thread_state_addr")) (.seq (.assignLocal "entry" (.unop .addr (.index (.field (.var "self") "cached_tstates") (.call "interpreter_thread_cache_index" [(.var "interpreter_addr")])))) (.seq (.assignField (.var "entry") "interpreter_addr" (.var "interpreter_addr")) (.assignField (.var "entry") "thread_state_addr" (.var "thread_state_addr"))))))) }

def c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_interpreter_addr : CVal) (a_thread_state_addr : CVal),
    (((evalBinOp .or (evalBinOp .eq a_interpreter_addr (CVal.int 0)) (evalBinOp .eq a_thread_state_addr (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_fn [(CVal.ptr o_self), a_interpreter_addr, a_thread_state_addr] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "interpreter_thread_cache_index" [a_interpreter_addr] ((h.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" a_thread_state_addr); (((evalBinOp .or (evalBinOp .eq a_interpreter_addr (CVal.int 0)) (evalBinOp .eq a_thread_state_addr (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_fn [(CVal.ptr o_self), a_interpreter_addr, a_thread_state_addr] h).fields = ((setFieldVal (setFieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (((h.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" a_thread_state_addr).fields o_self "cached_tstates") s_1.1)) "interpreter_addr" a_interpreter_addr) (evalUnOp .addr (indexVal s_1.2 (((h.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" a_thread_state_addr).fields o_self "cached_tstates") s_1.1)) "thread_state_addr" a_thread_state_addr)).fields ∧ (callCFuncHeap c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_fn [(CVal.ptr o_self), a_interpreter_addr, a_thread_state_addr] h).exc = ((setFieldVal (setFieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (((h.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" a_thread_state_addr).fields o_self "cached_tstates") s_1.1)) "interpreter_addr" a_interpreter_addr) (evalUnOp .addr (indexVal s_1.2 (((h.setField o_self "cached_tstate_interpreter_addr" a_interpreter_addr).setField o_self "cached_tstate_addr" a_thread_state_addr).fields o_self "cached_tstates") s_1.1)) "thread_state_addr" a_thread_state_addr)).exc)))

theorem c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_thm : c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_spec := by unfold c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_spec c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/module.c:1781-1804` (`_remote_debugging_BinaryWriter_write_sample_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter_write_sample_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1781
    lineEnd := 1804
    params := ["self", "stack_frames", "timestamp_us"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "writer")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Writer is closed")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "writer") "state") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Writer is broken")])) (.ret (.int 0))) .nop) (.seq (.assignField (.field (.var "self") "writer") "state" (.int 0)) (.seq (.ifElse (.binop .lt (.call "binary_writer_write_sample" [(.field (.var "self") "writer"), (.var "stack_frames"), (.var "timestamp_us")]) (.int 0)) (.seq (.ifElse (.binop .ne (.field (.field (.var "self") "writer") "state") (.int 1)) (.assignField (.field (.var "self") "writer") "state" (.int 2)) .nop) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_stack_frames : CVal) (a_timestamp_us : CVal),
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h = (CVal.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "binary_writer_write_sample" [((setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)).fields o_self "writer"), a_stack_frames, a_timestamp_us] (setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)); (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_self "writer") "state") (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "binary_writer_write_sample" [((setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)).fields o_self "writer"), a_stack_frames, a_timestamp_us] (setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)); (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_self "writer") "state") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "binary_writer_write_sample" [((setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)).fields o_self "writer"), a_stack_frames, a_timestamp_us] (setFieldVal h (h.fields o_self "writer") "state" (CVal.int 0)); (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn [(CVal.ptr o_self), a_stack_frames, a_timestamp_us] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/module.c:1860-1874` (`binary_writer_finalize_and_cache`). -/
def c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn : CFunc :=
  { name := "binary_writer_finalize_and_cache"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1860
    lineEnd := 1874
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "writer") "state") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Writer is broken")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "binary_writer_finalize" [(.field (.var "self") "writer")]) (.int 0)) (.seq (.assignField (.field (.var "self") "writer") "state" (.int 2)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "cached_total_samples" (.field (.field (.var "self") "writer") "total_samples")) (.seq (.exprStmt (.call "binary_writer_destroy" [(.field (.var "self") "writer")])) (.seq (.assignField (.var "self") "writer" (.int 0)) (.ret (.int 0))))))) }

def c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "binary_writer_finalize" [(h.fields o_self "writer")] h; (((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "binary_writer_finalize" [(h.fields o_self "writer")] h; (((evalBinOp .eq (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_thm : c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_spec := by unfold c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_spec c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:262-285` (`writer_write_bytes`). -/
def c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_fn (fuel : Nat) : CFunc :=
  { name := "writer_write_bytes"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 262
    lineEnd := 285
    params := ["writer", "data", "size"]
    body := (.seq (.assignLocal "src" (.var "data")) (.seq (.assignLocal "original_size" (.var "size")) (.seq (.whileLoop fuel (.binop .gt (.var "size") (.int 0)) (.seq (.assignLocal "space" (.binop .sub (.field (.var "writer") "buffer_size") (.field (.var "writer") "buffer_pos"))) (.seq (.assignLocal "to_copy" (.ite (.binop .lt (.var "size") (.var "space")) (.var "size") (.var "space"))) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.field (.var "writer") "write_buffer") (.field (.var "writer") "buffer_pos")), (.var "src"), (.var "to_copy")])) (.seq (.assignField (.var "writer") "buffer_pos" (.binop .add (.field (.var "writer") "buffer_pos") (.var "to_copy"))) (.seq (.assignLocal "src" (.binop .add (.var "src") (.var "to_copy"))) (.seq (.assignLocal "size" (.binop .sub (.var "size") (.var "to_copy"))) (.ifElse (.binop .eq (.field (.var "writer") "buffer_pos") (.field (.var "writer") "buffer_size")) (.ifElse (.binop .lt (.call "writer_flush_buffer" [(.var "writer")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop)))))))) (.seq (.assignField (.field (.var "writer") "stats") "bytes_written" (.binop .add (.field (.field (.var "writer") "stats") "bytes_written") (.var "original_size"))) (.ret (.int 0)))))) }

def c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_writer : Nat) (a_data : CVal) (a_size : CVal),
    (((evalBinOp .gt a_size (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_fn (fuel + 2)) [(CVal.ptr o_writer), a_data, a_size] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_thm : c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_spec c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_fn; c_wp_loop

/-- Mirror of `Modules/main.c:134-163` (`pymain_get_importer`). -/
def c_Modules_main_c_pymain_get_importer_L134_fn : CFunc :=
  { name := "pymain_get_importer"
    pyFile := "Modules/main.c"
    lineStart := 134
    lineEnd := 163
    params := ["filename", "importer_p", "exitcode"]
    body := (.seq (.assignLocal "sys_path0" (.int 0)) (.seq (.callAssign "sys_path0" "PyUnicode_FromWideChar" [(.var "filename"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "sys_path0") (.int 0)) .nop .nop) (.seq (.callAssign "importer" "PyImport_GetImporter" [(.var "sys_path0")]) (.seq (.ifElse (.binop .eq (.var "importer") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "importer") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sys_path0")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "importer")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "importer")])) (.seq (.exprStmt (.var "sys_path0")) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "sys_path0")])) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "Failed checking if argv[0] is an import path entry\\n")])) (.ret (.call "pymain_err_print" [(.var "exitcode")]))))))))))))) }

def c_Modules_main_c_pymain_get_importer_L134_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_importer_p : CVal) (a_exitcode : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [a_filename, (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyImport_GetImporter" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_get_importer_L134_fn [a_filename, a_importer_p, a_exitcode] h = (CVal.int 0))))

theorem c_Modules_main_c_pymain_get_importer_L134_thm : c_Modules_main_c_pymain_get_importer_L134_spec := by unfold c_Modules_main_c_pymain_get_importer_L134_spec c_Modules_main_c_pymain_get_importer_L134_fn; c_wp_loop

/-- Mirror of `Modules/main.c:167-189` (`pymain_sys_path_add_path0`). -/
def c_Modules_main_c_pymain_sys_path_add_path0_L167_fn : CFunc :=
  { name := "pymain_sys_path_add_path0"
    pyFile := "Modules/main.c"
    lineStart := 167
    lineEnd := 189
    params := ["interp", "path0"]
    body := (.seq (.assignLocal "sysdict" (.field (.var "interp") "sysdict")) (.seq (.ifElse (.binop .ne (.var "sysdict") (.int 0)) (.seq (.callAssign "sys_path" "PyDict_GetItemWithError" [(.var "sysdict"), (.unop .addr (.opaque "_Py_ID:path" []))]) (.ifElse (.binop .and (.binop .eq (.var "sys_path") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "sys_path" (.int 0))) (.seq (.ifElse (.binop .eq (.var "sys_path") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "unable to get sys.path")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "PyList_Insert" [(.var "sys_path"), (.int 0), (.var "path0")]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Modules_main_c_pymain_sys_path_add_path0_L167_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_path0 : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [(h.fields o_interp "sysdict"), (evalUnOp .addr (CVal.opaque "_Py_ID:path" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .ne (h.fields o_interp "sysdict") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [(h.fields o_interp "sysdict"), (evalUnOp .addr (CVal.opaque "_Py_ID:path" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .ne (h.fields o_interp "sysdict") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h).exc.isSome = true ∧ callCFuncRet c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [(h.fields o_interp "sysdict"), (evalUnOp .addr (CVal.opaque "_Py_ID:path" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyList_Insert" [s_1.1, (CVal.int 0), a_path0] s_2.2; (((evalBinOp .ne (h.fields o_interp "sysdict") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemWithError" [(h.fields o_interp "sysdict"), (evalUnOp .addr (CVal.opaque "_Py_ID:path" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyList_Insert" [s_1.1, (CVal.int 0), a_path0] s_2.2; (((evalBinOp .ne (h.fields o_interp "sysdict") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h = (CVal.int 0)))) ∧
    (((evalBinOp .ne (h.fields o_interp "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h).exc.isSome = true ∧ callCFuncRet c_Modules_main_c_pymain_sys_path_add_path0_L167_fn [(CVal.ptr o_interp), a_path0] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_main_c_pymain_sys_path_add_path0_L167_thm : c_Modules_main_c_pymain_sys_path_add_path0_L167_spec := by unfold c_Modules_main_c_pymain_sys_path_add_path0_L167_spec c_Modules_main_c_pymain_sys_path_add_path0_L167_fn; c_wp_loop

/-- Mirror of `Modules/main.c:193-207` (`pymain_header`). -/
def c_Modules_main_c_pymain_header_L193_fn : CFunc :=
  { name := "pymain_header"
    pyFile := "Modules/main.c"
    lineStart := 193
    lineEnd := 207
    params := ["config"]
    body := (.seq (.ifElse (.field (.var "config") "quiet") (.ret .void) .nop) (.seq (.ifElse (.binop .and (.unop .not (.field (.var "config") "verbose")) (.binop .or (.call "config_run_code" [(.var "config")]) (.unop .not (.call "stdin_is_interactive" [(.var "config")])))) (.ret .void) .nop) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "Python %s on %s\\n"), (.call "Py_GetVersion" []), (.call "Py_GetPlatform" [])])) (.ifElse (.field (.var "config") "site_import") (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "%s\\n"), (.str "Type \\\"help\\\", \\\"copyright\\\", \\\"credits\\\" or \\\"license\\\" for more information.")])) .nop)))) }

def c_Modules_main_c_pymain_header_L193_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    (((h.fields o_config "quiet")).truthy = true → (callCFuncRet c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] h; let s_2 := defaultCEnv "stdin_is_interactive" [(CVal.ptr o_config)] s_1.2; (((h.fields o_config "quiet")).truthy = false → ((evalBinOp .and (evalUnOp .not (h.fields o_config "verbose")) (evalBinOp .or s_1.1 (evalUnOp .not s_2.1)))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] h; let s_2 := defaultCEnv "stdin_is_interactive" [(CVal.ptr o_config)] s_1.2; let s_3 := defaultCEnv "Py_GetVersion" [] s_2.2; let s_4 := defaultCEnv "Py_GetPlatform" [] s_3.2; let s_5 := defaultCEnv "fprintf" [CVal.null, (CVal.str "Python %s on %s\\n"), s_3.1, s_4.1] s_4.2; let s_6 := defaultCEnv "fprintf" [CVal.null, (CVal.str "%s\\n"), (CVal.str "Type \\\"help\\\", \\\"copyright\\\", \\\"credits\\\" or \\\"license\\\" for more information.")] s_5.2; (((h.fields o_config "quiet")).truthy = false → ((evalBinOp .and (evalUnOp .not (h.fields o_config "verbose")) (evalBinOp .or s_1.1 (evalUnOp .not s_2.1)))).truthy = false → ((s_5.2.fields o_config "site_import")).truthy = true → ((callCFuncHeap c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "config_run_code" [(CVal.ptr o_config)] h; let s_2 := defaultCEnv "stdin_is_interactive" [(CVal.ptr o_config)] s_1.2; let s_3 := defaultCEnv "Py_GetVersion" [] s_2.2; let s_4 := defaultCEnv "Py_GetPlatform" [] s_3.2; let s_5 := defaultCEnv "fprintf" [CVal.null, (CVal.str "Python %s on %s\\n"), s_3.1, s_4.1] s_4.2; (((h.fields o_config "quiet")).truthy = false → ((evalBinOp .and (evalUnOp .not (h.fields o_config "verbose")) (evalBinOp .or s_1.1 (evalUnOp .not s_2.1)))).truthy = false → ((s_5.2.fields o_config "site_import")).truthy = false → ((callCFuncHeap c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Modules_main_c_pymain_header_L193_fn [(CVal.ptr o_config)] h).exc = (s_5.2).exc)))

theorem c_Modules_main_c_pymain_header_L193_thm : c_Modules_main_c_pymain_header_L193_spec := by unfold c_Modules_main_c_pymain_header_L193_spec c_Modules_main_c_pymain_header_L193_fn; c_wp_loop

/-- Mirror of `Modules/main.c:447-464` (`pymain_run_file`). -/
def c_Modules_main_c_pymain_run_file_L447_fn : CFunc :=
  { name := "pymain_run_file"
    pyFile := "Modules/main.c"
    lineStart := 447
    lineEnd := 464
    params := ["config"]
    body := (.seq (.callAssign "filename" "PyUnicode_FromWideChar" [(.field (.var "config") "run_filename"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.call "pymain_exit_err_print" [])) .nop) (.seq (.callAssign "program_name" "PyUnicode_FromWideChar" [(.field (.var "config") "program_name"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "program_name") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename")])) (.ret (.call "pymain_exit_err_print" []))) .nop) (.seq (.callAssign "exitcode" "pymain_run_file_obj" [(.var "program_name"), (.var "filename"), (.field (.var "config") "skip_source_first_line")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filename")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "program_name")])) (.ret (.var "exitcode"))))))))) }

def c_Modules_main_c_pymain_run_file_L447_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_config "run_filename"), (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "pymain_exit_err_print" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_file_L447_fn [(CVal.ptr o_config)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_config "run_filename"), (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyUnicode_FromWideChar" [(s_1.2.fields o_config "program_name"), (evalUnOp .neg (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "pymain_exit_err_print" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_run_file_L447_fn [(CVal.ptr o_config)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_config "run_filename"), (evalUnOp .neg (CVal.int 1))] h; let s_2 := defaultCEnv "PyUnicode_FromWideChar" [(s_1.2.fields o_config "program_name"), (evalUnOp .neg (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "pymain_run_file_obj" [s_2.1, s_1.1, (s_2.2.fields o_config "skip_source_first_line")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_run_file_L447_fn [(CVal.ptr o_config)] h = s_3.1)))

theorem c_Modules_main_c_pymain_run_file_L447_thm : c_Modules_main_c_pymain_run_file_L447_spec := by unfold c_Modules_main_c_pymain_run_file_L447_spec c_Modules_main_c_pymain_run_file_L447_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:42-57` (`_PyWeakref_GetWeakrefCount`). -/
def c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn (fuel : Nat) : CFunc :=
  { name := "_PyWeakref_GetWeakrefCount"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 42
    lineEnd := 57
    params := ["obj"]
    body := (.seq (.ifElse (.unop .not (.call "_PyType_SUPPORTS_WEAKREFS" [(.call "_Py_TYPE_impl" [(.var "obj")])])) (.ret (.int 0)) .nop) (.seq (.assignLocal "count" (.int 0)) (.seq (.assignLocal "head" (.unop .deref (.call "_PyObject_GET_WEAKREFS_LISTPTR" [(.var "obj")]))) (.seq (.whileLoop fuel (.binop .ne (.var "head") (.int 0)) (.seq (.assignLocal "count" (.binop .add (.var "count") (.int 1))) (.assignLocal "head" (.field (.var "head") "wr_next")))) (.ret (.var "count")))))) }

def c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn (fuel + 2)) [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [a_obj] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_3.1) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn (fuel + 2)) [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR" [a_obj] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_3.1) (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 (evalUnOp .deref s_3.1) "wr_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn (fuel + 2)) [a_obj] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))))

theorem c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_thm : c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_spec := by unfold c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_spec c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:172-187` (`weakref_vectorcall`). -/
def c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn : CFunc :=
  { name := "weakref_vectorcall"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 172
    lineEnd := 187
    params := ["self", "args", "nargsf", "kwnames"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "weakref"), (.var "kwnames")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 0) (.var "nargs")) (.binop .le (.var "nargs") (.int 0))) (.call "_PyArg_CheckPositional" [(.str "weakref"), (.var "nargs"), (.int 0), (.int 0)]))) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.var "obj"))))))) }

def c_Objects_weakrefobject_c_weakref_vectorcall_L172_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "weakref"), a_kwnames] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn [a_self, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "weakref"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "weakref"), s_2.1, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 0))) s_3.1))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn [a_self, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "weakref"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "weakref"), s_2.1, (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyWeakref_GET_REF" [a_self] s_3.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 0))) s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn [a_self, a_args, a_nargsf, a_kwnames] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "weakref"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "weakref"), s_2.1, (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyWeakref_GET_REF" [a_self] s_3.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 0))) s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn [a_self, a_args, a_nargsf, a_kwnames] h = s_4.1)))

theorem c_Objects_weakrefobject_c_weakref_vectorcall_L172_thm : c_Objects_weakrefobject_c_weakref_vectorcall_L172_spec := by unfold c_Objects_weakrefobject_c_weakref_vectorcall_L172_spec c_Objects_weakrefobject_c_weakref_vectorcall_L172_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:216-242` (`weakref_repr`). -/
def c_Objects_weakrefobject_c_weakref_repr_L216_fn : CFunc :=
  { name := "weakref_repr"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 216
    lineEnd := 242
    params := ["self"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "<weakref at %p; dead>"), (.var "self")])) .nop) (.seq (.callAssign "name" "_PyObject_LookupSpecial" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__name__" []))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "name") (.int 0)) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "name") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]))) (.callAssign "repr" "PyUnicode_FromFormat" [(.str "<weakref at %p; to '%T' at %p>"), (.var "self"), (.var "obj"), (.var "obj")]) (.callAssign "repr" "PyUnicode_FromFormat" [(.str "<weakref at %p; to '%T' at %p (%U)>"), (.var "self"), (.var "obj"), (.var "obj"), (.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "name")])) (.ret (.var "repr"))))))))) }

def c_Objects_weakrefobject_c_weakref_repr_L216_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_self] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<weakref at %p; dead>"), a_self] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_repr_L216_fn [a_self] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_self] h; let s_2 := defaultCEnv "_PyObject_LookupSpecial" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) s_3.1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_repr_L216_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_self] h; let s_2 := defaultCEnv "_PyObject_LookupSpecial" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<weakref at %p; to '%T' at %p>"), a_self, s_1.1, s_1.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) s_3.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref_repr_L216_fn [a_self] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_self] h; let s_2 := defaultCEnv "_PyObject_LookupSpecial" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<weakref at %p; to '%T' at %p (%U)>"), a_self, s_1.1, s_1.1, s_2.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) s_3.1)).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_weakref_repr_L216_fn [a_self] h = s_6.1)))

theorem c_Objects_weakrefobject_c_weakref_repr_L216_thm : c_Objects_weakrefobject_c_weakref_repr_L216_spec := by unfold c_Objects_weakrefobject_c_weakref_repr_L216_spec c_Objects_weakrefobject_c_weakref_repr_L216_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:281-302` (`get_basic_refs`). -/
def c_Objects_weakrefobject_c_get_basic_refs_L281_fn : CFunc :=
  { name := "get_basic_refs"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 281
    lineEnd := 302
    params := ["head", "refp", "proxyp"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.ifElse (.binop .and (.binop .ne (.var "head") (.int 0)) (.binop .eq (.field (.var "head") "wr_callback") (.int 0))) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "head"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.seq (.exprStmt (.var "head")) (.assignLocal "head" (.field (.var "head") "wr_next"))) .nop) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "head") (.int 0)) (.binop .eq (.field (.var "head") "wr_callback") (.int 0))) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "head"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "head"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))]))) (.exprStmt (.var "head")) .nop)) .nop))) }

def c_Objects_weakrefobject_c_get_basic_refs_L281_spec : Prop :=
  ∀ (h : CHeap) (o_head : Nat) (a_refp : CVal) (a_proxyp : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_head "wr_next"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_head "wr_next"), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (h.fields o_head "wr_callback") (CVal.int 0)))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (s_1.2.fields o_head "wr_next") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_head "wr_next") "wr_callback") (CVal.int 0))) (evalBinOp .or s_2.1 s_3.1))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_head "wr_next"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(s_1.2.fields o_head "wr_next"), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (h.fields o_head "wr_callback") (CVal.int 0)))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (s_1.2.fields o_head "wr_next") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_head "wr_next") "wr_callback") (CVal.int 0))) (evalBinOp .or s_2.1 s_3.1))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (h.fields o_head "wr_callback") (CVal.int 0)))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (s_1.2.fields o_head "wr_callback") (CVal.int 0))) (evalBinOp .or s_2.1 s_3.1))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_head), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (h.fields o_head "wr_callback") (CVal.int 0)))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (s_1.2.fields o_head "wr_callback") (CVal.int 0))) (evalBinOp .or s_2.1 s_3.1))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h).exc = (s_3.2).exc))) ∧
    (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_head) (CVal.int 0)) (evalBinOp .eq (h.fields o_head "wr_callback") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_get_basic_refs_L281_fn [(CVal.ptr o_head), a_refp, a_proxyp] h) = h))

theorem c_Objects_weakrefobject_c_get_basic_refs_L281_thm : c_Objects_weakrefobject_c_get_basic_refs_L281_spec := by unfold c_Objects_weakrefobject_c_get_basic_refs_L281_spec c_Objects_weakrefobject_c_get_basic_refs_L281_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:379-401` (`insert_weakref`). -/
def c_Objects_weakrefobject_c_insert_weakref_L379_fn : CFunc :=
  { name := "insert_weakref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 379
    lineEnd := 401
    params := ["newref", "list"]
    body := (.seq (.exprStmt (.call "get_basic_refs" [(.unop .deref (.var "list")), (.unop .addr (.var "ref")), (.unop .addr (.var "proxy"))])) (.seq (.ifElse (.call "is_basic_ref" [(.var "newref")]) (.assignLocal "prev" (.int 0)) (.ifElse (.call "is_basic_proxy" [(.var "newref")]) (.assignLocal "prev" (.var "ref")) (.assignLocal "prev" (.ite (.binop .eq (.var "proxy") (.int 0)) (.var "ref") (.var "proxy"))))) (.ifElse (.binop .eq (.var "prev") (.int 0)) (.exprStmt (.call "insert_head" [(.var "newref"), (.var "list")])) (.exprStmt (.call "insert_after" [(.var "newref"), (.var "prev")]))))) }

def c_Objects_weakrefobject_c_insert_weakref_L379_spec : Prop :=
  ∀ (h : CHeap) (a_newref : CVal) (a_list : CVal),
    (let s_1 := defaultCEnv "get_basic_refs" [(evalUnOp .deref a_list), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_basic_ref" [a_newref] s_1.2; let s_3 := defaultCEnv "insert_head" [a_newref, a_list] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "get_basic_refs" [(evalUnOp .deref a_list), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_basic_ref" [a_newref] s_1.2; let s_3 := defaultCEnv "is_basic_proxy" [a_newref] s_2.2; let s_4 := defaultCEnv "insert_after" [a_newref, CVal.null] s_3.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "get_basic_refs" [(evalUnOp .deref a_list), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_basic_ref" [a_newref] s_1.2; let s_3 := defaultCEnv "is_basic_proxy" [a_newref] s_2.2; let s_4 := defaultCEnv "insert_head" [a_newref, a_list] (if ((evalBinOp .eq CVal.null (CVal.int 0))).truthy then (CVal.null, s_3.2) else (CVal.null, s_3.2)).2; ((s_2.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq (if ((evalBinOp .eq CVal.null (CVal.int 0))).truthy then (CVal.null, s_3.2) else (CVal.null, s_3.2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "get_basic_refs" [(evalUnOp .deref a_list), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_basic_ref" [a_newref] s_1.2; let s_3 := defaultCEnv "is_basic_proxy" [a_newref] s_2.2; let s_4 := defaultCEnv "insert_after" [a_newref, (if ((evalBinOp .eq CVal.null (CVal.int 0))).truthy then (CVal.null, s_3.2) else (CVal.null, s_3.2)).1] (if ((evalBinOp .eq CVal.null (CVal.int 0))).truthy then (CVal.null, s_3.2) else (CVal.null, s_3.2)).2; ((s_2.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq (if ((evalBinOp .eq CVal.null (CVal.int 0))).truthy then (CVal.null, s_3.2) else (CVal.null, s_3.2)).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_weakref_L379_fn [a_newref, a_list] h).exc = (s_4.2).exc)))

theorem c_Objects_weakrefobject_c_insert_weakref_L379_thm : c_Objects_weakrefobject_c_insert_weakref_L379_spec := by unfold c_Objects_weakrefobject_c_insert_weakref_L379_spec c_Objects_weakrefobject_c_insert_weakref_L379_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:793-809` (`proxy_iternext`). -/
def c_Objects_weakrefobject_c_proxy_iternext_L793_fn : CFunc :=
  { name := "proxy_iternext"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 793
    lineEnd := 809
    params := ["proxy"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyIter_Check" [(.var "obj")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Weakref proxy referenced a non-iterator '%.200s' object"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "res" "PyIter_Next" [(.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res"))))))) }

def c_Objects_weakrefobject_c_proxy_iternext_L793_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal),
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h; let s_2 := defaultCEnv "proxy_check_ref" [s_1.1] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_iternext_L793_fn [a_proxy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h; let s_2 := defaultCEnv "proxy_check_ref" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyIter_Check" [s_1.1] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_proxy_iternext_L793_fn [a_proxy] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_proxy_iternext_L793_fn [a_proxy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h; let s_2 := defaultCEnv "proxy_check_ref" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyIter_Check" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyIter_Next" [s_1.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_iternext_L793_fn [a_proxy] h = s_4.1)))

theorem c_Objects_weakrefobject_c_proxy_iternext_L793_thm : c_Objects_weakrefobject_c_proxy_iternext_L793_spec := by unfold c_Objects_weakrefobject_c_proxy_iternext_L793_spec c_Objects_weakrefobject_c_proxy_iternext_L793_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:1134-1143` (`_PyStaticType_ClearWeakRefs`). -/
def c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_fn (fuel : Nat) : CFunc :=
  { name := "_PyStaticType_ClearWeakRefs"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1134
    lineEnd := 1143
    params := ["interp", "type"]
    body := (.seq (.callAssign "state" "_PyStaticType_GetState" [(.var "interp"), (.var "type")]) (.seq (.callAssign "list" "_PyStaticType_GET_WEAKREFS_LISTPTR" [(.var "state")]) (.whileLoop fuel (.unop .deref (.var "list")) (.exprStmt (.call "_PyWeakref_ClearRef" [(.unop .deref (.var "list"))]))))) }

def c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_interp : CVal) (a_type : CVal),
    (let s_1 := defaultCEnv "_PyStaticType_GetState" [a_interp, a_type] h; let s_2 := defaultCEnv "_PyStaticType_GET_WEAKREFS_LISTPTR" [s_1.1] s_1.2; (((evalUnOp .deref s_2.1)).truthy = false → ((callCFuncHeap (c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_fn (fuel + 2)) [a_interp, a_type] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_fn (fuel + 2)) [a_interp, a_type] h).exc = (s_2.2).exc)))

theorem c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_thm : c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_spec := by unfold c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_spec c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_fn; c_wp_loop

/-- Mirror of `Objects/weakrefobject.c:1146-1158` (`_PyWeakref_ClearWeakRefsNoCallbacks`). -/
def c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_fn (fuel : Nat) : CFunc :=
  { name := "_PyWeakref_ClearWeakRefsNoCallbacks"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 1146
    lineEnd := 1158
    params := ["obj"]
    body := (.seq (.callAssign "list" "_PyObject_GET_WEAKREFS_LISTPTR_FROM_OFFSET" [(.var "obj")]) (.whileLoop fuel (.unop .deref (.var "list")) (.exprStmt (.call "_PyWeakref_ClearRef" [(.unop .deref (.var "list"))])))) }

def c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_PyObject_GET_WEAKREFS_LISTPTR_FROM_OFFSET" [a_obj] h; (((evalUnOp .deref s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_fn (fuel + 2)) [a_obj] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_fn (fuel + 2)) [a_obj] h).exc = (s_1.2).exc)))

theorem c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_thm : c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_spec := by unfold c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_spec c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_fn; c_wp_loop

/-- Mirror of `Python/context.c:186-201` (`PyContext_AddWatcher`). -/
def c_Python_context_c_PyContext_AddWatcher_L186_fn (fuel : Nat) : CFunc :=
  { name := "PyContext_AddWatcher"
    pyFile := "Python/context.c"
    lineStart := 186
    lineEnd := 201
    params := ["callback"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "interp") "_initialized")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 8)) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "context_watchers") (.var "i"))) (.seq (.assignIndex (.field (.var "interp") "context_watchers") (.var "i") (.var "callback")) (.seq (.assignField (.var "interp") "active_context_watchers" (.binop .bor (.field (.var "interp") "active_context_watchers") (.binop .shl (.int 1) (.var "i")))) (.ret (.var "i")))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no more context watcher IDs available")])) (.ret (.unop .neg (.int 1))))))) }

def c_Python_context_c_PyContext_AddWatcher_L186_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_callback : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .lt (CVal.int 0) (CVal.int 8))).truthy = true → ((evalUnOp .not (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "context_watchers") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Python_context_c_PyContext_AddWatcher_L186_fn (fuel + 2)) [a_callback] h = (CVal.int 0))))

theorem c_Python_context_c_PyContext_AddWatcher_L186_thm : c_Python_context_c_PyContext_AddWatcher_L186_spec := by unfold c_Python_context_c_PyContext_AddWatcher_L186_spec c_Python_context_c_PyContext_AddWatcher_L186_fn; c_wp_loop

/-- Mirror of `Python/context.c:643-662` (`context_tp_subscript`). -/
def c_Python_context_c_context_tp_subscript_L643_fn : CFunc :=
  { name := "context_tp_subscript"
    pyFile := "Python/context.c"
    lineStart := 643
    lineEnd := 662
    params := ["op", "key"]
    body := (.seq (.ifElse (.call "context_check_key_type" [(.var "key")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "val" (.int 0)) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "vars" "context_get_vars" [(.var "self")]) (.seq (.callAssign "found" "_PyHamt_Find" [(.var "vars"), (.var "key"), (.unop .addr (.var "val"))]) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "val")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.seq (.ifElse (.binop .lt (.var "found") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "found") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) (.ret (.int 0))) .nop) (.ret (.var "val"))))))))))) }

def c_Python_context_c_context_tp_subscript_L643_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "context_check_key_type" [a_key] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_context_c_context_tp_subscript_L643_fn [a_op, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "context_check_key_type" [a_key] h; let s_2 := defaultCEnv "context_get_vars" [a_op] s_1.2; let s_3 := defaultCEnv "_PyHamt_Find" [s_2.1, a_key, (evalUnOp .addr (CVal.int 0))] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_tp_subscript_L643_fn [a_op, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "context_check_key_type" [a_key] h; let s_2 := defaultCEnv "context_get_vars" [a_op] s_1.2; let s_3 := defaultCEnv "_PyHamt_Find" [s_2.1, a_key, (evalUnOp .addr (CVal.int 0))] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_context_c_context_tp_subscript_L643_fn [a_op, a_key] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_context_tp_subscript_L643_fn [a_op, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "context_check_key_type" [a_key] h; let s_2 := defaultCEnv "context_get_vars" [a_op] s_1.2; let s_3 := defaultCEnv "_PyHamt_Find" [s_2.1, a_key, (evalUnOp .addr (CVal.int 0))] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c_context_tp_subscript_L643_fn [a_op, a_key] h = (CVal.int 0))))

theorem c_Python_context_c_context_tp_subscript_L643_thm : c_Python_context_c_context_tp_subscript_L643_spec := by unfold c_Python_context_c_context_tp_subscript_L643_spec c_Python_context_c_context_tp_subscript_L643_fn; c_wp_loop

/-- Mirror of `Python/context.c:787-811` (`context_run`). -/
def c_Python_context_c_context_run_L787_fn : CFunc :=
  { name := "context_run"
    pyFile := "Python/context.c"
    lineStart := 787
    lineEnd := 811
    params := ["self", "args", "nargs", "kwnames"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.var "nargs") (.int 1)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "ts"), (.var "PyExc_TypeError"), (.str "run() missing 1 required positional argument")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "_PyContext_Enter" [(.var "ts"), (.var "self")]) (.ret (.int 0)) .nop) (.seq (.callAssign "call_result" "_PyObject_VectorcallTstate" [(.var "ts"), (.index (.var "args") (.int 0)), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1)), (.var "kwnames")]) (.seq (.ifElse (.call "_PyContext_Exit" [(.var "ts"), (.var "self")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "call_result")])) (.ret (.int 0))) .nop) (.ret (.var "call_result"))))))) }

def c_Python_context_c_context_run_L787_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal) (a_kwnames : CVal),
    (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = true → (callCFuncRet c_Python_context_c_context_run_L787_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyContext_Enter" [s_1.1, a_self] s_1.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_context_c_context_run_L787_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyContext_Enter" [s_1.1, a_self] s_1.2; let s_3 := defaultCEnv "_PyObject_VectorcallTstate" [s_1.1, (s_2.2.arr o_args 0), (evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub a_nargs (CVal.int 1)), a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyContext_Exit" [s_1.1, a_self] s_3.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → (s_2.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Python_context_c_context_run_L787_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyContext_Enter" [s_1.1, a_self] s_1.2; let s_3 := defaultCEnv "_PyObject_VectorcallTstate" [s_1.1, (s_2.2.arr o_args 0), (evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub a_nargs (CVal.int 1)), a_kwnames] s_2.2; let s_4 := defaultCEnv "_PyContext_Exit" [s_1.1, a_self] s_3.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → (s_2.1).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Python_context_c_context_run_L787_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = s_3.1)))

theorem c_Python_context_c_context_run_L787_thm : c_Python_context_c_context_run_L787_spec := by unfold c_Python_context_c_context_run_L787_spec c_Python_context_c_context_run_L787_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:322-337` (`PyTraceBack_Here`). -/
def c_Python_traceback_c_PyTraceBack_Here_L322_fn : CFunc :=
  { name := "PyTraceBack_Here"
    pyFile := "Python/traceback.c"
    lineStart := 322
    lineEnd := 337
    params := ["frame"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))])])) (.seq (.callAssign "tb" "PyException_GetTraceback" [(.var "exc")]) (.seq (.callAssign "newtb" "_PyTraceBack_FromFrame" [(.var "tb"), (.var "frame")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tb")])) (.seq (.ifElse (.binop .eq (.var "newtb") (.int 0)) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "PyException_SetTraceback" [(.var "exc"), (.var "newtb")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "newtb")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.int 0))))))))))) }

def c_Python_traceback_c_PyTraceBack_Here_L322_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; let s_4 := defaultCEnv "PyException_GetTraceback" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyTraceBack_FromFrame" [s_4.1, a_frame] s_4.2; (((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_PyTraceBack_Here_L322_fn [a_frame] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; let s_4 := defaultCEnv "PyException_GetTraceback" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyTraceBack_FromFrame" [s_4.1, a_frame] s_4.2; (((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_traceback_c_PyTraceBack_Here_L322_fn [a_frame] h = (CVal.int 0))))

theorem c_Python_traceback_c_PyTraceBack_Here_L322_thm : c_Python_traceback_c_PyTraceBack_Here_L322_spec := by unfold c_Python_traceback_c_PyTraceBack_Here_L322_spec c_Python_traceback_c_PyTraceBack_Here_L322_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:469-483` (`_Py_WriteIndent`). -/
def c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel : Nat) : CFunc :=
  { name := "_Py_WriteIndent"
    pyFile := "Python/traceback.c"
    lineStart := 469
    lineEnd := 483
    params := ["indent", "f"]
    body := (.seq (.assignLocal "buf" (.str "          ")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "strlen" [(.var "buf")]) (.int 10))])) (.seq (.whileLoop fuel (.binop .gt (.var "indent") (.int 0)) (.seq (.ifElse (.binop .lt (.var "indent") (.int 10)) (.assignIndex (.var "buf") (.var "indent") (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.var "buf"), (.var "f")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "indent" (.binop .sub (.var "indent") (.int 10)))))) (.ret (.int 0))))) }

def c_Python_traceback_c__Py_WriteIndent_L469_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (i_indent : Int) (a_f : CVal),
    (((evalBinOp .gt (CVal.int i_indent) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel + 2)) [(CVal.int i_indent), a_f] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "          ")] h; let s_2 := defaultCEnv "PyFile_WriteString" [(CVal.str "          "), a_f] (setIndexVal s_1.2 (CVal.str "          ") (CVal.int i_indent) (CVal.int 0)); (((evalBinOp .gt (CVal.int i_indent) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int i_indent) (CVal.int 10))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel + 2)) [(CVal.int i_indent), a_f] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "          ")] h; let s_2 := defaultCEnv "PyFile_WriteString" [(CVal.str "          "), a_f] (setIndexVal s_1.2 (CVal.str "          ") (CVal.int i_indent) (CVal.int 0)); (((evalBinOp .gt (CVal.int i_indent) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int i_indent) (CVal.int 10))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (CVal.int i_indent) (CVal.int 10)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel + 2)) [(CVal.int i_indent), a_f] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "          ")] h; let s_2 := defaultCEnv "PyFile_WriteString" [(CVal.str "          "), a_f] s_1.2; (((evalBinOp .gt (CVal.int i_indent) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int i_indent) (CVal.int 10))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel + 2)) [(CVal.int i_indent), a_f] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "          ")] h; let s_2 := defaultCEnv "PyFile_WriteString" [(CVal.str "          "), a_f] s_1.2; (((evalBinOp .gt (CVal.int i_indent) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int i_indent) (CVal.int 10))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (CVal.int i_indent) (CVal.int 10)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_traceback_c__Py_WriteIndent_L469_fn (fuel + 2)) [(CVal.int i_indent), a_f] h = (CVal.int 0))))

theorem c_Python_traceback_c__Py_WriteIndent_L469_thm : c_Python_traceback_c__Py_WriteIndent_L469_spec := by unfold c_Python_traceback_c__Py_WriteIndent_L469_spec c_Python_traceback_c__Py_WriteIndent_L469_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:659-691` (`tb_displayline`). -/
def c_Python_traceback_c_tb_displayline_L659_fn : CFunc :=
  { name := "tb_displayline"
    pyFile := "Python/traceback.c"
    lineStart := 659
    lineEnd := 691
    params := ["tb", "f", "filename", "lineno", "frame", "name"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "filename") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "line" "PyUnicode_FromFormat" [(.str "  File \\\"%U\\\", line %d, in %U\\n"), (.var "filename"), (.var "lineno"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "line") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyFile_WriteObject" [(.var "line"), (.var "f"), (.int 1)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "line")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "err" (.int 0)) (.seq (.assignLocal "truncation" (.int 4)) (.seq (.assignLocal "source_line" (.int 0)) (.seq (.callAssign "rc" "display_source_line" [(.var "f"), (.var "filename"), (.var "lineno"), (.int 4), (.unop .addr (.var "truncation")), (.unop .addr (.var "source_line"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "rc") (.int 0)) (.unop .not (.var "source_line"))) (.callAssign "err" "ignore_source_errors" []) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_line")])) (.ret (.var "err")))))))))))))) }

def c_Python_traceback_c_tb_displayline_L659_spec : Prop :=
  ∀ (h : CHeap) (a_tb : CVal) (a_f : CVal) (a_filename : CVal) (a_lineno : CVal) (a_frame : CVal) (a_name : CVal),
    (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_displayline_L659_fn [a_tb, a_f, a_filename, a_lineno, a_frame, a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "  File \\\"%U\\\", line %d, in %U\\n"), a_filename, a_lineno, a_name] h; (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_displayline_L659_fn [a_tb, a_f, a_filename, a_lineno, a_frame, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "  File \\\"%U\\\", line %d, in %U\\n"), a_filename, a_lineno, a_name] h; let s_2 := defaultCEnv "PyFile_WriteObject" [s_1.1, a_f, (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_displayline_L659_fn [a_tb, a_f, a_filename, a_lineno, a_frame, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "  File \\\"%U\\\", line %d, in %U\\n"), a_filename, a_lineno, a_name] h; let s_2 := defaultCEnv "PyFile_WriteObject" [s_1.1, a_f, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "display_source_line" [a_f, a_filename, a_lineno, (CVal.int 4), (evalUnOp .addr (CVal.int 4)), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "ignore_source_errors" [] s_4.2; (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .ne s_4.1 (CVal.int 0)) (evalUnOp .not (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_displayline_L659_fn [a_tb, a_f, a_filename, a_lineno, a_frame, a_name] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "  File \\\"%U\\\", line %d, in %U\\n"), a_filename, a_lineno, a_name] h; let s_2 := defaultCEnv "PyFile_WriteObject" [s_1.1, a_f, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "display_source_line" [a_f, a_filename, a_lineno, (CVal.int 4), (evalUnOp .addr (CVal.int 4)), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .or (evalBinOp .eq a_filename (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .ne s_4.1 (CVal.int 0)) (evalUnOp .not (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_traceback_c_tb_displayline_L659_fn [a_tb, a_f, a_filename, a_lineno, a_frame, a_name] h = (CVal.int 0))))

theorem c_Python_traceback_c_tb_displayline_L659_thm : c_Python_traceback_c_tb_displayline_L659_spec := by unfold c_Python_traceback_c_tb_displayline_L659_spec c_Python_traceback_c_tb_displayline_L659_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:696-710` (`tb_print_line_repeated`). -/
def c_Python_traceback_c_tb_print_line_repeated_L696_fn : CFunc :=
  { name := "tb_print_line_repeated"
    pyFile := "Python/traceback.c"
    lineStart := 696
    lineEnd := 710
    params := ["f", "cnt"]
    body := (.seq (.assignLocal "cnt" (.binop .sub (.var "cnt") (.var "TB_RECURSIVE_CUTOFF"))) (.seq (.callAssign "line" "PyUnicode_FromFormat" [(.ite (.binop .gt (.var "cnt") (.int 1)) (.str "  [Previous line repeated %ld more times]\\n") (.str "  [Previous line repeated %ld more time]\\n")), (.var "cnt")]) (.seq (.ifElse (.binop .eq (.var "line") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "err" "PyFile_WriteObject" [(.var "line"), (.var "f"), (.int 1)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "line")])) (.ret (.var "err"))))))) }

def c_Python_traceback_c_tb_print_line_repeated_L696_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_cnt : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(if ((evalBinOp .gt (evalBinOp .sub a_cnt CVal.null) (CVal.int 1))).truthy then ((CVal.str "  [Previous line repeated %ld more times]\\n"), h) else ((CVal.str "  [Previous line repeated %ld more time]\\n"), h)).1, (evalBinOp .sub a_cnt CVal.null)] (if ((evalBinOp .gt (evalBinOp .sub a_cnt CVal.null) (CVal.int 1))).truthy then ((CVal.str "  [Previous line repeated %ld more times]\\n"), h) else ((CVal.str "  [Previous line repeated %ld more time]\\n"), h)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_print_line_repeated_L696_fn [a_f, a_cnt] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(if ((evalBinOp .gt (evalBinOp .sub a_cnt CVal.null) (CVal.int 1))).truthy then ((CVal.str "  [Previous line repeated %ld more times]\\n"), h) else ((CVal.str "  [Previous line repeated %ld more time]\\n"), h)).1, (evalBinOp .sub a_cnt CVal.null)] (if ((evalBinOp .gt (evalBinOp .sub a_cnt CVal.null) (CVal.int 1))).truthy then ((CVal.str "  [Previous line repeated %ld more times]\\n"), h) else ((CVal.str "  [Previous line repeated %ld more time]\\n"), h)).2; let s_2 := defaultCEnv "PyFile_WriteObject" [s_1.1, a_f, (CVal.int 1)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_traceback_c_tb_print_line_repeated_L696_fn [a_f, a_cnt] h = s_2.1)))

theorem c_Python_traceback_c_tb_print_line_repeated_L696_thm : c_Python_traceback_c_tb_print_line_repeated_L696_spec := by unfold c_Python_traceback_c_tb_print_line_repeated_L696_spec c_Python_traceback_c_tb_print_line_repeated_L696_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:1192-1236` (`write_thread_name`). -/
def c_Python_traceback_c_write_thread_name_L1192_fn : CFunc :=
  { name := "write_thread_name"
    pyFile := "Python/traceback.c"
    lineStart := 1192
    lineEnd := 1236
    params := ["fd", "tstate"]
    body := (.seq (.assignLocal "thread" (.field (.var "tstate") "thread_id")) (.seq (.callAssign "rc" "pthread_getname_np" [(.var "thread"), (.var "name"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) (.ifElse (.unop .not (.var "rc")) (.seq (.callAssign "len" "strlen" [(.var "name")]) (.ifElse (.var "len") (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str " ["), (.call "strlen" [(.str " [")])])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.var "name"), (.var "len")])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "]"), (.call "strlen" [(.str "]")])])))) .nop)) .nop))) }

def c_Python_traceback_c_write_thread_name_L1192_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (o_tstate : Nat),
    (let s_1 := defaultCEnv "pthread_getname_np" [(h.fields o_tstate "thread_id"), CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; let s_2 := defaultCEnv "strlen" [CVal.null] s_1.2; let s_3 := defaultCEnv "strlen" [(CVal.str " [")] s_2.2; let s_4 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str " ["), s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_write_noraise" [a_fd, CVal.null, s_2.1] s_4.2; let s_6 := defaultCEnv "strlen" [(CVal.str "]")] s_5.2; let s_7 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "]"), s_6.1] s_6.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = true → ((callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "pthread_getname_np" [(h.fields o_tstate "thread_id"), CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; let s_2 := defaultCEnv "strlen" [CVal.null] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = false → ((callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "pthread_getname_np" [(h.fields o_tstate "thread_id"), CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = false → ((callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_name_L1192_fn [a_fd, (CVal.ptr o_tstate)] h).exc = (s_1.2).exc)))

theorem c_Python_traceback_c_write_thread_name_L1192_thm : c_Python_traceback_c_write_thread_name_L1192_spec := by unfold c_Python_traceback_c_write_thread_name_L1192_spec c_Python_traceback_c_write_thread_name_L1192_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:1245-1260` (`write_thread_id`). -/
def c_Python_traceback_c_write_thread_id_L1245_fn : CFunc :=
  { name := "write_thread_id"
    pyFile := "Python/traceback.c"
    lineStart := 1245
    lineEnd := 1260
    params := ["fd", "tstate", "is_current"]
    body := (.seq (.ifElse (.var "is_current") (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "Current thread 0x"), (.call "strlen" [(.str "Current thread 0x")])])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "Thread 0x"), (.call "strlen" [(.str "Thread 0x")])]))) (.seq (.exprStmt (.call "_Py_DumpHexadecimal" [(.var "fd"), (.field (.var "tstate") "thread_id"), (.binop .mul (.opaque "sizeof_unsigned_long" []) (.int 2))])) (.seq (.ifElse (.unop .not (.call "_PyMem_IsULongFreed" [(.field (.var "tstate") "thread_id")])) (.exprStmt (.call "write_thread_name" [(.var "fd"), (.var "tstate")])) .nop) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str " (most recent call first):\\n"), (.call "strlen" [(.str " (most recent call first):\\n")])]))))) }

def c_Python_traceback_c_write_thread_id_L1245_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (o_tstate : Nat) (a_is_current : CVal),
    (let s_1 := defaultCEnv "strlen" [(CVal.str "Current thread 0x")] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "Current thread 0x"), s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_DumpHexadecimal" [a_fd, (s_2.2.fields o_tstate "thread_id"), (evalBinOp .mul (CVal.opaque "sizeof_unsigned_long" []) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyMem_IsULongFreed" [(s_3.2.fields o_tstate "thread_id")] s_3.2; let s_5 := defaultCEnv "write_thread_name" [a_fd, (CVal.ptr o_tstate)] s_4.2; let s_6 := defaultCEnv "strlen" [(CVal.str " (most recent call first):\\n")] s_5.2; let s_7 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str " (most recent call first):\\n"), s_6.1] s_6.2; ((a_is_current).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "Current thread 0x")] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "Current thread 0x"), s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_DumpHexadecimal" [a_fd, (s_2.2.fields o_tstate "thread_id"), (evalBinOp .mul (CVal.opaque "sizeof_unsigned_long" []) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyMem_IsULongFreed" [(s_3.2.fields o_tstate "thread_id")] s_3.2; let s_5 := defaultCEnv "strlen" [(CVal.str " (most recent call first):\\n")] s_4.2; let s_6 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str " (most recent call first):\\n"), s_5.1] s_5.2; ((a_is_current).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "Thread 0x")] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "Thread 0x"), s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_DumpHexadecimal" [a_fd, (s_2.2.fields o_tstate "thread_id"), (evalBinOp .mul (CVal.opaque "sizeof_unsigned_long" []) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyMem_IsULongFreed" [(s_3.2.fields o_tstate "thread_id")] s_3.2; let s_5 := defaultCEnv "write_thread_name" [a_fd, (CVal.ptr o_tstate)] s_4.2; let s_6 := defaultCEnv "strlen" [(CVal.str " (most recent call first):\\n")] s_5.2; let s_7 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str " (most recent call first):\\n"), s_6.1] s_6.2; ((a_is_current).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.str "Thread 0x")] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "Thread 0x"), s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_DumpHexadecimal" [a_fd, (s_2.2.fields o_tstate "thread_id"), (evalBinOp .mul (CVal.opaque "sizeof_unsigned_long" []) (CVal.int 2))] s_2.2; let s_4 := defaultCEnv "_PyMem_IsULongFreed" [(s_3.2.fields o_tstate "thread_id")] s_3.2; let s_5 := defaultCEnv "strlen" [(CVal.str " (most recent call first):\\n")] s_4.2; let s_6 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str " (most recent call first):\\n"), s_5.1] s_5.2; ((a_is_current).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_traceback_c_write_thread_id_L1245_fn [a_fd, (CVal.ptr o_tstate), a_is_current] h).exc = (s_6.2).exc)))

theorem c_Python_traceback_c_write_thread_id_L1245_thm : c_Python_traceback_c_write_thread_id_L1245_spec := by unfold c_Python_traceback_c_write_thread_id_L1245_spec c_Python_traceback_c_write_thread_id_L1245_fn; c_wp_loop

/-- Mirror of `Python/context.c:1369-1386` (`token_new`). -/
def c_Python_context_c_token_new_L1369_fn : CFunc :=
  { name := "token_new"
    pyFile := "Python/context.c"
    lineStart := 1369
    lineEnd := 1386
    params := ["ctx", "var", "val"]
    body := (.seq (.callAssign "tok" "_PyObject_GC_New" [(.unop .addr (.var "PyContextToken_Type"))]) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "tok") "tok_ctx" (.call "__cwp_Py_NewRef" [(.var "ctx")])) (.seq (.assignField (.var "tok") "tok_var" (.call "__cwp_Py_NewRef" [(.var "var")])) (.seq (.assignField (.var "tok") "tok_oldval" (.call "__cwp_Py_XNewRef" [(.var "val")])) (.seq (.assignField (.var "tok") "tok_used" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "tok")])) (.ret (.var "tok"))))))))) }

def c_Python_context_c_token_new_L1369_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (o_var : Nat) (a_val : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_token_new_L1369_fn [(CVal.ptr o_ctx), (CVal.ptr o_var), a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_context_c_token_new_L1369_fn [(CVal.ptr o_ctx), (CVal.ptr o_var), a_val] h = s_1.1)))

theorem c_Python_context_c_token_new_L1369_thm : c_Python_context_c_token_new_L1369_spec := by unfold c_Python_context_c_token_new_L1369_spec c_Python_context_c_token_new_L1369_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:213-220` (`perf_trampoline_clear_code_watcher`). -/
def c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn : CFunc :=
  { name := "perf_trampoline_clear_code_watcher"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 213
    lineEnd := 220
    params := []
    body := (.seq (.ifElse (.binop .ge (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id") (.int 0)) (.seq (.exprStmt (.call "PyCode_ClearWatcher" [(.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id")])) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id" (.unop .neg (.int 1)))) .nop) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index" (.unop .neg (.int 1)))) }

def c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyCode_ClearWatcher" [(fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_watcher_id")] h; (((evalBinOp .ge (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_watcher_id") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn [] h).fields = ((setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) CVal.null "ceval") "perf") "extra_code_index" (evalUnOp .neg (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn [] h).exc = ((setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id" (evalUnOp .neg (CVal.int 1))) CVal.null "ceval") "perf") "extra_code_index" (evalUnOp .neg (CVal.int 1)))).exc))) ∧
    (((evalBinOp .ge (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_watcher_id") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn [] h).fields = ((setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index" (evalUnOp .neg (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn [] h).exc = ((setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index" (evalUnOp .neg (CVal.int 1)))).exc))

theorem c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_thm : c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_spec := by unfold c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_spec c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:398-409` (`free_code_arenas`). -/
def c_Python_perf_trampoline_c_free_code_arenas_L398_fn (fuel : Nat) : CFunc :=
  { name := "free_code_arenas"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 398
    lineEnd := 409
    params := []
    body := (.seq (.assignLocal "cur" (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena")) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena" (.int 0)) (.whileLoop fuel (.var "cur") (.seq (.exprStmt (.call "munmap" [(.field (.var "cur") "start_addr"), (.field (.var "cur") "size")])) (.seq (.assignLocal "prev" (.field (.var "cur") "prev")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "cur")])) (.assignLocal "cur" (.var "prev")))))))) }

def c_Python_perf_trampoline_c_free_code_arenas_L398_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena")).truthy = false → ((callCFuncHeap (c_Python_perf_trampoline_c_free_code_arenas_L398_fn (fuel + 2)) [] h).fields = ((setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena" (CVal.int 0))).fields ∧ (callCFuncHeap (c_Python_perf_trampoline_c_free_code_arenas_L398_fn (fuel + 2)) [] h).exc = ((setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena" (CVal.int 0))).exc)) ∧
    (let s_1 := defaultCEnv "munmap" [(fieldVal (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena" (CVal.int 0)) (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "start_addr"), (fieldVal (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena" (CVal.int 0)) (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "size")] (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena" (CVal.int 0)); (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena")).truthy = true → ((fieldVal s_1.2 (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "prev")).truthy = false → ((callCFuncHeap (c_Python_perf_trampoline_c_free_code_arenas_L398_fn (fuel + 2)) [] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_perf_trampoline_c_free_code_arenas_L398_fn (fuel + 2)) [] h).exc = (s_1.2).exc)))

theorem c_Python_perf_trampoline_c_free_code_arenas_L398_thm : c_Python_perf_trampoline_c_free_code_arenas_L398_spec := by unfold c_Python_perf_trampoline_c_free_code_arenas_L398_spec c_Python_perf_trampoline_c_free_code_arenas_L398_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:412-421` (`code_arena_new_code`). -/
def c_Python_perf_trampoline_c_code_arena_new_code_L412_fn : CFunc :=
  { name := "code_arena_new_code"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 412
    lineEnd := 421
    params := ["code_arena"]
    body := (.seq (.assignLocal "trampoline" (.field (.var "code_arena") "current_addr")) (.seq (.callAssign "total_code_size" "round_up" [(.binop .add (.field (.var "code_arena") "code_size") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_padding")), (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_alignment")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "total_code_size") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_alignment")) (.int 0))])) (.seq (.assignField (.var "code_arena") "size_left" (.binop .sub (.field (.var "code_arena") "size_left") (.var "total_code_size"))) (.seq (.assignField (.var "code_arena") "current_addr" (.binop .add (.field (.var "code_arena") "current_addr") (.var "total_code_size"))) (.ret (.var "trampoline"))))))) }

def c_Python_perf_trampoline_c_code_arena_new_code_L412_spec : Prop :=
  ∀ (h : CHeap) (o_code_arena : Nat),
    (callCFuncRet c_Python_perf_trampoline_c_code_arena_new_code_L412_fn [(CVal.ptr o_code_arena)] h = (h.fields o_code_arena "current_addr"))

theorem c_Python_perf_trampoline_c_code_arena_new_code_L412_thm : c_Python_perf_trampoline_c_code_arena_new_code_L412_spec := by unfold c_Python_perf_trampoline_c_code_arena_new_code_L412_spec c_Python_perf_trampoline_c_code_arena_new_code_L412_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:424-435` (`compile_trampoline`). -/
def c_Python_perf_trampoline_c_compile_trampoline_L424_fn : CFunc :=
  { name := "compile_trampoline"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 424
    lineEnd := 435
    params := []
    body := (.seq (.callAssign "total_code_size" "round_up" [(.binop .add (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "code_size") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_padding")), (.int 16)]) (.seq (.ifElse (.binop .or (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") (.int 0)) (.binop .le (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "size_left") (.var "total_code_size"))) (.ifElse (.binop .lt (.call "new_code_arena" []) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "size_left") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "size"))])) (.ret (.call "code_arena_new_code" [(.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena")]))))) }

def c_Python_perf_trampoline_c_compile_trampoline_L424_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "round_up" [(evalBinOp .add (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "code_size") (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "trampoline_api") "code_padding")), (CVal.int 16)] h; let s_2 := defaultCEnv "new_code_arena" [] s_1.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") (CVal.int 0)) (evalBinOp .le (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") "size_left") s_1.1))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_compile_trampoline_L424_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "round_up" [(evalBinOp .add (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "code_size") (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "trampoline_api") "code_padding")), (CVal.int 16)] h; let s_2 := defaultCEnv "new_code_arena" [] s_1.2; let s_3 := defaultCEnv "code_arena_new_code" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "perf") "code_arena")] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") (CVal.int 0)) (evalBinOp .le (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") "size_left") s_1.1))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c_compile_trampoline_L424_fn [] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "round_up" [(evalBinOp .add (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "code_arena") "code_size") (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "trampoline_api") "code_padding")), (CVal.int 16)] h; let s_2 := defaultCEnv "code_arena_new_code" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena")] s_1.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") (CVal.int 0)) (evalBinOp .le (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_arena") "size_left") s_1.1))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c_compile_trampoline_L424_fn [] h = s_2.1)))

theorem c_Python_perf_trampoline_c_compile_trampoline_L424_thm : c_Python_perf_trampoline_c_compile_trampoline_L424_spec := by unfold c_Python_perf_trampoline_c_compile_trampoline_L424_spec c_Python_perf_trampoline_c_compile_trampoline_L424_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:80-98` (`tb_create_raw`). -/
def c_Python_traceback_c_tb_create_raw_L80_fn : CFunc :=
  { name := "tb_create_raw"
    pyFile := "Python/traceback.c"
    lineStart := 80
    lineEnd := 98
    params := ["next", "frame", "lasti", "lineno"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .and (.binop .ne (.var "next") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "next"), (.unop .addr (.var "PyTraceBack_Type"))]))) (.binop .eq (.var "frame") (.int 0))) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "frame"), (.unop .addr (.var "PyFrame_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/traceback.c"), (.int 86)])) (.ret (.int 0))) .nop) (.seq (.callAssign "tb" "_PyObject_GC_New" [(.unop .addr (.var "PyTraceBack_Type"))]) (.seq (.ifElse (.binop .ne (.var "tb") (.int 0)) (.seq (.assignField (.var "tb") "tb_next" (.call "__cwp_Py_XNewRef" [(.var "next")])) (.seq (.assignField (.var "tb") "tb_frame" (.call "__cwp_Py_XNewRef" [(.var "frame")])) (.seq (.assignField (.var "tb") "tb_lasti" (.var "lasti")) (.seq (.assignField (.var "tb") "tb_lineno" (.var "lineno")) (.exprStmt (.call "PyObject_GC_Track" [(.var "tb")])))))) .nop) (.ret (.var "tb"))))) }

def c_Python_traceback_c_tb_create_raw_L80_spec : Prop :=
  ∀ (h : CHeap) (o_next : Nat) (o_frame : Nat) (a_lasti : CVal) (a_lineno : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_next), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_frame), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne (CVal.ptr o_next) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .eq (CVal.ptr o_frame) (CVal.int 0))) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_create_raw_L80_fn [(CVal.ptr o_next), (CVal.ptr o_frame), a_lasti, a_lineno] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_next), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_frame), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne (CVal.ptr o_next) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .eq (CVal.ptr o_frame) (CVal.int 0))) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_create_raw_L80_fn [(CVal.ptr o_next), (CVal.ptr o_frame), a_lasti, a_lineno] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_next), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_frame), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne (CVal.ptr o_next) (CVal.int 0)) (evalUnOp .not s_1.1)) (evalBinOp .eq (CVal.ptr o_frame) (CVal.int 0))) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_traceback_c_tb_create_raw_L80_fn [(CVal.ptr o_next), (CVal.ptr o_frame), a_lasti, a_lineno] h = s_3.1)))

theorem c_Python_traceback_c_tb_create_raw_L80_thm : c_Python_traceback_c_tb_create_raw_L80_spec := by unfold c_Python_traceback_c_tb_create_raw_L80_spec c_Python_traceback_c_tb_create_raw_L80_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:184-221` (`traceback_tb_next_set_impl`). -/
def c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel : Nat) : CFunc :=
  { name := "traceback_tb_next_set_impl"
    pyFile := "Python/traceback.c"
    lineStart := 184
    lineEnd := 221
    params := ["self", "value"]
    body := (.seq (.ifElse (.unop .not (.var "value")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can't delete tb_next attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "value" (.int 0)) (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyTraceBack_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected traceback object, got '%s'"), (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop)) (.seq (.assignLocal "cursor" (.var "value")) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "cursor")])) (.seq (.whileLoop fuel (.var "cursor") (.seq (.ifElse (.binop .eq (.var "cursor") (.var "self")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "traceback loop detected")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cursor")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "cursor")])) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.field (.var "cursor") "tb_next")])) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "cursor")), (.field (.var "cursor") "tb_next")])) (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" []))))))) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "tb_next")), (.call "__cwp_Py_XNewRef" [(.var "value")])])) (.ret (.int 0)))))))) }

def c_Python_traceback_c_traceback_tb_next_set_impl_L184_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (o_value : Nat),
    (((evalUnOp .not (CVal.ptr o_value))).truthy = true → ((callCFuncHeap (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h).exc.isSome = true ∧ callCFuncRet (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (CVal.ptr o_value))).truthy = false → ((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not (CVal.ptr o_value))).truthy = false → ((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h).exc.isSome = true ∧ callCFuncRet (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not (CVal.ptr o_value))).truthy = false → ((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((CVal.ptr o_value)).truthy = false → ((callCFuncHeap (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h).refcnt o_value = h.refcnt o_value + 1 ∧ callCFuncRet (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not (CVal.ptr o_value))).truthy = false → ((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((CVal.ptr o_value)).truthy = true → ((evalBinOp .eq (CVal.ptr o_value) (CVal.ptr o_self))).truthy = true → ((callCFuncHeap (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h).exc.isSome = true ∧ callCFuncRet (c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_value)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_traceback_c_traceback_tb_next_set_impl_L184_thm : c_Python_traceback_c_traceback_tb_next_set_impl_L184_spec := by unfold c_Python_traceback_c_traceback_tb_next_set_impl_L184_spec c_Python_traceback_c_traceback_tb_next_set_impl_L184_fn; c_wp_loop

/-- Mirror of `Objects/call.c:111-151` (`_PyObject_VectorcallDictTstate`). -/
def c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn : CFunc :=
  { name := "_PyObject_VectorcallDictTstate"
    pyFile := "Objects/call.c"
    lineStart := 111
    lineEnd := 151
    params := ["tstate", "callable", "args", "nargsf", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "func" "PyVectorcall_Function" [(.var "callable")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.call "_PyObject_MakeTpCall" [(.var "tstate"), (.var "callable"), (.var "args"), (.var "nargs"), (.var "kwargs")])) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.binop .eq (.call "PyDict_GET_SIZE" [(.var "kwargs")]) (.int 0))) (.callAssign "res" "func" [(.var "callable"), (.var "args"), (.var "nargsf"), (.int 0)]) (.seq (.callAssign "newargs" "_PyStack_UnpackDict" [(.var "tstate"), (.var "args"), (.var "nargs"), (.var "kwargs"), (.unop .addr (.var "kwnames"))]) (.seq (.ifElse (.binop .eq (.var "newargs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "func" [(.var "callable"), (.var "newargs"), (.binop .bor (.var "nargs") (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1)))), (.var "kwnames")]) (.exprStmt (.call "_PyStack_UnpackDict_Free" [(.var "newargs"), (.var "nargs"), (.var "kwnames")])))))) (.ret (.call "_Py_CheckFunctionResult" [(.var "tstate"), (.var "callable"), (.var "res"), (.int 0)]))))))))))) }

def c_Objects_call_c__PyObject_VectorcallDictTstate_L111_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyVectorcall_Function" [a_callable] s_1.2; let s_3 := defaultCEnv "_PyObject_MakeTpCall" [a_tstate, a_callable, a_args, s_1.1, a_kwargs] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn [a_tstate, a_callable, a_args, a_nargsf, a_kwargs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyVectorcall_Function" [a_callable] s_1.2; let s_3 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_2.2; let s_4 := defaultCEnv "func" [a_callable, a_args, a_nargsf, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_Py_CheckFunctionResult" [a_tstate, a_callable, s_4.1, (CVal.int 0)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn [a_tstate, a_callable, a_args, a_nargsf, a_kwargs] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyVectorcall_Function" [a_callable] s_1.2; let s_3 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_2.2; let s_4 := defaultCEnv "_PyStack_UnpackDict" [a_tstate, a_args, s_1.1, a_kwargs, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn [a_tstate, a_callable, a_args, a_nargsf, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyVectorcall_Function" [a_callable] s_1.2; let s_3 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_2.2; let s_4 := defaultCEnv "_PyStack_UnpackDict" [a_tstate, a_args, s_1.1, a_kwargs, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "func" [a_callable, s_4.1, (evalBinOp .bor s_1.1 (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), CVal.null] s_4.2; let s_6 := defaultCEnv "_PyStack_UnpackDict_Free" [s_4.1, s_1.1, CVal.null] s_5.2; let s_7 := defaultCEnv "_Py_CheckFunctionResult" [a_tstate, a_callable, s_5.1, (CVal.int 0)] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn [a_tstate, a_callable, a_args, a_nargsf, a_kwargs] h = s_7.1)))

theorem c_Objects_call_c__PyObject_VectorcallDictTstate_L111_thm : c_Objects_call_c__PyObject_VectorcallDictTstate_L111_spec := by unfold c_Objects_call_c__PyObject_VectorcallDictTstate_L111_spec c_Objects_call_c__PyObject_VectorcallDictTstate_L111_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-sqlite-cursor-c-need-adapt-L640"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["need_adapt"]
    statement := "need_adapt satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/cursor.c:640-652"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_need_adapt_L640_spec
    thm := some ``c_Modules__sqlite_cursor_c_need_adapt_L640_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-get-cached-tstate-for-interpreter-L497"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["get_cached_tstate_for_interpreter"]
    statement := "get_cached_tstate_for_interpreter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_remote_debugging/module.c:497-517"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_spec
    thm := some ``c_Modules__remote_debugging_module_c_get_cached_tstate_for_interpreter_L497_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-set-cached-tstate-for-interpreter-L520"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["set_cached_tstate_for_interpreter"]
    statement := "set_cached_tstate_for_interpreter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:520-536"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_spec
    thm := some ``c_Modules__remote_debugging_module_c_set_cached_tstate_for_interpreter_L520_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-w-c9aa13-L1781"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter_write_sample_impl"]
    statement := "_remote_debugging_BinaryWriter_write_sample_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1781-1804"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_write_sample_impl_L1781_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-binary-writer-finalize-and-cache-L1860"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["binary_writer_finalize_and_cache"]
    statement := "binary_writer_finalize_and_cache satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1860-1874"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_spec
    thm := some ``c_Modules__remote_debugging_module_c_binary_writer_finalize_and_cache_L1860_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-writer-write-bytes-L262"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["writer_write_bytes"]
    statement := "writer_write_bytes satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_remote_debugging/binary_io_writer.c:262-285"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_writer_write_bytes_L262_thm },
  { id := "c-wp-Modules-main-c-pymain-get-importer-L134"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_get_importer"]
    statement := "pymain_get_importer satisfies exact postconditions on all 8 branch path(s)"
    source := "Modules/main.c:134-163"
    status := .proven
    prop := ``c_Modules_main_c_pymain_get_importer_L134_spec
    thm := some ``c_Modules_main_c_pymain_get_importer_L134_thm },
  { id := "c-wp-Modules-main-c-pymain-sys-path-add-path0-L167"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_sys_path_add_path0"]
    statement := "pymain_sys_path_add_path0 satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/main.c:167-189"
    status := .proven
    prop := ``c_Modules_main_c_pymain_sys_path_add_path0_L167_spec
    thm := some ``c_Modules_main_c_pymain_sys_path_add_path0_L167_thm },
  { id := "c-wp-Modules-main-c-pymain-header-L193"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_header"]
    statement := "pymain_header satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/main.c:193-207"
    status := .proven
    prop := ``c_Modules_main_c_pymain_header_L193_spec
    thm := some ``c_Modules_main_c_pymain_header_L193_thm },
  { id := "c-wp-Modules-main-c-pymain-run-file-L447"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_run_file"]
    statement := "pymain_run_file satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/main.c:447-464"
    status := .proven
    prop := ``c_Modules_main_c_pymain_run_file_L447_spec
    thm := some ``c_Modules_main_c_pymain_run_file_L447_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-GetWeakrefCount-L42"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["_PyWeakref_GetWeakrefCount"]
    statement := "_PyWeakref_GetWeakrefCount satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/weakrefobject.c:42-57"
    status := .proven
    prop := ``c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_spec
    thm := some ``c_Objects_weakrefobject_c__PyWeakref_GetWeakrefCount_L42_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-vectorcall-L172"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref_vectorcall"]
    statement := "weakref_vectorcall satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/weakrefobject.c:172-187"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref_vectorcall_L172_spec
    thm := some ``c_Objects_weakrefobject_c_weakref_vectorcall_L172_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-repr-L216"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref_repr"]
    statement := "weakref_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/weakrefobject.c:216-242"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref_repr_L216_spec
    thm := some ``c_Objects_weakrefobject_c_weakref_repr_L216_thm },
  { id := "c-wp-Objects-weakrefobject-c-get-basic-refs-L281"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["get_basic_refs"]
    statement := "get_basic_refs satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/weakrefobject.c:281-302"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_get_basic_refs_L281_spec
    thm := some ``c_Objects_weakrefobject_c_get_basic_refs_L281_thm },
  { id := "c-wp-Objects-weakrefobject-c-insert-weakref-L379"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["insert_weakref"]
    statement := "insert_weakref satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/weakrefobject.c:379-401"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_insert_weakref_L379_spec
    thm := some ``c_Objects_weakrefobject_c_insert_weakref_L379_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-iternext-L793"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_iternext"]
    statement := "proxy_iternext satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:793-809"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_iternext_L793_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_iternext_L793_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyStaticType-ClearWeakRefs-L1134"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["_PyStaticType_ClearWeakRefs"]
    statement := "_PyStaticType_ClearWeakRefs satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/weakrefobject.c:1134-1143"
    status := .proven
    prop := ``c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_spec
    thm := some ``c_Objects_weakrefobject_c__PyStaticType_ClearWeakRefs_L1134_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-ClearWeakRefsNoCallbacks-L1146"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["_PyWeakref_ClearWeakRefsNoCallbacks"]
    statement := "_PyWeakref_ClearWeakRefsNoCallbacks satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/weakrefobject.c:1146-1158"
    status := .proven
    prop := ``c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_spec
    thm := some ``c_Objects_weakrefobject_c__PyWeakref_ClearWeakRefsNoCallbacks_L1146_thm },
  { id := "c-wp-Python-context-c-PyContext-AddWatcher-L186"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_AddWatcher"]
    statement := "PyContext_AddWatcher satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/context.c:186-201"
    status := .proven
    prop := ``c_Python_context_c_PyContext_AddWatcher_L186_spec
    thm := some ``c_Python_context_c_PyContext_AddWatcher_L186_thm },
  { id := "c-wp-Python-context-c-context-tp-subscript-L643"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_subscript"]
    statement := "context_tp_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/context.c:643-662"
    status := .proven
    prop := ``c_Python_context_c_context_tp_subscript_L643_spec
    thm := some ``c_Python_context_c_context_tp_subscript_L643_thm },
  { id := "c-wp-Python-context-c-context-run-L787"
    pyFile := "Python/context.c"
    pyFns := ["context_run"]
    statement := "context_run satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/context.c:787-811"
    status := .proven
    prop := ``c_Python_context_c_context_run_L787_spec
    thm := some ``c_Python_context_c_context_run_L787_thm },
  { id := "c-wp-Python-traceback-c-PyTraceBack-Here-L322"
    pyFile := "Python/traceback.c"
    pyFns := ["PyTraceBack_Here"]
    statement := "PyTraceBack_Here satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/traceback.c:322-337"
    status := .proven
    prop := ``c_Python_traceback_c_PyTraceBack_Here_L322_spec
    thm := some ``c_Python_traceback_c_PyTraceBack_Here_L322_thm },
  { id := "c-wp-Python-traceback-c-Py-WriteIndent-L469"
    pyFile := "Python/traceback.c"
    pyFns := ["_Py_WriteIndent"]
    statement := "_Py_WriteIndent satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/traceback.c:469-483"
    status := .proven
    prop := ``c_Python_traceback_c__Py_WriteIndent_L469_spec
    thm := some ``c_Python_traceback_c__Py_WriteIndent_L469_thm },
  { id := "c-wp-Python-traceback-c-tb-displayline-L659"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_displayline"]
    statement := "tb_displayline satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/traceback.c:659-691"
    status := .proven
    prop := ``c_Python_traceback_c_tb_displayline_L659_spec
    thm := some ``c_Python_traceback_c_tb_displayline_L659_thm },
  { id := "c-wp-Python-traceback-c-tb-print-line-repeated-L696"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_print_line_repeated"]
    statement := "tb_print_line_repeated satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/traceback.c:696-710"
    status := .proven
    prop := ``c_Python_traceback_c_tb_print_line_repeated_L696_spec
    thm := some ``c_Python_traceback_c_tb_print_line_repeated_L696_thm },
  { id := "c-wp-Python-traceback-c-write-thread-name-L1192"
    pyFile := "Python/traceback.c"
    pyFns := ["write_thread_name"]
    statement := "write_thread_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/traceback.c:1192-1236"
    status := .proven
    prop := ``c_Python_traceback_c_write_thread_name_L1192_spec
    thm := some ``c_Python_traceback_c_write_thread_name_L1192_thm },
  { id := "c-wp-Python-traceback-c-write-thread-id-L1245"
    pyFile := "Python/traceback.c"
    pyFns := ["write_thread_id"]
    statement := "write_thread_id satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/traceback.c:1245-1260"
    status := .proven
    prop := ``c_Python_traceback_c_write_thread_id_L1245_spec
    thm := some ``c_Python_traceback_c_write_thread_id_L1245_thm },
  { id := "c-wp-Python-context-c-token-new-L1369"
    pyFile := "Python/context.c"
    pyFns := ["token_new"]
    statement := "token_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:1369-1386"
    status := .proven
    prop := ``c_Python_context_c_token_new_L1369_spec
    thm := some ``c_Python_context_c_token_new_L1369_thm },
  { id := "c-wp-Python-perf-trampoline-c-perf-trampoline-clear-code-watcher-L213"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["perf_trampoline_clear_code_watcher"]
    statement := "perf_trampoline_clear_code_watcher satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/perf_trampoline.c:213-220"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_spec
    thm := some ``c_Python_perf_trampoline_c_perf_trampoline_clear_code_watcher_L213_thm },
  { id := "c-wp-Python-perf-trampoline-c-free-code-arenas-L398"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["free_code_arenas"]
    statement := "free_code_arenas satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/perf_trampoline.c:398-409"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_free_code_arenas_L398_spec
    thm := some ``c_Python_perf_trampoline_c_free_code_arenas_L398_thm },
  { id := "c-wp-Python-perf-trampoline-c-code-arena-new-code-L412"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["code_arena_new_code"]
    statement := "code_arena_new_code satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/perf_trampoline.c:412-421"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_code_arena_new_code_L412_spec
    thm := some ``c_Python_perf_trampoline_c_code_arena_new_code_L412_thm },
  { id := "c-wp-Python-perf-trampoline-c-compile-trampoline-L424"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["compile_trampoline"]
    statement := "compile_trampoline satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/perf_trampoline.c:424-435"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_compile_trampoline_L424_spec
    thm := some ``c_Python_perf_trampoline_c_compile_trampoline_L424_thm },
  { id := "c-wp-Python-traceback-c-tb-create-raw-L80"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_create_raw"]
    statement := "tb_create_raw satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/traceback.c:80-98"
    status := .proven
    prop := ``c_Python_traceback_c_tb_create_raw_L80_spec
    thm := some ``c_Python_traceback_c_tb_create_raw_L80_thm },
  { id := "c-wp-Python-traceback-c-traceback-tb-next-set-impl-L184"
    pyFile := "Python/traceback.c"
    pyFns := ["traceback_tb_next_set_impl"]
    statement := "traceback_tb_next_set_impl satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/traceback.c:184-221"
    status := .proven
    prop := ``c_Python_traceback_c_traceback_tb_next_set_impl_L184_spec
    thm := some ``c_Python_traceback_c_traceback_tb_next_set_impl_L184_thm },
  { id := "c-wp-Objects-call-c-PyObject-VectorcallDictTstate-L111"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_VectorcallDictTstate"]
    statement := "_PyObject_VectorcallDictTstate satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/call.c:111-151"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_VectorcallDictTstate_L111_spec
    thm := some ``c_Objects_call_c__PyObject_VectorcallDictTstate_L111_thm }
]

end PyLean.CWP.CWave27c
