import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29l

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_remote_debugging/threads.c:1056-1061` (`_Py_RemoteDebug_StopAllThreads`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn (fuel : Nat) : CFunc :=
  { name := "_Py_RemoteDebug_StopAllThreads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 1056
    lineEnd := 1061
    params := ["unwinder", "st"]
    body := (.seq (.ifElse (.binop .lt (.call "read_thread_ids" [(.var "unwinder"), (.var "st")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "n_tids" (.field (.var "st") "count")) (.seq (.assignLocal "seized" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n_tids")) (.seq (.seq (.assignLocal "tid" (.index (.field (.var "st") "tids") (.var "i"))) (.seq (.assignLocal "err" (.int 0)) (.seq (.callAssign "ret" "seize_thread" [(.var "tid"), (.unop .addr (.var "err"))]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 1)) .nop .nop) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.var "seized")])) (.seq (.callAssign "message" "_Py_strerror" [(.var "err")]) (.seq (.ifElse (.binop .ne (.var "message") (.int 0)) (.seq (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ifElse (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_OSError"), (.str "Failed to seize thread %d: %S"), (.var "tid"), (.var "message")])) (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_OSError"), (.str "Failed to seize thread %d: %S"), (.var "tid"), (.var "message")])))) .nop))) (.exprStmt (.call "Py_DECREF" [(.var "message")]))) .nop) (.seq (.exprStmt (.call "_Py_RemoteDebug_InitThreadsState" [(.var "unwinder"), (.var "st")])) (.ret (.unop .neg (.int 1))))))) .nop) (.seq (.assignIndex (.field (.var "st") "tids") (.binop .add (.var "seized") (.int 1)) (.var "tid")) (.seq (.ifElse (.binop .eq (.call "ptrace" [(.int 16903), (.var "tid"), (.int 0), (.int 0)]) (.unop .neg (.int 1))) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.ifElse (.binop .ne (.var "err") (.int 3)) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.var "seized")])) (.seq (.callAssign "message" "_Py_strerror" [(.var "err")]) (.seq (.ifElse (.binop .ne (.var "message") (.int 0)) (.seq (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ifElse (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_OSError"), (.str "Failed to interrupt thread %d: %S"), (.var "tid"), (.var "message")])) (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_OSError"), (.str "Failed to interrupt thread %d: %S"), (.var "tid"), (.var "message")])))) .nop))) (.exprStmt (.call "Py_DECREF" [(.var "message")]))) .nop) (.seq (.exprStmt (.call "_Py_RemoteDebug_InitThreadsState" [(.var "unwinder"), (.var "st")])) (.ret (.unop .neg (.int 1))))))) .nop)) .nop) (.ifElse (.binop .eq (.call "waitpid" [(.var "tid"), (.unop .addr (.var "status")), (.int 1073741824)]) (.unop .neg (.int 1))) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.ifElse (.binop .and (.binop .ne (.var "err") (.int 10)) (.binop .ne (.var "err") (.int 3))) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.var "seized")])) (.seq (.callAssign "message" "_Py_strerror" [(.var "err")]) (.seq (.ifElse (.binop .ne (.var "message") (.int 0)) (.seq (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ifElse (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_OSError"), (.str "waitpid failed for thread %d: %S"), (.var "tid"), (.var "message")])) (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_OSError"), (.str "waitpid failed for thread %d: %S"), (.var "tid"), (.var "message")])))) .nop))) (.exprStmt (.call "Py_DECREF" [(.var "message")]))) .nop) (.seq (.exprStmt (.call "_Py_RemoteDebug_InitThreadsState" [(.var "unwinder"), (.var "st")])) (.ret (.unop .neg (.int 1))))))) .nop)) .nop)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "st") "count" (.var "seized")) (.ret (.int 0))))))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (let s_1 := defaultCEnv "read_thread_ids" [a_unwinder, (CVal.ptr o_st)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn (fuel + 2)) [a_unwinder, (CVal.ptr o_st)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_thread_ids" [a_unwinder, (CVal.ptr o_st)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_st "count"))).truthy = false → ((callCFuncHeap (c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn (fuel + 2)) [a_unwinder, (CVal.ptr o_st)] h).fields o_st "count" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "count" → (callCFuncHeap (c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn (fuel + 2)) [a_unwinder, (CVal.ptr o_st)] h).fields o_st f' = h.fields o_st f') ∧ callCFuncRet (c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn (fuel + 2)) [a_unwinder, (CVal.ptr o_st)] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:192-218` (`blob_read_impl`). -/
def c_Modules__sqlite_blob_c_blob_read_impl_L192_fn : CFunc :=
  { name := "blob_read_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 192
    lineEnd := 218
    params := ["self", "length"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "blob_len" "sqlite3_blob_bytes" [(.field (.var "self") "blob")]) (.seq (.assignLocal "max_read_len" (.binop .sub (.var "blob_len") (.field (.var "self") "offset"))) (.seq (.ifElse (.binop .or (.binop .lt (.var "length") (.int 0)) (.binop .gt (.var "length") (.var "max_read_len"))) (.assignLocal "length" (.var "max_read_len")) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.callAssign "buffer" "read_multiple" [(.var "self"), (.var "length"), (.field (.var "self") "offset")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "offset" (.binop .add (.field (.var "self") "offset") (.var "length"))) (.ret (.var "buffer"))))))))))) }

def c_Modules__sqlite_blob_c_blob_read_impl_L192_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "check_blob" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_read_impl_L192_fn [(CVal.ptr o_self), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_blob" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "sqlite3_blob_bytes" [(s_1.2.fields o_self "blob")] s_1.2; let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .lt a_length (CVal.int 0)) (evalBinOp .gt a_length (evalBinOp .sub s_2.1 (s_2.2.fields o_self "offset"))))).truthy = false → ((evalBinOp .eq a_length (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_read_impl_L192_fn [(CVal.ptr o_self), a_length] h = s_3.1)))

theorem c_Modules__sqlite_blob_c_blob_read_impl_L192_thm : c_Modules__sqlite_blob_c_blob_read_impl_L192_spec := by unfold c_Modules__sqlite_blob_c_blob_read_impl_L192_spec c_Modules__sqlite_blob_c_blob_read_impl_L192_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:290-331` (`blob_seek_impl`). -/
def c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn : CFunc :=
  { name := "blob_seek_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 290
    lineEnd := 331
    params := ["self", "offset", "origin"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "blob_len" "sqlite3_blob_bytes" [(.field (.var "self") "blob")]) (.seq (.switch (.var "origin") [(0, .nop), (1, (.seq (.ifElse (.binop .gt (.var "offset") (.binop .sub (.int 2147483647) (.field (.var "self") "offset"))) .nop .nop) (.assignLocal "offset" (.binop .add (.var "offset") (.field (.var "self") "offset"))))), (2, (.seq (.ifElse (.binop .gt (.var "offset") (.binop .sub (.int 2147483647) (.var "blob_len"))) .nop .nop) (.assignLocal "offset" (.binop .add (.var "offset") (.var "blob_len")))))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "'origin' should be os.SEEK_SET, os.SEEK_CUR, or os.SEEK_END")])) (.ret (.int 0)))) (.seq (.ifElse (.binop .or (.binop .lt (.var "offset") (.int 0)) (.binop .gt (.var "offset") (.var "blob_len"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "offset out of blob range")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "offset" (.var "offset")) (.seq (.ret (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "seek offset results in overflow")])) (.ret (.int 0))))))))) }

def c_Modules__sqlite_blob_c_blob_seek_impl_L290_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_offset : CVal) (i_origin : Int),
    (let s_1 := defaultCEnv "check_blob" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn [(CVal.ptr o_self), a_offset, (CVal.int i_origin)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_blob" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → (i_origin == 0) = false → (i_origin == 1) = false → (i_origin == 2) = false → ((callCFuncHeap c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn [(CVal.ptr o_self), a_offset, (CVal.int i_origin)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn [(CVal.ptr o_self), a_offset, (CVal.int i_origin)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_blob" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "sqlite3_blob_bytes" [(s_1.2.fields o_self "blob")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → i_origin = 0 → ((evalBinOp .or (evalBinOp .lt a_offset (CVal.int 0)) (evalBinOp .gt a_offset s_2.1))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn [(CVal.ptr o_self), a_offset, (CVal.int i_origin)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_blob_c_blob_seek_impl_L290_thm : c_Modules__sqlite_blob_c_blob_seek_impl_L290_spec := by unfold c_Modules__sqlite_blob_c_blob_seek_impl_L290_spec c_Modules__sqlite_blob_c_blob_seek_impl_L290_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:503-533` (`ass_subscript_index`). -/
def c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn : CFunc :=
  { name := "ass_subscript_index"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 503
    lineEnd := 533
    params := ["self", "item", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Blob doesn't support item deletion")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%s' object cannot be interpreted as an integer"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "i" "get_subscript_index" [(.var "self"), (.var "item")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "val" "PyLong_AsLong" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "val" (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "val") (.int 0)) (.binop .gt (.var "val") (.int 255))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "byte must be in range(0, 256)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "byte" (.var "val")) (.ret (.call "inner_write" [(.var "self"), (.unop .addr (.var "byte")), (.int 1), (.var "i")])))))))))) }

def c_Modules__sqlite_blob_c_ass_subscript_index_L503_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_item : CVal) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn [a_self, a_item, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn [a_self, a_item, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn [a_self, a_item, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn [a_self, a_item, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_blob_c_ass_subscript_index_L503_thm : c_Modules__sqlite_blob_c_ass_subscript_index_L503_spec := by unfold c_Modules__sqlite_blob_c_ass_subscript_index_L503_spec c_Modules__sqlite_blob_c_ass_subscript_index_L503_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:536-604` (`ass_subscript_slice`). -/
def c_Modules__sqlite_blob_c_ass_subscript_slice_L536_fn (fuel : Nat) : CFunc :=
  { name := "ass_subscript_slice"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 536
    lineEnd := 604
    params := ["self", "item", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Blob doesn't support slice deletion")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "get_slice_info" [(.var "self"), (.var "item"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.unop .addr (.var "step")), (.unop .addr (.var "len"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "value"), (.unop .addr (.var "vbuf")), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "vbuf") "len") (.var "len")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_IndexError"), (.str "Blob slice assignment is wrong size")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "vbuf"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "vbuf"))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.var "step") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Blob doesn't support slices with a negative step")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "vbuf"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "rc" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "step") (.int 1)) (.callAssign "rc" "inner_write" [(.var "self"), (.field (.var "vbuf") "buf"), (.var "len"), (.var "start")]) (.seq (.assignLocal "length" (.binop .sub (.var "stop") (.var "start"))) (.ifElse (.binop .le (.var "length") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "size must be >= 0")])) (.seq (.callAssign "buf" "PyMem_Malloc" [(.var "length")]) (.ifElse (.binop .eq (.var "buf") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.ifElse (.binop .eq (.call "inner_read" [(.var "self"), (.var "buf"), (.var "length"), (.var "start")]) (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "j" (.int 0))) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.assignIndex (.var "buf") (.var "j") (.index (.field (.var "vbuf") "buf") (.var "i"))) (.exprStmt (.opaque "CompoundAssignOperator" []))))) (.callAssign "rc" "inner_write" [(.var "self"), (.var "buf"), (.var "length"), (.var "start")])) .nop) (.exprStmt (.call "PyMem_Free" [(.var "buf")])))))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "vbuf"))])) (.ret (.var "rc"))))))))))) }

def c_Modules__sqlite_blob_c_ass_subscript_slice_L536_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_item : CVal) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__sqlite_blob_c_ass_subscript_slice_L536_fn (fuel + 2)) [a_self, a_item, a_value] h).exc.isSome = true ∧ callCFuncRet (c_Modules__sqlite_blob_c_ass_subscript_slice_L536_fn (fuel + 2)) [a_self, a_item, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_slice_info" [a_self, a_item, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sqlite_blob_c_ass_subscript_slice_L536_fn (fuel + 2)) [a_self, a_item, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_blob_c_ass_subscript_slice_L536_thm : c_Modules__sqlite_blob_c_ass_subscript_slice_L536_spec := by unfold c_Modules__sqlite_blob_c_ass_subscript_slice_L536_spec c_Modules__sqlite_blob_c_ass_subscript_slice_L536_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:234-345` (`pysqlite_connection_init_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_fn : CFunc :=
  { name := "pysqlite_connection_init_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 234
    lineEnd := 345
    params := ["self", "database", "timeout", "detect_types", "isolation_level", "check_same_thread", "factory", "cache_size", "uri", "autocommit"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "sqlite3.connect"), (.str "O"), (.var "database")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyUnicode_FSConverter" [(.var "database"), (.unop .addr (.var "bytes"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.var "self") "initialized") (.seq (.assignField (.var "self") "initialized" (.int 0)) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "self")]) (.seq (.exprStmt (.call "tp_clear" [(.var "self")])) (.ifElse (.binop .lt (.call "connection_close" [(.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_open_v2" [(.call "PyBytes_AS_STRING" [(.var "bytes")]), (.unop .addr (.var "db")), (.binop .bor (.binop .bor (.int 2) (.int 4)) (.ite (.var "uri") (.int 64) (.int 0))), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.exprStmt (.call "sqlite3_busy_timeout" [(.var "db"), (.binop .mul (.var "timeout") (.int 1000))])) .nop) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bytes")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "db") (.int 0)) (.binop .eq (.var "rc") (.int 7))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.exprStmt (.call "set_error_from_db" [(.var "state"), (.var "db")])) .nop) (.seq (.callAssign "statement_cache" "new_statement_cache" [(.var "self"), (.var "state"), (.var "cache_size")]) (.seq (.ifElse (.binop .eq (.var "statement_cache") (.int 0)) .nop .nop) (.seq (.callAssign "blobs" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "blobs") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "statement_cache")])) .nop) (.seq (.assignField (.var "self") "db" (.var "db")) (.seq (.assignField (.var "self") "state" (.var "state")) (.seq (.assignField (.var "self") "detect_types" (.var "detect_types")) (.seq (.assignField (.var "self") "isolation_level" (.var "isolation_level")) (.seq (.assignField (.var "self") "autocommit" (.var "autocommit")) (.seq (.assignField (.var "self") "check_same_thread" (.var "check_same_thread")) (.seq (.assignField (.var "self") "thread_ident" (.call "PyThread_get_thread_ident" [])) (.seq (.assignField (.var "self") "statement_cache" (.var "statement_cache")) (.seq (.assignField (.var "self") "blobs" (.var "blobs")) (.seq (.assignField (.var "self") "row_factory" (.call "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "self") "text_factory" (.call "_Py_NewRef" [(.unop .addr (.var "PyUnicode_Type"))])) (.seq (.assignField (.var "self") "trace_ctx" (.int 0)) (.seq (.assignField (.var "self") "progress_ctx" (.int 0)) (.seq (.assignField (.var "self") "authorizer_ctx" (.int 0)) (.seq (.assignField (.var "self") "Warning" (.field (.var "state") "Warning")) (.seq (.assignField (.var "self") "Error" (.field (.var "state") "Error")) (.seq (.assignField (.var "self") "InterfaceError" (.field (.var "state") "InterfaceError")) (.seq (.assignField (.var "self") "DatabaseError" (.field (.var "state") "DatabaseError")) (.seq (.assignField (.var "self") "DataError" (.field (.var "state") "DataError")) (.seq (.assignField (.var "self") "OperationalError" (.field (.var "state") "OperationalError")) (.seq (.assignField (.var "self") "IntegrityError" (.field (.var "state") "IntegrityError")) (.seq (.assignField (.var "self") "InternalError" (.field (.var "state") "InternalError")) (.seq (.assignField (.var "self") "ProgrammingError" (.field (.var "state") "ProgrammingError")) (.seq (.assignField (.var "self") "NotSupportedError" (.field (.var "state") "NotSupportedError")) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "sqlite3.connect/handle"), (.str "O"), (.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "initialized" (.int 1)) (.seq (.ifElse (.binop .eq (.var "autocommit") (.int 0)) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "BEGIN")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ret (.int 0)) (.seq (.callAssign "rc" "sqlite3_close" [(.var "db")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .neg (.int 1))))))))))))))))))))))))))))))))))))))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_database : CVal) (a_timeout : CVal) (a_detect_types : CVal) (a_isolation_level : CVal) (a_check_same_thread : CVal) (a_factory : CVal) (a_cache_size : CVal) (a_uri : CVal) (a_autocommit : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "sqlite3.connect"), (CVal.str "O"), a_database] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_fn [(CVal.ptr o_self), a_database, a_timeout, a_detect_types, a_isolation_level, a_check_same_thread, a_factory, a_cache_size, a_uri, a_autocommit] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "sqlite3.connect"), (CVal.str "O"), a_database] h; let s_2 := defaultCEnv "PyUnicode_FSConverter" [a_database, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_fn [(CVal.ptr o_self), a_database, a_timeout, a_detect_types, a_isolation_level, a_check_same_thread, a_factory, a_cache_size, a_uri, a_autocommit] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_thm : c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_spec c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:533-563` (`pysqlite_connection_cursor_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_fn : CFunc :=
  { name := "pysqlite_connection_cursor_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 533
    lineEnd := 563
    params := ["self", "factory"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "factory") (.int 0)) (.assignLocal "factory" (.field (.field (.var "self") "state") "CursorType")) .nop) (.seq (.callAssign "cursor" "PyObject_CallOneArg" [(.var "factory"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "cursor") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "cursor"), (.field (.field (.var "self") "state") "CursorType")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "factory must return a cursor, not %.100s"), (.field (.call "_Py_TYPE_impl" [(.var "cursor")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cursor")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .and (.var "cursor") (.binop .ne (.field (.var "self") "row_factory") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "Py_INCREF" [(.field (.var "self") "row_factory")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "cursor") "row_factory"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.field (.var "self") "row_factory")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")])))))) .nop) (.ret (.var "cursor")))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_factory : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_fn [(CVal.ptr o_self), a_factory] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyObject_CallOneArg" [a_factory, (CVal.ptr o_self)] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_factory (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_fn [(CVal.ptr o_self), a_factory] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_thm : c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_spec c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:626-678` (`blobopen_impl`). -/
def c_Modules__sqlite_connection_c_blobopen_impl_L626_fn : CFunc :=
  { name := "blobopen_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 626
    lineEnd := 678
    params := ["self", "table", "col", "row", "readonly", "name"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_blob_open" [(.field (.var "self") "db"), (.var "name"), (.var "table"), (.var "col"), (.var "row"), (.unop .not (.var "readonly")), (.unop .addr (.var "blob"))]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .eq (.var "rc") (.int 21)) (.seq (.exprStmt (.call "set_error_from_code" [(.field (.var "self") "state"), (.var "rc")])) (.ret (.int 0))) (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.int 0))) .nop)) (.seq (.callAssign "obj" "_PyObject_GC_New" [(.field (.field (.var "self") "state") "BlobType")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.assignField (.var "obj") "connection" (.call "_Py_NewRef" [(.var "self")])) (.seq (.assignField (.var "obj") "blob" (.var "blob")) (.seq (.assignField (.var "obj") "offset" (.int 0)) (.seq (.assignField (.var "obj") "in_weakreflist" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "obj")])) (.seq (.callAssign "weakref" "PyWeakref_NewRef" [(.var "obj"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "weakref") (.int 0)) .nop .nop) (.seq (.callAssign "rc" "PyList_Append" [(.field (.var "self") "blobs"), (.var "weakref")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "weakref")])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) .nop .nop) (.seq (.ret (.var "obj")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "obj")])) (.ret (.int 0))))))))))))))))))) }

def c_Modules__sqlite_connection_c_blobopen_impl_L626_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_table : CVal) (a_col : CVal) (a_row : CVal) (a_readonly : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_blobopen_impl_L626_fn [(CVal.ptr o_self), a_table, a_col, a_row, a_readonly, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyEval_SaveThread" [] s_2.2; let s_4 := defaultCEnv "sqlite3_blob_open" [(s_3.2.fields o_self "db"), a_name, a_table, a_col, a_row, (evalUnOp .not a_readonly), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 21))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_blobopen_impl_L626_fn [(CVal.ptr o_self), a_table, a_col, a_row, a_readonly, a_name] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_blobopen_impl_L626_thm : c_Modules__sqlite_connection_c_blobopen_impl_L626_spec := by unfold c_Modules__sqlite_connection_c_blobopen_impl_L626_spec c_Modules__sqlite_connection_c_blobopen_impl_L626_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:745-768` (`pysqlite_connection_commit_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_fn : CFunc :=
  { name := "pysqlite_connection_commit_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 745
    lineEnd := 768
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int (-1))) (.ifElse (.unop .not (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")])) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "COMMIT")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 0)) (.seq (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "COMMIT")]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "BEGIN")]) (.int 0)) (.ret (.int 0)) .nop)) .nop)) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "sqlite3_get_autocommit" [(s_2.2.fields o_self "db")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_self "autocommit") (CVal.int (-1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_thm : c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_spec c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:779-802` (`pysqlite_connection_rollback_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_fn : CFunc :=
  { name := "pysqlite_connection_rollback_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 779
    lineEnd := 802
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int (-1))) (.ifElse (.unop .not (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")])) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "ROLLBACK")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 0)) (.seq (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "ROLLBACK")]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "BEGIN")]) (.int 0)) (.ret (.int 0)) .nop)) .nop)) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "sqlite3_get_autocommit" [(s_2.2.fields o_self "db")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_self "autocommit") (CVal.int (-1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_thm : c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_spec c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:805-854` (`_pysqlite_set_result`). -/
def c_Modules__sqlite_connection_c__pysqlite_set_result_L805_fn : CFunc :=
  { name := "_pysqlite_set_result"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 805
    lineEnd := 854
    params := ["context", "py_val"]
    body := (.seq (.ifElse (.binop .eq (.var "py_val") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "sqlite3_result_null" [(.var "context")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "py_val")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "value" "_pysqlite_long_as_int64" [(.var "py_val")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "sqlite3_result_int64" [(.var "context"), (.var "value")])))) (.ifElse (.call "PyObject_TypeCheck" [(.var "py_val"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.callAssign "value" "PyFloat_AsDouble" [(.var "py_val")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "sqlite3_result_double" [(.var "context"), (.var "value")])))) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "py_val")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "str" "PyUnicode_AsUTF8AndSize" [(.var "py_val"), (.unop .addr (.var "sz"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "sz") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "string is longer than INT_MAX bytes")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "sqlite3_result_text" [(.var "context"), (.var "str"), (.var "sz"), (.unop .neg (.int 1))]))))) (.ifElse (.call "PyObject_CheckBuffer" [(.var "py_val")]) (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "py_val"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "view") "len") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "BLOB longer than INT_MAX bytes")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "sqlite3_result_blob" [(.var "context"), (.field (.var "view") "buf"), (.field (.var "view") "len"), (.unop .neg (.int 1))])) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))]))))) (.seq (.callAssign "ctx" "sqlite3_user_data" [(.var "context")]) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.field (.var "ctx") "state") "ProgrammingError"), (.str "User-defined functions cannot return '%s' values to SQLite"), (.field (.call "_Py_TYPE_impl" [(.var "py_val")]) "tp_name")])) (.ret (.unop .neg (.int 1)))))))))) (.ret (.int 0))) }

def c_Modules__sqlite_connection_c__pysqlite_set_result_L805_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_py_val : CVal),
    (((evalBinOp .eq a_py_val (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c__pysqlite_set_result_L805_fn [a_context, a_py_val] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_py_val] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_pysqlite_long_as_int64" [a_py_val] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq a_py_val (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c__pysqlite_set_result_L805_fn [a_context, a_py_val] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c__pysqlite_set_result_L805_thm : c_Modules__sqlite_connection_c__pysqlite_set_result_L805_spec := by unfold c_Modules__sqlite_connection_c__pysqlite_set_result_L805_spec c_Modules__sqlite_connection_c__pysqlite_set_result_L805_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:857-922` (`_pysqlite_build_py_params`). -/
def c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_fn (fuel : Nat) : CFunc :=
  { name := "_pysqlite_build_py_params"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 857
    lineEnd := 922
    params := ["context", "argc", "argv"]
    body := (.seq (.callAssign "args" "PyTuple_New" [(.var "argc")]) (.seq (.ifElse (.unop .not (.var "args")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "argc")) (.seq (.seq (.assignLocal "cur_value" (.index (.var "argv") (.var "i"))) (.seq (.switch (.call "sqlite3_value_type" [(.index (.var "argv") (.var "i"))]) [(1, (.callAssign "cur_py_value" "PyLong_FromLongLong" [(.call "sqlite3_value_int64" [(.var "cur_value")])])), (2, (.callAssign "cur_py_value" "PyFloat_FromDouble" [(.call "sqlite3_value_double" [(.var "cur_value")])])), (3, (.seq (.callAssign "db" "sqlite3_context_db_handle" [(.var "context")]) (.seq (.callAssign "text" "sqlite3_value_text" [(.var "cur_value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "text") (.int 0)) (.binop .eq (.call "sqlite3_errcode" [(.var "db")]) (.int 7))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "size" "sqlite3_value_bytes" [(.var "cur_value")]) (.callAssign "cur_py_value" "PyUnicode_FromStringAndSize" [(.var "text"), (.var "size")])))))), (4, (.seq (.callAssign "db" "sqlite3_context_db_handle" [(.var "context")]) (.seq (.callAssign "blob" "sqlite3_value_blob" [(.var "cur_value")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "blob") (.int 0)) (.binop .eq (.call "sqlite3_errcode" [(.var "db")]) (.int 7))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "size" "sqlite3_value_bytes" [(.var "cur_value")]) (.callAssign "cur_py_value" "PyBytes_FromStringAndSize" [(.var "blob"), (.var "size")])))))), (5, .nop)] .nop) (.seq (.ifElse (.unop .not (.var "cur_py_value")) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "args"), (.var "i"), (.var "cur_py_value")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.var "args")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.int 0))))))) }

def c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_context : CVal) (a_argc : CVal) (o_argv : Nat),
    (let s_1 := defaultCEnv "PyTuple_New" [a_argc] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_fn (fuel + 2)) [a_context, a_argc, (CVal.ptr o_argv)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_argc] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_argc)).truthy = false → (callCFuncRet (c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_fn (fuel + 2)) [a_context, a_argc, (CVal.ptr o_argv)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_argc] h; let s_2 := defaultCEnv "sqlite3_value_type" [(s_1.2.arr o_argv 0)] s_1.2; let s_3 := defaultCEnv "sqlite3_value_int64" [(s_1.2.arr o_argv 0)] s_2.2; let s_4 := defaultCEnv "PyLong_FromLongLong" [s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_argc)).truthy = true → s_2.1 = CVal.int 1 → ((evalUnOp .not s_4.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_argc)).truthy = false → (callCFuncRet (c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_fn (fuel + 2)) [a_context, a_argc, (CVal.ptr o_argv)] h = s_1.1)))

theorem c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_thm : c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_spec := by unfold c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_spec c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1043-1096` (`final_callback`). -/
def c_Modules__sqlite_connection_c_final_callback_L1043_fn : CFunc :=
  { name := "final_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1043
    lineEnd := 1096
    params := ["context"]
    body := (.seq (.callAssign "threadstate" "PyGILState_Ensure" []) (.seq (.callAssign "aggregate_instance" "sqlite3_aggregate_context" [(.var "context"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "aggregate_instance") (.int 0)) .nop (.ifElse (.unop .not (.unop .deref (.var "aggregate_instance"))) .nop .nop)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "ctx" "sqlite3_user_data" [(.var "context")]) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.callAssign "function_result" "PyObject_CallMethodNoArgs" [(.unop .deref (.var "aggregate_instance")), (.field (.field (.var "ctx") "state") "str_finalize")]) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.var "aggregate_instance"))])) (.seq (.assignLocal "ok" (.int 0)) (.seq (.ifElse (.var "function_result") (.seq (.assignLocal "ok" (.binop .eq (.call "_pysqlite_set_result" [(.var "context"), (.var "function_result")]) (.int 0))) (.exprStmt (.call "Py_DECREF" [(.var "function_result")]))) .nop) (.seq (.ifElse (.unop .not (.var "ok")) (.seq (.callAssign "attr_err" "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")]) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.exprStmt (.call "set_sqlite_error" [(.var "context"), (.ite (.var "attr_err") (.str "user-defined aggregate's 'finalize' method not defined") (.str "user-defined aggregate's 'finalize' method raised error"))])))) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")]))) (.exprStmt (.call "PyGILState_Release" [(.var "threadstate")])))))))))))))) }

def c_Modules__sqlite_connection_c_final_callback_L1043_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "sqlite3_aggregate_context" [a_context, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyErr_GetRaisedException" [] s_2.2; let s_4 := defaultCEnv "sqlite3_user_data" [a_context] s_3.2; let s_5 := defaultCEnv "incref_callback_context" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyObject_CallMethodNoArgs" [(evalUnOp .deref s_2.1), (fieldVal s_5.2 (fieldVal s_5.2 s_4.1 "state") "str_finalize")] s_5.2; let s_7 := defaultCEnv "decref_callback_context" [s_4.1] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [(evalUnOp .deref s_2.1)] s_7.2; let s_9 := defaultCEnv "_pysqlite_set_result" [a_context, s_6.1] s_8.2; let s_10 := defaultCEnv "Py_DECREF" [s_6.1] s_9.2; let s_11 := defaultCEnv "PyErr_SetRaisedException" [s_3.1] s_10.2; let s_12 := defaultCEnv "PyGILState_Release" [s_1.1] s_11.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_6.1).truthy = true → ((evalUnOp .not (evalBinOp .eq s_9.1 (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_final_callback_L1043_fn [a_context] h).fields = (s_12.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_final_callback_L1043_fn [a_context] h).exc = (s_12.2).exc)))

theorem c_Modules__sqlite_connection_c_final_callback_L1043_thm : c_Modules__sqlite_connection_c_final_callback_L1043_spec := by unfold c_Modules__sqlite_connection_c_final_callback_L1043_spec c_Modules__sqlite_connection_c_final_callback_L1043_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1204-1239` (`pysqlite_connection_create_function_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_fn : CFunc :=
  { name := "pysqlite_connection_create_function_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1204
    lineEnd := 1239
    params := ["self", "cls", "name", "narg", "func", "deterministic"]
    body := (.seq (.assignLocal "flags" (.int 1)) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "check_num_params" [(.var "self"), (.var "narg"), (.str "narg")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "deterministic") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 2048))) .nop) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "sqlite3_create_function_v2" [(.field (.var "self") "db"), (.var "name"), (.var "narg"), (.var "flags"), (.var "ctx"), (.var "func_callback"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "OperationalError"), (.str "Error creating function")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_name : CVal) (a_narg : CVal) (a_func : CVal) (a_deterministic : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_fn [(CVal.ptr o_self), a_cls, a_name, a_narg, a_func, a_deterministic] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "check_num_params" [(CVal.ptr o_self), a_narg, (CVal.str "narg")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_fn [(CVal.ptr o_self), a_cls, a_name, a_narg, a_func, a_deterministic] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_thm : c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_spec c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1351-1396` (`create_window_function_impl`). -/
def c_Modules__sqlite_connection_c_create_window_function_impl_L1351_fn : CFunc :=
  { name := "create_window_function_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1351
    lineEnd := 1396
    params := ["self", "cls", "name", "num_params", "aggregate_class"]
    body := (.seq (.ifElse (.binop .lt (.call "sqlite3_libversion_number" []) (.int 3025000)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "NotSupportedError"), (.str "create_window_function() requires SQLite 3.25.0 or higher")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "check_num_params" [(.var "self"), (.var "num_params"), (.str "num_params")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "flags" (.int 1)) (.seq (.ifElse (.binop .eq (.var "aggregate_class") (.unop .addr (.opaque "Py_None" []))) (.callAssign "rc" "sqlite3_create_window_function" [(.field (.var "self") "db"), (.var "name"), (.var "num_params"), (.var "flags"), (.int 0), (.int 0), (.int 0)]) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "aggregate_class")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.callAssign "rc" "sqlite3_create_window_function" [(.field (.var "self") "db"), (.var "name"), (.var "num_params"), (.var "flags"), (.var "ctx"), (.unop .addr (.var "step_callback")), (.unop .addr (.var "final_callback"))])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_code" [(.field (.var "self") "state"), (.var "rc")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Modules__sqlite_connection_c_create_window_function_impl_L1351_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_name : CVal) (a_num_params : CVal) (a_aggregate_class : CVal),
    (let s_1 := defaultCEnv "sqlite3_libversion_number" [] h; (((evalBinOp .lt s_1.1 (CVal.int 3025000))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_create_window_function_impl_L1351_fn [(CVal.ptr o_self), a_cls, a_name, a_num_params, a_aggregate_class] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_create_window_function_impl_L1351_fn [(CVal.ptr o_self), a_cls, a_name, a_num_params, a_aggregate_class] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sqlite3_libversion_number" [] h; let s_2 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 3025000))).truthy = false → ((evalBinOp .or (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_create_window_function_impl_L1351_fn [(CVal.ptr o_self), a_cls, a_name, a_num_params, a_aggregate_class] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_create_window_function_impl_L1351_thm : c_Modules__sqlite_connection_c_create_window_function_impl_L1351_spec := by unfold c_Modules__sqlite_connection_c_create_window_function_impl_L1351_spec c_Modules__sqlite_connection_c_create_window_function_impl_L1351_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1412-1442` (`pysqlite_connection_create_aggregate_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_fn : CFunc :=
  { name := "pysqlite_connection_create_aggregate_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1412
    lineEnd := 1442
    params := ["self", "cls", "name", "n_arg", "aggregate_class"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "check_num_params" [(.var "self"), (.var "n_arg"), (.str "n_arg")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "aggregate_class")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "sqlite3_create_function_v2" [(.field (.var "self") "db"), (.var "name"), (.var "n_arg"), (.int 1), (.var "ctx"), (.int 0), (.unop .addr (.var "step_callback"))]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "OperationalError"), (.str "Error creating aggregate")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_name : CVal) (a_n_arg : CVal) (a_aggregate_class : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_fn [(CVal.ptr o_self), a_cls, a_name, a_n_arg, a_aggregate_class] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "check_num_params" [(CVal.ptr o_self), a_n_arg, (CVal.str "n_arg")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_fn [(CVal.ptr o_self), a_cls, a_name, a_n_arg, a_aggregate_class] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_thm : c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_spec c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1578-1607` (`pysqlite_connection_set_authorizer_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_fn : CFunc :=
  { name := "pysqlite_connection_set_authorizer_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1578
    lineEnd := 1607
    params := ["self", "cls", "callable"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "callable") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "rc" "sqlite3_set_authorizer" [(.field (.var "self") "db"), (.int 0), (.int 0)]) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "authorizer_ctx")), (.int 0)]))) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "callable")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "sqlite3_set_authorizer" [(.field (.var "self") "db"), (.var "authorizer_callback"), (.var "ctx")]) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "authorizer_ctx")), (.var "ctx")])))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "OperationalError"), (.str "Error setting authorizer callback")])) (.seq (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "authorizer_ctx")), (.int 0)])) (.ret (.int 0)))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_fn [(CVal.ptr o_self), a_cls, a_callable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "create_callback_context" [a_cls, a_callable] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_fn [(CVal.ptr o_self), a_cls, a_callable] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_thm : c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_spec c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1978-2033` (`collation_callback`). -/
def c_Modules__sqlite_connection_c_collation_callback_L1978_fn : CFunc :=
  { name := "collation_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1978
    lineEnd := 2033
    params := ["context", "text1_length", "text1_data", "text2_length", "text2_data"]
    body := (.seq (.callAssign "gilstate" "PyGILState_Ensure" []) (.seq (.assignLocal "string1" (.int 0)) (.seq (.assignLocal "string2" (.int 0)) (.seq (.assignLocal "retval" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "ctx" (.var "context")) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.callAssign "string1" "PyUnicode_FromStringAndSize" [(.var "text1_data"), (.var "text1_length")]) (.seq (.ifElse (.binop .eq (.var "string1") (.int 0)) .nop .nop) (.seq (.callAssign "string2" "PyUnicode_FromStringAndSize" [(.var "text2_data"), (.var "text2_length")]) (.seq (.ifElse (.binop .eq (.var "string2") (.int 0)) .nop .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.var "string1"), (.var "string2")])) (.seq (.assignLocal "nargsf" (.binop .bor (.int 2) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.callAssign "retval" "PyObject_Vectorcall" [(.field (.var "ctx") "callable"), (.binop .add (.var "args") (.int 1)), (.var "nargsf"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "retval") (.int 0)) .nop .nop) (.seq (.callAssign "longval" "PyLong_AsLongAndOverflow" [(.var "retval"), (.unop .addr (.var "result"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "longval") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "result" (.int 0))) (.ifElse (.unop .not (.var "result")) (.ifElse (.binop .gt (.var "longval") (.int 0)) (.assignLocal "result" (.int 1)) (.ifElse (.binop .lt (.var "longval") (.int 0)) (.assignLocal "result" (.unop .neg (.int 1))) .nop)) .nop)) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "string1")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "string2")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "retval")])) (.seq (.exprStmt (.call "PyGILState_Release" [(.var "gilstate")])) (.ret (.var "result"))))))))))))))))))))))))) }

def c_Modules__sqlite_connection_c_collation_callback_L1978_spec : Prop :=
  ∀ (h : CHeap) (o_context : Nat) (a_text1_length : CVal) (a_text1_data : CVal) (a_text2_length : CVal) (a_text2_data : CVal),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_context)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromStringAndSize" [a_text1_data, a_text1_length] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromStringAndSize" [a_text2_data, a_text2_length] s_4.2; let s_6 := defaultCEnv "PyObject_Vectorcall" [(s_5.2.fields o_context "callable"), (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), s_4.1, s_5.1]) (CVal.int 1)), (evalBinOp .bor (CVal.int 2) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyLong_AsLongAndOverflow" [s_6.1, (evalUnOp .addr (CVal.int 0))] s_6.2; let s_8 := defaultCEnv "PyErr_Occurred" [] s_7.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_7.1 (evalUnOp .neg (CVal.int 1))) s_8.1)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .gt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_collation_callback_L1978_fn [(CVal.ptr o_context), a_text1_length, a_text1_data, a_text2_length, a_text2_data] h = (CVal.int 1))))

theorem c_Modules__sqlite_connection_c_collation_callback_L1978_thm : c_Modules__sqlite_connection_c_collation_callback_L1978_spec := by unfold c_Modules__sqlite_connection_c_collation_callback_L1978_spec c_Modules__sqlite_connection_c_collation_callback_L1978_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2117-2200` (`pysqlite_connection_backup_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_fn (fuel : Nat) : CFunc :=
  { name := "pysqlite_connection_backup_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2117
    lineEnd := 2200
    params := ["self", "target", "pages", "progress", "name", "sleep"]
    body := (.seq (.assignLocal "sleep_ms" (.binop .mul (.var "sleep") (.opaque "float_1000" []))) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "target")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "target") (.var "self")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "target cannot be the same connection instance")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "progress") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyCallable_Check" [(.var "progress")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "progress argument must be a callable")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "pages") (.int 0)) (.assignLocal "pages" (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "bck_conn" (.field (.var "target") "db")) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "bck_handle" "sqlite3_backup_init" [(.var "bck_conn"), (.str "main"), (.field (.var "self") "db"), (.var "name")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .eq (.var "bck_handle") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.var "bck_conn")])) (.ret (.int 0))) .nop) (.seq (.seq (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_backup_step" [(.var "bck_handle"), (.var "pages")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "progress") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "remaining" "sqlite3_backup_remaining" [(.var "bck_handle")]) (.seq (.callAssign "pagecount" "sqlite3_backup_pagecount" [(.var "bck_handle")]) (.seq (.callAssign "res" "PyObject_CallFunction" [(.var "progress"), (.str "iii"), (.var "rc"), (.var "remaining"), (.var "pagecount")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_backup_finish" [(.var "bck_handle")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ret (.int 0))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "res")])))))) .nop) (.ifElse (.binop .or (.binop .eq (.var "rc") (.int 5)) (.binop .eq (.var "rc") (.int 6))) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_sleep" [(.var "sleep_ms")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) .nop))) (.whileLoop fuel (.binop .or (.binop .or (.binop .eq (.var "rc") (.int 0)) (.binop .eq (.var "rc") (.int 5))) (.binop .eq (.var "rc") (.int 6))) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_backup_step" [(.var "bck_handle"), (.var "pages")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "progress") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "remaining" "sqlite3_backup_remaining" [(.var "bck_handle")]) (.seq (.callAssign "pagecount" "sqlite3_backup_pagecount" [(.var "bck_handle")]) (.seq (.callAssign "res" "PyObject_CallFunction" [(.var "progress"), (.str "iii"), (.var "rc"), (.var "remaining"), (.var "pagecount")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_backup_finish" [(.var "bck_handle")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ret (.int 0))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "res")])))))) .nop) (.ifElse (.binop .or (.binop .eq (.var "rc") (.int 5)) (.binop .eq (.var "rc") (.int 6))) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_sleep" [(.var "sleep_ms")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) .nop))))) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_backup_finish" [(.var "bck_handle")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.var "bck_conn")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (o_target : Nat) (a_pages : CVal) (a_progress : CVal) (a_name : CVal) (a_sleep : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet (c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_target), a_pages, a_progress, a_name, a_sleep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_target)] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_target), a_pages, a_progress, a_name, a_sleep] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_thm : c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_spec c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2214-2258` (`pysqlite_connection_create_collation_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_fn : CFunc :=
  { name := "pysqlite_connection_create_collation_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2214
    lineEnd := 2258
    params := ["self", "cls", "name", "callable"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "ctx" (.int 0)) (.seq (.assignLocal "flags" (.int 1)) (.seq (.ifElse (.binop .eq (.var "callable") (.unop .addr (.opaque "Py_None" []))) (.callAssign "rc" "sqlite3_create_collation_v2" [(.field (.var "self") "db"), (.var "name"), (.var "flags"), (.int 0), (.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "callable")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "parameter must be callable")])) (.ret (.int 0))) .nop) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "callable")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.callAssign "rc" "sqlite3_create_collation_v2" [(.field (.var "self") "db"), (.var "name"), (.var "flags"), (.var "ctx"), (.unop .addr (.var "collation_callback")), (.unop .addr (.var "destructor_callback"))]))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.ifElse (.binop .ne (.var "callable") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) .nop) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.int 0)))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_name : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_fn [(CVal.ptr o_self), a_cls, a_name, a_callable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "sqlite3_create_collation_v2" [(s_2.2.fields o_self "db"), a_name, (CVal.int 1), (CVal.int 0), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_fn [(CVal.ptr o_self), a_cls, a_name, a_callable] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_thm : c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_spec c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2333-2376` (`deserialize_impl`). -/
def c_Modules__sqlite_connection_c_deserialize_impl_L2333_fn : CFunc :=
  { name := "deserialize_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2333
    lineEnd := 2376
    params := ["self", "data", "name"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "data") "len") (.int 9223372036854775807)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "'data' is too large")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "size" (.field (.var "data") "len")) (.seq (.callAssign "buf" "sqlite3_malloc64" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignLocal "flags" (.binop .bor (.int 1) (.int 2))) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "memcpy" [(.var "buf"), (.field (.var "data") "buf"), (.field (.var "data") "len")])) (.seq (.callAssign "rc" "sqlite3_deserialize" [(.field (.var "self") "db"), (.var "name"), (.var "buf"), (.var "size"), (.var "size"), (.var "flags")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))))) }

def c_Modules__sqlite_connection_c_deserialize_impl_L2333_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_deserialize_impl_L2333_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .gt (s_2.2.fields o_data "len") (CVal.int 9223372036854775807))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_deserialize_impl_L2333_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_name] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_deserialize_impl_L2333_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_name] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_deserialize_impl_L2333_thm : c_Modules__sqlite_connection_c_deserialize_impl_L2333_spec := by unfold c_Modules__sqlite_connection_c_deserialize_impl_L2333_spec c_Modules__sqlite_connection_c_deserialize_impl_L2333_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2626-2655` (`set_autocommit`). -/
def c_Modules__sqlite_connection_c_set_autocommit_L2626_fn : CFunc :=
  { name := "set_autocommit"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2626
    lineEnd := 2655
    params := ["op", "val", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "val") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "cannot delete autocommit attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "autocommit_converter" [(.var "val"), (.unop .addr (.field (.var "self") "autocommit"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 1)) (.ifElse (.unop .not (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")])) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "COMMIT")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 0)) (.ifElse (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")]) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "BEGIN")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) .nop)) (.ret (.int 0))))))) }

def c_Modules__sqlite_connection_c_set_autocommit_L2626_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_val : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_val (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_set_autocommit_L2626_fn [(CVal.ptr o_op), a_val, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_set_autocommit_L2626_fn [(CVal.ptr o_op), a_val, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] s_1.2; (((evalBinOp .eq a_val (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_set_autocommit_L2626_fn [(CVal.ptr o_op), a_val, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_connection_c_set_autocommit_L2626_thm : c_Modules__sqlite_connection_c_set_autocommit_L2626_spec := by unfold c_Modules__sqlite_connection_c_set_autocommit_L2626_spec c_Modules__sqlite_connection_c_set_autocommit_L2626_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:111-144` (`pysqlite_cursor_init_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_fn : CFunc :=
  { name := "pysqlite_cursor_init_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 111
    lineEnd := 144
    params := ["self", "connection"]
    body := (.seq (.ifElse (.unop .not (.call "check_cursor_locked" [(.var "self")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "connection")])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "connection"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "connection")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "statement"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "row_cast_map"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.call "Py_INCREF" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "description"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.exprStmt (.call "Py_INCREF" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "lastrowid"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.assignField (.var "self") "arraysize" (.int 1)) (.seq (.assignField (.var "self") "closed" (.int 0)) (.seq (.assignField (.var "self") "rowcount" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_INCREF" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "row_factory"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.ifElse (.unop .not (.call "pysqlite_check_thread" [(.field (.var "self") "connection")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "initialized" (.int 1)) (.ret (.int 0)))))))))))))))))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_connection : CVal),
    (let s_1 := defaultCEnv "check_cursor_locked" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_fn [(CVal.ptr o_self), a_connection] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:344-473` (`_pysqlite_fetch_one_row`). -/
def c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_fn (fuel : Nat) : CFunc :=
  { name := "_pysqlite_fetch_one_row"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 344
    lineEnd := 473
    params := ["self"]
    body := (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "numcols" "sqlite3_data_count" [(.field (.field (.var "self") "statement") "st")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.callAssign "row" "PyTuple_New" [(.var "numcols")]) (.seq (.ifElse (.unop .not (.var "row")) (.ret (.int 0)) .nop) (.seq (.assignLocal "db" (.field (.field (.var "self") "connection") "db")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "numcols")) (.seq (.seq (.ifElse (.binop .and (.binop .and (.field (.field (.var "self") "connection") "detect_types") (.binop .ne (.field (.var "self") "row_cast_map") (.int 0))) (.binop .lt (.var "i") (.call "PyList_GET_SIZE" [(.field (.var "self") "row_cast_map")]))) (.assignLocal "converter" (.index (.field (.field (.var "self") "row_cast_map") "ob_item") (.var "i"))) (.assignLocal "converter" (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .ne (.var "converter") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "blob" "sqlite3_column_blob" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.ifElse (.binop .eq (.var "blob") (.int 0)) (.seq (.ifElse (.binop .eq (.call "sqlite3_errcode" [(.var "db")]) (.int 7)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.callAssign "converted" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.callAssign "nbytes" "sqlite3_column_bytes" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.seq (.callAssign "item" "PyBytes_FromStringAndSize" [(.var "blob"), (.var "nbytes")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) .nop .nop) (.seq (.callAssign "converted" "PyObject_CallOneArg" [(.var "converter"), (.var "item")]) (.exprStmt (.call "Py_DECREF" [(.var "item")])))))))) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "coltype" "sqlite3_column_type" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ifElse (.binop .eq (.var "coltype") (.int 5)) (.callAssign "converted" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.ifElse (.binop .eq (.var "coltype") (.int 1)) (.callAssign "converted" "PyLong_FromLongLong" [(.call "sqlite3_column_int64" [(.field (.field (.var "self") "statement") "st"), (.var "i")])]) (.ifElse (.binop .eq (.var "coltype") (.int 2)) (.callAssign "converted" "PyFloat_FromDouble" [(.call "sqlite3_column_double" [(.field (.field (.var "self") "statement") "st"), (.var "i")])]) (.ifElse (.binop .eq (.var "coltype") (.int 3)) (.seq (.callAssign "text" "sqlite3_column_text" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "text") (.int 0)) (.binop .eq (.call "sqlite3_errcode" [(.var "db")]) (.int 7))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "nbytes" "sqlite3_column_bytes" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.ifElse (.binop .eq (.field (.field (.var "self") "connection") "text_factory") (.unop .addr (.var "PyUnicode_Type"))) (.seq (.callAssign "converted" "PyUnicode_FromStringAndSize" [(.var "text"), (.var "nbytes")]) (.ifElse (.binop .and (.unop .not (.var "converted")) (.call "PyErr_ExceptionMatches" [(.var "PyExc_UnicodeDecodeError")])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "colname" "sqlite3_column_name" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "colname") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "PyOS_snprintf" [(.var "buf"), (.binop .sub (.opaque "sizeof_" []) (.int 1)), (.str "Could not decode to UTF-8 column '%s' with text '%s'"), (.var "colname"), (.var "text")])) (.seq (.callAssign "error_msg" "PyUnicode_Decode" [(.var "buf"), (.call "strlen" [(.var "buf")]), (.str "ascii"), (.str "replace")]) (.seq (.assignLocal "exc" (.field (.field (.var "self") "connection") "OperationalError")) (.ifElse (.unop .not (.var "error_msg")) (.exprStmt (.call "PyErr_SetString" [(.var "exc"), (.str "Could not decode to UTF-8")])) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "exc"), (.var "error_msg")])) (.exprStmt (.call "Py_DECREF" [(.var "error_msg")])))))))))) .nop)) (.ifElse (.binop .eq (.field (.field (.var "self") "connection") "text_factory") (.unop .addr (.var "PyBytes_Type"))) (.callAssign "converted" "PyBytes_FromStringAndSize" [(.var "text"), (.var "nbytes")]) (.ifElse (.binop .eq (.field (.field (.var "self") "connection") "text_factory") (.unop .addr (.var "PyByteArray_Type"))) (.callAssign "converted" "PyByteArray_FromStringAndSize" [(.var "text"), (.var "nbytes")]) (.callAssign "converted" "PyObject_CallFunction" [(.field (.field (.var "self") "connection") "text_factory"), (.str "y#"), (.var "text"), (.var "nbytes")]))))))) (.seq (.callAssign "blob" "sqlite3_column_blob" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "blob") (.int 0)) (.binop .eq (.call "sqlite3_errcode" [(.var "db")]) (.int 7))) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "nbytes" "sqlite3_column_bytes" [(.field (.field (.var "self") "statement") "st"), (.var "i")]) (.callAssign "converted" "PyBytes_FromStringAndSize" [(.var "blob"), (.var "nbytes")])))))))))) (.seq (.ifElse (.unop .not (.var "converted")) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "row"), (.var "i"), (.var "converted")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.ret (.var "row")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "row")])) (.ret (.int 0)))))))))) }

def c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "sqlite3_data_count" [(fieldVal s_1.2 (s_1.2.fields o_self "statement") "st")] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [s_2.1] s_3.2; (((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "sqlite3_data_count" [(fieldVal s_1.2 (s_1.2.fields o_self "statement") "st")] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (s_5.1).truthy = true → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_4.1)))

theorem c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_thm : c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_spec := by unfold c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_spec c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:554-636` (`bind_param`). -/
def c_Modules__sqlite_cursor_c_bind_param_L554_fn : CFunc :=
  { name := "bind_param"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 554
    lineEnd := 636
    params := ["state", "self", "pos", "parameter"]
    body := (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .eq (.var "parameter") (.unop .addr (.opaque "Py_None" []))) (.callAssign "rc" "sqlite3_bind_null" [(.field (.var "self") "st"), (.var "pos")]) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "parameter"), (.unop .addr (.var "PyLong_Type"))]) (.assignLocal "paramtype" (.int 0)) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "parameter"), (.unop .addr (.var "PyFloat_Type"))]) (.assignLocal "paramtype" (.int 1)) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "parameter"), (.unop .addr (.var "PyUnicode_Type"))]) (.assignLocal "paramtype" (.int 2)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "parameter")]), (.binop .shl (.int 1) (.int 24))]) (.assignLocal "paramtype" (.int 0)) (.ifElse (.call "PyObject_TypeCheck" [(.var "parameter"), (.unop .addr (.var "PyFloat_Type"))]) (.assignLocal "paramtype" (.int 1)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "parameter")]), (.binop .shl (.int 1) (.int 28))]) (.assignLocal "paramtype" (.int 2)) (.ifElse (.call "PyObject_CheckBuffer" [(.var "parameter")]) (.assignLocal "paramtype" (.int 3)) (.assignLocal "paramtype" (.int 4))))))))) (.seq (.switch (.var "paramtype") [(0, (.seq (.callAssign "value" "_pysqlite_long_as_int64" [(.var "parameter")]) (.assignLocal "rc" (.ite (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.int 1) (.call "sqlite3_bind_int64" [(.field (.var "self") "st"), (.var "pos"), (.var "value")]))))), (1, (.seq (.callAssign "value" "PyFloat_AsDouble" [(.var "parameter")]) (.assignLocal "rc" (.ite (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.int 1) (.call "sqlite3_bind_double" [(.field (.var "self") "st"), (.var "pos"), (.var "value")]))))), (2, (.seq (.callAssign "string" "PyUnicode_AsUTF8AndSize" [(.var "parameter"), (.unop .addr (.var "buflen"))]) (.seq (.ifElse (.binop .eq (.var "string") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .gt (.var "buflen") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "string longer than INT_MAX bytes")])) (.ret (.int 1))) .nop) (.callAssign "rc" "sqlite3_bind_text" [(.field (.var "self") "st"), (.var "pos"), (.var "string"), (.var "buflen"), (.unop .neg (.int 1))]))))), (3, (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "parameter"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "view") "len") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "BLOB longer than INT_MAX bytes")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.int 1)))) .nop) (.seq (.callAssign "rc" "sqlite3_bind_blob" [(.field (.var "self") "st"), (.var "pos"), (.field (.var "view") "buf"), (.field (.var "view") "len"), (.unop .neg (.int 1))]) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])))))), (4, (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ProgrammingError"), (.str "Error binding parameter %d: type '%s' is not supported"), (.var "pos"), (.field (.call "_Py_TYPE_impl" [(.var "parameter")]) "tp_name")])) (.assignLocal "rc" (.int 1))))] .nop) (.ret (.var "rc")))))) }

def c_Modules__sqlite_cursor_c_bind_param_L554_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_self : Nat) (a_pos : CVal) (a_parameter : CVal),
    (let s_1 := defaultCEnv "sqlite3_bind_null" [(h.fields o_self "st"), a_pos] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_parameter, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_parameter, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_parameter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (s_2.1).truthy = true → 0 = 2 → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_bind_param_L554_fn [(CVal.ptr o_state), (CVal.ptr o_self), a_pos, a_parameter] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "sqlite3_bind_null" [(h.fields o_self "st"), a_pos] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_parameter, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [a_parameter, (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .eq a_parameter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (s_2.1).truthy = true → 0 = 3 → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_bind_param_L554_fn [(CVal.ptr o_state), (CVal.ptr o_self), a_pos, a_parameter] h = (CVal.int 1))))

theorem c_Modules__sqlite_cursor_c_bind_param_L554_thm : c_Modules__sqlite_cursor_c_bind_param_L554_spec := by unfold c_Modules__sqlite_cursor_c_bind_param_L554_spec c_Modules__sqlite_cursor_c_bind_param_L554_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:1070-1135` (`pysqlite_cursor_executescript_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_fn (fuel : Nat) : CFunc :=
  { name := "pysqlite_cursor_executescript_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1070
    lineEnd := 1135
    params := ["self", "sql_script"]
    body := (.seq (.ifElse (.unop .not (.call "check_cursor" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "sql_len" "strlen" [(.var "sql_script")]) (.seq (.callAssign "max_length" "sqlite3_limit" [(.field (.field (.var "self") "connection") "db"), (.int 1), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .gt (.var "sql_len") (.var "max_length")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.field (.var "self") "connection") "DataError"), (.str "query string is too large")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "db" (.field (.field (.var "self") "connection") "db")) (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.var "self") "connection") "autocommit") (.int (-1))) (.unop .not (.call "sqlite3_get_autocommit" [(.var "db")]))) (.seq (.assignLocal "rc" (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_exec" [(.var "db"), (.str "COMMIT"), (.int 0), (.int 0), (.int 0)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ifElse (.binop .ne (.var "rc") (.int 0)) .nop .nop))) .nop) (.seq (.whileLoop fuel (.int 1) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_prepare_v2" [(.var "db"), (.var "sql_script"), (.binop .add (.var "sql_len") (.int 1)), (.unop .addr (.var "stmt")), (.unop .addr (.var "tail"))]) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.seq (.seq (.callAssign "rc" "sqlite3_step" [(.var "stmt")]) (.whileLoop fuel (.binop .eq (.var "rc") (.int 100)) (.callAssign "rc" "sqlite3_step" [(.var "stmt")]))) (.callAssign "rc" "sqlite3_finalize" [(.var "stmt")])) .nop) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "tail")) (.int 0)) .nop .nop) (.seq (.assignLocal "sql_len" (.binop .sub (.var "sql_len") (.binop .sub (.var "tail") (.var "sql_script")))) (.assignLocal "sql_script" (.var "tail"))))))) (.seq (.ret (.call "_Py_NewRef" [(.var "self")])) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.field (.var "self") "connection") "state"), (.var "db")])) (.ret (.int 0))))))))))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_sql_script : CVal),
    (let s_1 := defaultCEnv "check_cursor" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_fn (fuel + 2)) [(CVal.ptr o_self), a_sql_script] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_cursor" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "strlen" [a_sql_script] s_1.2; let s_3 := defaultCEnv "sqlite3_limit" [(fieldVal s_2.2 (s_2.2.fields o_self "connection") "db"), (CVal.int 1), (evalUnOp .neg (CVal.int 1))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt s_2.1 s_3.1)).truthy = true → ((callCFuncHeap (c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_fn (fuel + 2)) [(CVal.ptr o_self), a_sql_script] h).exc.isSome = true ∧ callCFuncRet (c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_fn (fuel + 2)) [(CVal.ptr o_self), a_sql_script] h = (CVal.int 0))))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:1326-1359` (`pysqlite_cursor_close_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_fn : CFunc :=
  { name := "pysqlite_cursor_close_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1326
    lineEnd := 1359
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "check_cursor_locked" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "connection")) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "self")]) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.var "tp")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "Base Cursor.__init__ not called.")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.field (.var "self") "connection")])) (.unop .not (.call "pysqlite_check_connection" [(.field (.var "self") "connection")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "self") "statement") (.seq (.callAssign "rc" "stmt_reset" [(.field (.var "self") "statement")]) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "statement"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "cursor_cannot_reset_stmt_error" [(.var "self"), (.int 0)])) (.ret (.int 0))) .nop))) .nop) (.seq (.assignField (.var "self") "closed" (.int 1)) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "check_cursor_locked" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_cursor_locked" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "connection"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/microprotocols.c:74-143` (`pysqlite_microprotocols_adapt`). -/
def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_fn : CFunc :=
  { name := "pysqlite_microprotocols_adapt"
    pyFile := "Modules/_sqlite/microprotocols.c"
    lineStart := 74
    lineEnd := 143
    params := ["state", "obj", "proto", "alt"]
    body := (.seq (.callAssign "key" "PyTuple_Pack" [(.int 2), (.call "__cwp_Py_TYPE" [(.var "obj")]), (.var "proto")]) (.seq (.ifElse (.unop .not (.var "key")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "state") "psyco_adapters"), (.var "key"), (.unop .addr (.var "adapter"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.ifElse (.var "adapter") (.seq (.callAssign "adapted" "PyObject_CallOneArg" [(.var "adapter"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "adapter")])) (.ret (.var "adapted")))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "proto"), (.field (.var "state") "str___adapt__"), (.unop .addr (.var "adapter"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "adapter") (.seq (.callAssign "adapted" "PyObject_CallOneArg" [(.var "adapter"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "adapter")])) (.ifElse (.binop .eq (.var "adapted") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "adapted")])) (.ifElse (.binop .or (.var "adapted") (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]))) (.ret (.var "adapted")) (.exprStmt (.call "PyErr_Clear" [])))))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "obj"), (.field (.var "state") "str___conform__"), (.unop .addr (.var "adapter"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "adapter") (.seq (.callAssign "adapted" "PyObject_CallOneArg" [(.var "adapter"), (.var "proto")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "adapter")])) (.ifElse (.binop .eq (.var "adapted") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "adapted")])) (.ifElse (.binop .or (.var "adapted") (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]))) (.ret (.var "adapted")) (.exprStmt (.call "PyErr_Clear" [])))))) .nop) (.seq (.ifElse (.var "alt") (.ret (.call "__cwp_Py_NewRef" [(.var "alt")])) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "can't adapt")])) (.ret (.int 0))))))))))))) }

def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_obj : Nat) (a_proto : CVal) (o_alt : Nat),
    (let s_1 := defaultCEnv "PyTuple_Pack" [(CVal.int 2), (h.fields o_obj "__type__"), a_proto] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_fn [(CVal.ptr o_state), (CVal.ptr o_obj), a_proto, (CVal.ptr o_alt)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_Pack" [(CVal.int 2), (h.fields o_obj "__type__"), a_proto] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_state "psyco_adapters"), s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_fn [(CVal.ptr o_state), (CVal.ptr o_obj), a_proto, (CVal.ptr o_alt)] h = (CVal.int 0))))

theorem c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_thm : c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_spec := by unfold c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_spec c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:443-542` (`add_integer_constants`). -/
def c_Modules__sqlite_module_c_add_integer_constants_L443_fn : CFunc :=
  { name := "add_integer_constants"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 443
    lineEnd := 542
    params := ["module"]
    body := (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "PARSE_DECLTYPES"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "PARSE_COLNAMES"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DENY"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_IGNORE"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_INDEX"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TABLE"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TEMP_INDEX"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TEMP_TABLE"), (.int 4)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TEMP_TRIGGER"), (.int 5)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TEMP_VIEW"), (.int 6)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_TRIGGER"), (.int 7)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_VIEW"), (.int 8)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DELETE"), (.int 9)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_INDEX"), (.int 10)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TABLE"), (.int 11)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TEMP_INDEX"), (.int 12)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TEMP_TABLE"), (.int 13)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TEMP_TRIGGER"), (.int 14)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TEMP_VIEW"), (.int 15)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_TRIGGER"), (.int 16)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_VIEW"), (.int 17)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_INSERT"), (.int 18)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_PRAGMA"), (.int 19)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_READ"), (.int 20)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_SELECT"), (.int 21)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_TRANSACTION"), (.int 22)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_UPDATE"), (.int 23)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_ATTACH"), (.int 24)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DETACH"), (.int 25)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_ALTER_TABLE"), (.int 26)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_REINDEX"), (.int 27)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_ANALYZE"), (.int 28)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_CREATE_VTABLE"), (.int 29)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DROP_VTABLE"), (.int 30)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_FUNCTION"), (.int 31)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_SAVEPOINT"), (.int 32)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_RECURSIVE"), (.int 33)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_LENGTH"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_SQL_LENGTH"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_COLUMN"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_EXPR_DEPTH"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_COMPOUND_SELECT"), (.int 4)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_VDBE_OP"), (.int 5)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_FUNCTION_ARG"), (.int 6)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_ATTACHED"), (.int 7)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_LIKE_PATTERN_LENGTH"), (.int 8)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_VARIABLE_NUMBER"), (.int 9)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_TRIGGER_DEPTH"), (.int 10)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_LIMIT_WORKER_THREADS"), (.int 11)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_FKEY"), (.int 1002)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_TRIGGER"), (.int 1003)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_FTS3_TOKENIZER"), (.int 1004)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_LOAD_EXTENSION"), (.int 1005)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_NO_CKPT_ON_CLOSE"), (.int 1006)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_QPSG"), (.int 1007)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_TRIGGER_EQP"), (.int 1008)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_RESET_DATABASE"), (.int 1009)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_DEFENSIVE"), (.int 1010)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_WRITABLE_SCHEMA"), (.int 1011)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_DQS_DDL"), (.int 1014)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_DQS_DML"), (.int 1013)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_LEGACY_ALTER_TABLE"), (.int 1012)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_ENABLE_VIEW"), (.int 1015)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_LEGACY_FILE_FORMAT"), (.int 1016)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "SQLITE_DBCONFIG_TRUSTED_SCHEMA"), (.int 1017)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) }

def c_Modules__sqlite_module_c_add_integer_constants_L443_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (CVal.str "PARSE_DECLTYPES"), (CVal.int 1)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_add_integer_constants_L443_fn [a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (CVal.str "PARSE_DECLTYPES"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyModule_AddIntConstant" [a_module, (CVal.str "PARSE_COLNAMES"), (CVal.int 2)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_add_integer_constants_L443_fn [a_module] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__sqlite_module_c_add_integer_constants_L443_thm : c_Modules__sqlite_module_c_add_integer_constants_L443_spec := by unfold c_Modules__sqlite_module_c_add_integer_constants_L443_spec c_Modules__sqlite_module_c_add_integer_constants_L443_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/row.c:110-135` (`equal_ignore_case`). -/
def c_Modules__sqlite_row_c_equal_ignore_case_L110_fn (fuel : Nat) : CFunc :=
  { name := "equal_ignore_case"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 110
    lineEnd := 135
    params := ["left", "right"]
    body := (.seq (.callAssign "eq" "PyObject_RichCompareBool" [(.var "left"), (.var "right"), (.int 2)]) (.seq (.ifElse (.var "eq") (.ret (.var "eq")) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "left")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "right")]), (.binop .shl (.int 1) (.int 28))]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "PyUnicode_IS_ASCII" [(.var "left")])) (.unop .not (.call "PyUnicode_IS_ASCII" [(.var "right")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "left")]) (.seq (.ifElse (.binop .ne (.call "PyUnicode_GET_LENGTH" [(.var "right")]) (.var "len")) (.ret (.int 0)) .nop) (.seq (.callAssign "p1" "_PyUnicode_DATA" [(.var "left")]) (.seq (.callAssign "p2" "_PyUnicode_DATA" [(.var "right")]) (.seq (.seq .nop (.whileLoop fuel (.var "len") (.seq (.ifElse (.binop .ne (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p1")) (.int 255))) (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p2")) (.int 255)))) (.ret (.int 0)) .nop) (.exprStmt (.binop .add (.var "p2") (.int 1)))))) (.ret (.int 1))))))))))) }

def c_Modules__sqlite_row_c_equal_ignore_case_L110_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_left : CVal) (a_right : CVal),
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [a_left, a_right, (CVal.int 2)] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules__sqlite_row_c_equal_ignore_case_L110_fn (fuel + 2)) [a_left, a_right] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [a_left, a_right, (CVal.int 2)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_left] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_right] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; ((s_1.1).truthy = false → ((evalBinOp .or (evalUnOp .not s_3.1) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet (c_Modules__sqlite_row_c_equal_ignore_case_L110_fn (fuel + 2)) [a_left, a_right] h = (CVal.int 0))))

theorem c_Modules__sqlite_row_c_equal_ignore_case_L110_thm : c_Modules__sqlite_row_c_equal_ignore_case_L110_spec := by unfold c_Modules__sqlite_row_c_equal_ignore_case_L110_spec c_Modules__sqlite_row_c_equal_ignore_case_L110_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-StopAllThreads-L1056"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_StopAllThreads"]
    statement := "_Py_RemoteDebug_StopAllThreads satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_remote_debugging/threads.c:1056-1061"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_StopAllThreads_L1056_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-read-impl-L192"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_read_impl"]
    statement := "blob_read_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:192-218"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_read_impl_L192_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_read_impl_L192_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-seek-impl-L290"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_seek_impl"]
    statement := "blob_seek_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_sqlite/blob.c:290-331"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_seek_impl_L290_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_seek_impl_L290_thm },
  { id := "c-wp-Modules-sqlite-blob-c-ass-subscript-index-L503"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["ass_subscript_index"]
    statement := "ass_subscript_index satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:503-533"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_ass_subscript_index_L503_spec
    thm := some ``c_Modules__sqlite_blob_c_ass_subscript_index_L503_thm },
  { id := "c-wp-Modules-sqlite-blob-c-ass-subscript-slice-L536"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["ass_subscript_slice"]
    statement := "ass_subscript_slice satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sqlite/blob.c:536-604"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_ass_subscript_slice_L536_spec
    thm := some ``c_Modules__sqlite_blob_c_ass_subscript_slice_L536_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-init-impl-L234"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_init_impl"]
    statement := "pysqlite_connection_init_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:234-345"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_init_impl_L234_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-cursor-impl-L533"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_cursor_impl"]
    statement := "pysqlite_connection_cursor_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:533-563"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_cursor_impl_L533_thm },
  { id := "c-wp-Modules-sqlite-connection-c-blobopen-impl-L626"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["blobopen_impl"]
    statement := "blobopen_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:626-678"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_blobopen_impl_L626_spec
    thm := some ``c_Modules__sqlite_connection_c_blobopen_impl_L626_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-commit-impl-L745"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_commit_impl"]
    statement := "pysqlite_connection_commit_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:745-768"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_commit_impl_L745_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-rollback-impl-L779"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_rollback_impl"]
    statement := "pysqlite_connection_rollback_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:779-802"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_rollback_impl_L779_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-set-result-L805"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["_pysqlite_set_result"]
    statement := "_pysqlite_set_result satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:805-854"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c__pysqlite_set_result_L805_spec
    thm := some ``c_Modules__sqlite_connection_c__pysqlite_set_result_L805_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-build-py-params-L857"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["_pysqlite_build_py_params"]
    statement := "_pysqlite_build_py_params satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/_sqlite/connection.c:857-922"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_spec
    thm := some ``c_Modules__sqlite_connection_c__pysqlite_build_py_params_L857_thm },
  { id := "c-wp-Modules-sqlite-connection-c-final-callback-L1043"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["final_callback"]
    statement := "final_callback satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_sqlite/connection.c:1043-1096"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_final_callback_L1043_spec
    thm := some ``c_Modules__sqlite_connection_c_final_callback_L1043_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-create-function-impl-L1204"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_create_function_impl"]
    statement := "pysqlite_connection_create_function_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1204-1239"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_create_function_impl_L1204_thm },
  { id := "c-wp-Modules-sqlite-connection-c-create-window-function-impl-L1351"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["create_window_function_impl"]
    statement := "create_window_function_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1351-1396"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_create_window_function_impl_L1351_spec
    thm := some ``c_Modules__sqlite_connection_c_create_window_function_impl_L1351_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-create-aggregate-impl-L1412"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_create_aggregate_impl"]
    statement := "pysqlite_connection_create_aggregate_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1412-1442"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_create_aggregate_impl_L1412_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-set-authorizer-impl-L1578"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_set_authorizer_impl"]
    statement := "pysqlite_connection_set_authorizer_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1578-1607"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_set_authorizer_impl_L1578_thm },
  { id := "c-wp-Modules-sqlite-connection-c-collation-callback-L1978"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["collation_callback"]
    statement := "collation_callback satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:1978-2033"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_collation_callback_L1978_spec
    thm := some ``c_Modules__sqlite_connection_c_collation_callback_L1978_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-backup-impl-L2117"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_backup_impl"]
    statement := "pysqlite_connection_backup_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sqlite/connection.c:2117-2200"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_backup_impl_L2117_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-create-collation-impl-L2214"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_create_collation_impl"]
    statement := "pysqlite_connection_create_collation_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2214-2258"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_create_collation_impl_L2214_thm },
  { id := "c-wp-Modules-sqlite-connection-c-deserialize-impl-L2333"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["deserialize_impl"]
    statement := "deserialize_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2333-2376"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_deserialize_impl_L2333_spec
    thm := some ``c_Modules__sqlite_connection_c_deserialize_impl_L2333_thm },
  { id := "c-wp-Modules-sqlite-connection-c-set-autocommit-L2626"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["set_autocommit"]
    statement := "set_autocommit satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/connection.c:2626-2655"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_set_autocommit_L2626_spec
    thm := some ``c_Modules__sqlite_connection_c_set_autocommit_L2626_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-init-impl-L111"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_init_impl"]
    statement := "pysqlite_cursor_init_impl satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_sqlite/cursor.c:111-144"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_init_impl_L111_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-fetch-one-row-L344"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["_pysqlite_fetch_one_row"]
    statement := "_pysqlite_fetch_one_row satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sqlite/cursor.c:344-473"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_spec
    thm := some ``c_Modules__sqlite_cursor_c__pysqlite_fetch_one_row_L344_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-bind-param-L554"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["bind_param"]
    statement := "bind_param satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/cursor.c:554-636"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_bind_param_L554_spec
    thm := some ``c_Modules__sqlite_cursor_c_bind_param_L554_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-executescript-impl-L1070"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_executescript_impl"]
    statement := "pysqlite_cursor_executescript_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sqlite/cursor.c:1070-1135"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_executescript_impl_L1070_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-close-impl-L1326"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_close_impl"]
    statement := "pysqlite_cursor_close_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:1326-1359"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_close_impl_L1326_thm },
  { id := "c-wp-Modules-sqlite-microprotocols-c-pysqlite-microprotocols-adapt-L74"
    pyFile := "Modules/_sqlite/microprotocols.c"
    pyFns := ["pysqlite_microprotocols_adapt"]
    statement := "pysqlite_microprotocols_adapt satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/microprotocols.c:74-143"
    status := .proven
    prop := ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_spec
    thm := some ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_adapt_L74_thm },
  { id := "c-wp-Modules-sqlite-module-c-add-integer-constants-L443"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["add_integer_constants"]
    statement := "add_integer_constants satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/module.c:443-542"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_add_integer_constants_L443_spec
    thm := some ``c_Modules__sqlite_module_c_add_integer_constants_L443_thm },
  { id := "c-wp-Modules-sqlite-row-c-equal-ignore-case-L110"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["equal_ignore_case"]
    statement := "equal_ignore_case satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_sqlite/row.c:110-135"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_equal_ignore_case_L110_spec
    thm := some ``c_Modules__sqlite_row_c_equal_ignore_case_L110_thm }
]

end PyLean.CWP.CWave29l
