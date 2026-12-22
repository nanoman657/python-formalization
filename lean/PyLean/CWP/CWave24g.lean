import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_sqlite/connection.c:182-200` (`connection_exec_stmt`). -/
def c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn : CFunc :=
  { name := "connection_exec_stmt"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 182
    lineEnd := 200
    params := ["self", "sql"]
    body := (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.assignLocal "len" (.binop .add (.call "strlen" [(.var "sql")]) (.int 1))) (.seq (.callAssign "rc" "sqlite3_prepare_v2" [(.field (.var "self") "db"), (.var "sql"), (.var "len"), (.unop .addr (.var "stmt")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.seq (.exprStmt (.call "sqlite3_step" [(.var "stmt")])) (.callAssign "rc" "sqlite3_finalize" [(.var "stmt")])) .nop) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Modules__sqlite_connection_c_connection_exec_stmt_L182_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_sql : CVal),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strlen" [a_sql] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), a_sql, (evalBinOp .add s_2.1 (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "sqlite3_step" [CVal.null] s_3.2; let s_5 := defaultCEnv "sqlite3_finalize" [CVal.null] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn [(CVal.ptr o_self), a_sql] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strlen" [a_sql] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), a_sql, (evalBinOp .add s_2.1 (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "sqlite3_step" [CVal.null] s_3.2; let s_5 := defaultCEnv "sqlite3_finalize" [CVal.null] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn [(CVal.ptr o_self), a_sql] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strlen" [a_sql] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), a_sql, (evalBinOp .add s_2.1 (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn [(CVal.ptr o_self), a_sql] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strlen" [a_sql] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), a_sql, (evalBinOp .add s_2.1 (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn [(CVal.ptr o_self), a_sql] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_connection_exec_stmt_L182_thm : c_Modules__sqlite_connection_c_connection_exec_stmt_L182_spec := by unfold c_Modules__sqlite_connection_c_connection_exec_stmt_L182_spec c_Modules__sqlite_connection_c_connection_exec_stmt_L182_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:400-406` (`clear_callback_context`). -/
def c_Modules__sqlite_connection_c_clear_callback_context_L400_fn : CFunc :=
  { name := "clear_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 400
    lineEnd := 406
    params := ["ctx"]
    body := (.ifElse (.binop .ne (.var "ctx") (.int 0)) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "ctx") "callable"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "ctx") "module"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) }

def c_Modules__sqlite_connection_c_clear_callback_context_L400_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable")))] h; let s_2 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_ctx "module")))] s_1.2; (((evalBinOp .ne (CVal.ptr o_ctx) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_ctx "module"))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable")))] h; (((evalBinOp .ne (CVal.ptr o_ctx) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable"))) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_ctx "module"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "module")))] h; (((evalBinOp .ne (CVal.ptr o_ctx) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "module"))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h).exc = (s_1.2).exc))) ∧
    (((evalBinOp .ne (CVal.ptr o_ctx) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "callable"))) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (h.fields o_ctx "module"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h) = h)) ∧
    (((evalBinOp .ne (CVal.ptr o_ctx) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_clear_callback_context_L400_fn [(CVal.ptr o_ctx)] h) = h))

theorem c_Modules__sqlite_connection_c_clear_callback_context_L400_thm : c_Modules__sqlite_connection_c_clear_callback_context_L400_spec := by unfold c_Modules__sqlite_connection_c_clear_callback_context_L400_spec c_Modules__sqlite_connection_c_clear_callback_context_L400_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:573-583` (`connection_set_row_factory`). -/
def c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn : CFunc :=
  { name := "connection_set_row_factory"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 573
    lineEnd := 583
    params := ["op", "value", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "cannot delete row_factory attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "row_factory"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0))))) }

def c_Modules__sqlite_connection_c_connection_set_row_factory_L573_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_value : CVal) (a_closure : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn [(CVal.ptr o_op), a_value, a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn [(CVal.ptr o_op), a_value, a_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn [(CVal.ptr o_op), a_value, a_closure] h = (CVal.int 0)))

theorem c_Modules__sqlite_connection_c_connection_set_row_factory_L573_thm : c_Modules__sqlite_connection_c_connection_set_row_factory_L573_spec := by unfold c_Modules__sqlite_connection_c_connection_set_row_factory_L573_spec c_Modules__sqlite_connection_c_connection_set_row_factory_L573_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:593-603` (`connection_set_text_factory`). -/
def c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn : CFunc :=
  { name := "connection_set_text_factory"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 593
    lineEnd := 603
    params := ["op", "value", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "cannot delete text_factory attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "text_factory"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0))))) }

def c_Modules__sqlite_connection_c_connection_set_text_factory_L593_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_value : CVal) (a_closure : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn [(CVal.ptr o_op), a_value, a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn [(CVal.ptr o_op), a_value, a_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn [(CVal.ptr o_op), a_value, a_closure] h = (CVal.int 0)))

theorem c_Modules__sqlite_connection_c_connection_set_text_factory_L593_thm : c_Modules__sqlite_connection_c_connection_set_text_factory_L593_spec := by unfold c_Modules__sqlite_connection_c_connection_set_text_factory_L593_spec c_Modules__sqlite_connection_c_connection_set_text_factory_L593_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:689-711` (`pysqlite_connection_close_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn : CFunc :=
  { name := "pysqlite_connection_close_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 689
    lineEnd := 711
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "initialized")) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "self")]) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.var "tp")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "Base Connection.__init__ not called.")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "pysqlite_close_all_blobs" [(.var "self")])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "statement_cache"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.ifElse (.binop .lt (.call "connection_close" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "initialized"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_close_all_blobs" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache")))] s_2.2; let s_4 := defaultCEnv "connection_close" [(CVal.ptr o_self)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "initialized"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache"))) (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_close_all_blobs" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache")))] s_2.2; let s_4 := defaultCEnv "connection_close" [(CVal.ptr o_self)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "initialized"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache"))) (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_close_all_blobs" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "connection_close" [(CVal.ptr o_self)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "initialized"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache"))) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_close_all_blobs" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "connection_close" [(CVal.ptr o_self)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "initialized"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "statement_cache"))) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_thm : c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_spec c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:957-984` (`func_callback`). -/
def c_Modules__sqlite_connection_c_func_callback_L957_fn : CFunc :=
  { name := "func_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 957
    lineEnd := 984
    params := ["context", "argc", "argv"]
    body := (.seq (.callAssign "threadstate" "PyGILState_Ensure" []) (.seq (.assignLocal "py_retval" (.int 0)) (.seq (.callAssign "args" "_pysqlite_build_py_params" [(.var "context"), (.var "argc"), (.var "argv")]) (.seq (.ifElse (.var "args") (.seq (.callAssign "ctx" "sqlite3_user_data" [(.var "context")]) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.callAssign "py_retval" "PyObject_CallObject" [(.field (.var "ctx") "callable"), (.var "args")]) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.exprStmt (.call "Py_DECREF" [(.var "args")])))))) .nop) (.seq (.assignLocal "ok" (.int 0)) (.seq (.ifElse (.var "py_retval") (.seq (.assignLocal "ok" (.binop .eq (.call "_pysqlite_set_result" [(.var "context"), (.var "py_retval")]) (.int 0))) (.exprStmt (.call "Py_DECREF" [(.var "py_retval")]))) .nop) (.seq (.ifElse (.unop .not (.var "ok")) (.exprStmt (.call "set_sqlite_error" [(.var "context"), (.str "user-defined function raised exception")])) .nop) (.exprStmt (.call "PyGILState_Release" [(.var "threadstate")]))))))))) }

def c_Modules__sqlite_connection_c_func_callback_L957_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_argc : CVal) (a_argv : CVal),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "_pysqlite_build_py_params" [a_context, a_argc, a_argv] s_1.2; let s_3 := defaultCEnv "sqlite3_user_data" [a_context] s_2.2; let s_4 := defaultCEnv "incref_callback_context" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_CallObject" [(fieldVal s_4.2 s_3.1 "callable"), s_2.1] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_3.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_2.1] s_6.2; let s_8 := defaultCEnv "_pysqlite_set_result" [a_context, s_5.1] s_7.2; let s_9 := defaultCEnv "Py_DECREF" [s_5.1] s_8.2; let s_10 := defaultCEnv "set_sqlite_error" [a_context, (CVal.str "user-defined function raised exception")] s_9.2; let s_11 := defaultCEnv "PyGILState_Release" [s_1.1] s_10.2; ((s_2.1).truthy = true → (s_5.1).truthy = true → ((evalUnOp .not (evalBinOp .eq s_8.1 (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).fields = (s_11.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).exc = (s_11.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "_pysqlite_build_py_params" [a_context, a_argc, a_argv] s_1.2; let s_3 := defaultCEnv "sqlite3_user_data" [a_context] s_2.2; let s_4 := defaultCEnv "incref_callback_context" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_CallObject" [(fieldVal s_4.2 s_3.1 "callable"), s_2.1] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_3.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_2.1] s_6.2; let s_8 := defaultCEnv "_pysqlite_set_result" [a_context, s_5.1] s_7.2; let s_9 := defaultCEnv "Py_DECREF" [s_5.1] s_8.2; let s_10 := defaultCEnv "PyGILState_Release" [s_1.1] s_9.2; ((s_2.1).truthy = true → (s_5.1).truthy = true → ((evalUnOp .not (evalBinOp .eq s_8.1 (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).fields = (s_10.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).exc = (s_10.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "_pysqlite_build_py_params" [a_context, a_argc, a_argv] s_1.2; let s_3 := defaultCEnv "sqlite3_user_data" [a_context] s_2.2; let s_4 := defaultCEnv "incref_callback_context" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_CallObject" [(fieldVal s_4.2 s_3.1 "callable"), s_2.1] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_3.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_2.1] s_6.2; let s_8 := defaultCEnv "set_sqlite_error" [a_context, (CVal.str "user-defined function raised exception")] s_7.2; let s_9 := defaultCEnv "PyGILState_Release" [s_1.1] s_8.2; ((s_2.1).truthy = true → (s_5.1).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "_pysqlite_build_py_params" [a_context, a_argc, a_argv] s_1.2; let s_3 := defaultCEnv "set_sqlite_error" [a_context, (CVal.str "user-defined function raised exception")] s_2.2; let s_4 := defaultCEnv "PyGILState_Release" [s_1.1] s_3.2; ((s_2.1).truthy = false → ((CVal.int 0)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_func_callback_L957_fn [a_context, a_argc, a_argv] h).exc = (s_4.2).exc)))

theorem c_Modules__sqlite_connection_c_func_callback_L957_thm : c_Modules__sqlite_connection_c_func_callback_L957_spec := by unfold c_Modules__sqlite_connection_c_func_callback_L957_spec c_Modules__sqlite_connection_c_func_callback_L957_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1105-1119` (`create_callback_context`). -/
def c_Modules__sqlite_connection_c_create_callback_context_L1105_fn : CFunc :=
  { name := "create_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1105
    lineEnd := 1119
    params := ["cls", "callable"]
    body := (.seq (.callAssign "ctx" "PyMem_Malloc" [(.opaque "sizeof_callback_context" [])]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "module" "PyType_GetModule" [(.var "cls")]) (.seq (.assignField (.var "ctx") "refcount" (.int 1)) (.seq (.assignField (.var "ctx") "callable" (.call "_Py_NewRef" [(.var "callable")])) (.seq (.assignField (.var "ctx") "module" (.call "_Py_NewRef" [(.var "module")])) (.seq (.assignField (.var "ctx") "state" (.call "pysqlite_get_state" [(.var "module")])) (.ret (.var "ctx"))))))))) }

def c_Modules__sqlite_connection_c_create_callback_context_L1105_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_callback_context" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_create_callback_context_L1105_fn [a_cls, a_callable] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_create_callback_context_L1105_fn [a_cls, a_callable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_callback_context" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_create_callback_context_L1105_fn [a_cls, a_callable] h = s_1.1)))

theorem c_Modules__sqlite_connection_c_create_callback_context_L1105_thm : c_Modules__sqlite_connection_c_create_callback_context_L1105_spec := by unfold c_Modules__sqlite_connection_c_create_callback_context_L1105_spec c_Modules__sqlite_connection_c_create_callback_context_L1105_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1299-1331` (`value_callback`). -/
def c_Modules__sqlite_connection_c_value_callback_L1299_fn : CFunc :=
  { name := "value_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1299
    lineEnd := 1331
    params := ["context"]
    body := (.seq (.callAssign "gilstate" "PyGILState_Ensure" []) (.seq (.callAssign "ctx" "sqlite3_user_data" [(.var "context")]) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.assignLocal "size" (.opaque "sizeof_PyObject__" [])) (.seq (.callAssign "cls" "sqlite3_aggregate_context" [(.var "context"), (.var "size")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.unop .deref (.var "cls")), (.field (.field (.var "ctx") "state") "str_value")]) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.callAssign "attr_err" "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")]) (.exprStmt (.call "set_sqlite_error" [(.var "context"), (.ite (.var "attr_err") (.str "user-defined aggregate's 'value' method not defined") (.str "user-defined aggregate's 'value' method raised error"))]))) (.seq (.callAssign "rc" "_pysqlite_set_result" [(.var "context"), (.var "res")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.exprStmt (.call "set_sqlite_error" [(.var "context"), (.str "unable to set result from user-defined aggregate's 'value' method")])) .nop)))) (.exprStmt (.call "PyGILState_Release" [(.var "gilstate")])))))))))))) }

def c_Modules__sqlite_connection_c_value_callback_L1299_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "sqlite3_user_data" [a_context] s_1.2; let s_3 := defaultCEnv "incref_callback_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "sqlite3_aggregate_context" [a_context, (CVal.opaque "sizeof_PyObject__" [])] s_3.2; let s_5 := defaultCEnv "PyObject_CallMethodNoArgs" [(evalUnOp .deref s_4.1), (fieldVal s_4.2 (fieldVal s_4.2 s_2.1 "state") "str_value")] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_2.1] s_5.2; let s_7 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_6.2; let s_8 := defaultCEnv "set_sqlite_error" [a_context, (if (s_7.1).truthy then ((CVal.str "user-defined aggregate's 'value' method not defined"), s_7.2) else ((CVal.str "user-defined aggregate's 'value' method raised error"), s_7.2)).1] (if (s_7.1).truthy then ((CVal.str "user-defined aggregate's 'value' method not defined"), s_7.2) else ((CVal.str "user-defined aggregate's 'value' method raised error"), s_7.2)).2; let s_9 := defaultCEnv "PyGILState_Release" [s_1.1] s_8.2; (((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "sqlite3_user_data" [a_context] s_1.2; let s_3 := defaultCEnv "incref_callback_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "sqlite3_aggregate_context" [a_context, (CVal.opaque "sizeof_PyObject__" [])] s_3.2; let s_5 := defaultCEnv "PyObject_CallMethodNoArgs" [(evalUnOp .deref s_4.1), (fieldVal s_4.2 (fieldVal s_4.2 s_2.1 "state") "str_value")] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_2.1] s_5.2; let s_7 := defaultCEnv "_pysqlite_set_result" [a_context, s_5.1] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [s_5.1] s_7.2; let s_9 := defaultCEnv "set_sqlite_error" [a_context, (CVal.str "unable to set result from user-defined aggregate's 'value' method")] s_8.2; let s_10 := defaultCEnv "PyGILState_Release" [s_1.1] s_9.2; (((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).fields = (s_10.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).exc = (s_10.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "sqlite3_user_data" [a_context] s_1.2; let s_3 := defaultCEnv "incref_callback_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "sqlite3_aggregate_context" [a_context, (CVal.opaque "sizeof_PyObject__" [])] s_3.2; let s_5 := defaultCEnv "PyObject_CallMethodNoArgs" [(evalUnOp .deref s_4.1), (fieldVal s_4.2 (fieldVal s_4.2 s_2.1 "state") "str_value")] s_4.2; let s_6 := defaultCEnv "decref_callback_context" [s_2.1] s_5.2; let s_7 := defaultCEnv "_pysqlite_set_result" [a_context, s_5.1] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [s_5.1] s_7.2; let s_9 := defaultCEnv "PyGILState_Release" [s_1.1] s_8.2; (((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_value_callback_L1299_fn [a_context] h).exc = (s_9.2).exc)))

theorem c_Modules__sqlite_connection_c_value_callback_L1299_thm : c_Modules__sqlite_connection_c_value_callback_L1299_spec := by unfold c_Modules__sqlite_connection_c_value_callback_L1299_spec c_Modules__sqlite_connection_c_value_callback_L1299_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1445-1481` (`authorizer_callback`). -/
def c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn : CFunc :=
  { name := "authorizer_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1445
    lineEnd := 1481
    params := ["ctx_vp", "action", "arg1", "arg2", "dbname", "access_attempt_source"]
    body := (.seq (.callAssign "gilstate" "PyGILState_Ensure" []) (.seq (.assignLocal "rc" (.int 1)) (.seq (.assignLocal "ctx" (.var "ctx_vp")) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.assignLocal "callable" (.field (.var "ctx") "callable")) (.seq (.callAssign "ret" "PyObject_CallFunction" [(.var "callable"), (.str "issss"), (.var "action"), (.var "arg1"), (.var "arg2"), (.var "dbname"), (.var "access_attempt_source")]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.seq (.exprStmt (.call "print_or_clear_traceback" [(.var "ctx")])) (.assignLocal "rc" (.int 1))) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "ret")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "rc" "PyLong_AsInt" [(.var "ret")]) (.ifElse (.binop .and (.binop .eq (.var "rc") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "print_or_clear_traceback" [(.var "ctx")])) (.assignLocal "rc" (.int 1))) .nop)) (.assignLocal "rc" (.int 1))) (.exprStmt (.call "Py_DECREF" [(.var "ret")])))) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.seq (.exprStmt (.call "PyGILState_Release" [(.var "gilstate")])) (.ret (.var "rc"))))))))))) }

def c_Modules__sqlite_connection_c_authorizer_callback_L1445_spec : Prop :=
  ∀ (h : CHeap) (o_ctx_vp : Nat) (a_action : CVal) (a_arg1 : CVal) (a_arg2 : CVal) (a_dbname : CVal) (a_access_attempt_source : CVal),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [(s_2.2.fields o_ctx_vp "callable"), (CVal.str "issss"), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn [(CVal.ptr o_ctx_vp), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [(s_2.2.fields o_ctx_vp "callable"), (CVal.str "issss"), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_4.2; let s_6 := defaultCEnv "PyLong_AsInt" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_Occurred" [] s_6.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1))) s_7.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn [(CVal.ptr o_ctx_vp), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [(s_2.2.fields o_ctx_vp "callable"), (CVal.str "issss"), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_4.2; let s_6 := defaultCEnv "PyLong_AsInt" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_Occurred" [] s_6.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1))) s_7.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn [(CVal.ptr o_ctx_vp), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [(s_2.2.fields o_ctx_vp "callable"), (CVal.str "issss"), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn [(CVal.ptr o_ctx_vp), a_action, a_arg1, a_arg2, a_dbname, a_access_attempt_source] h = (CVal.int 1))))

theorem c_Modules__sqlite_connection_c_authorizer_callback_L1445_thm : c_Modules__sqlite_connection_c_authorizer_callback_L1445_spec := by unfold c_Modules__sqlite_connection_c_authorizer_callback_L1445_spec c_Modules__sqlite_connection_c_authorizer_callback_L1445_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1484-1510` (`progress_callback`). -/
def c_Modules__sqlite_connection_c_progress_callback_L1484_fn : CFunc :=
  { name := "progress_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1484
    lineEnd := 1510
    params := ["ctx_vp"]
    body := (.seq (.callAssign "gilstate" "PyGILState_Ensure" []) (.seq (.assignLocal "ctx" (.var "ctx_vp")) (.seq (.exprStmt (.call "incref_callback_context" [(.var "ctx")])) (.seq (.callAssign "ret" "PyObject_CallNoArgs" [(.field (.var "ctx") "callable")]) (.seq (.ifElse (.unop .not (.var "ret")) (.assignLocal "rc" (.unop .neg (.int 1))) (.seq (.callAssign "rc" "PyObject_IsTrue" [(.var "ret")]) (.exprStmt (.call "Py_DECREF" [(.var "ret")])))) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.exprStmt (.call "print_or_clear_traceback" [(.var "ctx")])) .nop) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.seq (.exprStmt (.call "PyGILState_Release" [(.var "gilstate")])) (.ret (.var "rc")))))))))) }

def c_Modules__sqlite_connection_c_progress_callback_L1484_spec : Prop :=
  ∀ (h : CHeap) (o_ctx_vp : Nat),
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [(s_2.2.fields o_ctx_vp "callable")] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .lt (evalUnOp .neg (CVal.int 1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_progress_callback_L1484_fn [(CVal.ptr o_ctx_vp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [(s_2.2.fields o_ctx_vp "callable")] s_2.2; let s_4 := defaultCEnv "PyObject_IsTrue" [s_3.1] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_progress_callback_L1484_fn [(CVal.ptr o_ctx_vp)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyGILState_Ensure" [] h; let s_2 := defaultCEnv "incref_callback_context" [(CVal.ptr o_ctx_vp)] s_1.2; let s_3 := defaultCEnv "PyObject_CallNoArgs" [(s_2.2.fields o_ctx_vp "callable")] s_2.2; let s_4 := defaultCEnv "PyObject_IsTrue" [s_3.1] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_progress_callback_L1484_fn [(CVal.ptr o_ctx_vp)] h = s_4.1)))

theorem c_Modules__sqlite_connection_c_progress_callback_L1484_thm : c_Modules__sqlite_connection_c_progress_callback_L1484_spec := by unfold c_Modules__sqlite_connection_c_progress_callback_L1484_spec c_Modules__sqlite_connection_c_progress_callback_L1484_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1629-1652` (`pysqlite_connection_set_progress_handler_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn : CFunc :=
  { name := "pysqlite_connection_set_progress_handler_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1629
    lineEnd := 1652
    params := ["self", "cls", "callable", "n"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "callable") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "sqlite3_progress_handler" [(.field (.var "self") "db"), (.int 0), (.int 0), (.int 0)])) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "progress_ctx")), (.int 0)]))) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "callable")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "sqlite3_progress_handler" [(.field (.var "self") "db"), (.var "n"), (.var "progress_callback"), (.var "ctx")])) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "progress_ctx")), (.var "ctx")])))))) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_callable : CVal) (a_n : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn [(CVal.ptr o_self), a_cls, a_callable, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn [(CVal.ptr o_self), a_cls, a_callable, a_n] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "create_callback_context" [a_cls, a_callable] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn [(CVal.ptr o_self), a_cls, a_callable, a_n] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "create_callback_context" [a_cls, a_callable] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn [(CVal.ptr o_self), a_cls, a_callable, a_n] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_thm : c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_spec c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1666-1696` (`pysqlite_connection_set_trace_callback_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn : CFunc :=
  { name := "pysqlite_connection_set_trace_callback_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1666
    lineEnd := 1696
    params := ["self", "cls", "callable"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "callable") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "sqlite3_trace_v2" [(.field (.var "self") "db"), (.int 1), (.int 0), (.int 0)])) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "trace_ctx")), (.int 0)]))) (.seq (.callAssign "ctx" "create_callback_context" [(.var "cls"), (.var "callable")]) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "sqlite3_trace_v2" [(.field (.var "self") "db"), (.int 1), (.var "trace_callback"), (.var "ctx")])) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "trace_ctx")), (.var "ctx")])))))) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn [(CVal.ptr o_self), a_cls, a_callable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn [(CVal.ptr o_self), a_cls, a_callable] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "create_callback_context" [a_cls, a_callable] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn [(CVal.ptr o_self), a_cls, a_callable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "create_callback_context" [a_cls, a_callable] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq a_callable (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn [(CVal.ptr o_self), a_cls, a_callable] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_thm : c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_spec c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1825-1849` (`pysqlite_connection_set_isolation_level`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn : CFunc :=
  { name := "pysqlite_connection_set_isolation_level"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1825
    lineEnd := 1849
    params := ["op", "isolation_level", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "isolation_level") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "isolation_level") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignField (.var "self") "isolation_level" (.int 0)) (.seq (.callAssign "res" "pysqlite_connection_commit_impl" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))))) .nop) (.seq (.ifElse (.unop .not (.call "isolation_level_converter" [(.var "isolation_level"), (.unop .addr (.field (.var "self") "isolation_level"))])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_isolation_level : CVal) (a__unused_ignored : CVal),
    (((evalBinOp .eq a_isolation_level (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_commit_impl" [(CVal.ptr o_op)] (h.setField o_op "isolation_level" (CVal.int 0)); (((evalBinOp .eq a_isolation_level (CVal.int 0))).truthy = false → ((evalBinOp .eq a_isolation_level (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_commit_impl" [(CVal.ptr o_op)] (h.setField o_op "isolation_level" (CVal.int 0)); (((evalBinOp .eq a_isolation_level (CVal.int 0))).truthy = false → ((evalBinOp .eq a_isolation_level (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "isolation_level_converter" [a_isolation_level, (evalUnOp .addr (h.fields o_op "isolation_level"))] h; (((evalBinOp .eq a_isolation_level (CVal.int 0))).truthy = false → ((evalBinOp .eq a_isolation_level (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "isolation_level_converter" [a_isolation_level, (evalUnOp .addr (h.fields o_op "isolation_level"))] h; (((evalBinOp .eq a_isolation_level (CVal.int 0))).truthy = false → ((evalBinOp .eq a_isolation_level (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn [(CVal.ptr o_op), a_isolation_level, a__unused_ignored] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_thm : c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_spec c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1852-1874` (`pysqlite_connection_call`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn : CFunc :=
  { name := "pysqlite_connection_call"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1852
    lineEnd := 1874
    params := ["op", "args", "kwargs"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "sqlite3.Connection"), (.var "kwargs")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "sql"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "statement" "pysqlite_statement_create" [(.var "self"), (.var "sql")]) (.seq (.ifElse (.binop .eq (.var "statement") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "statement")))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [a_op] h; let s_2 := defaultCEnv "pysqlite_check_connection" [a_op] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn [a_op, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [a_op] h; let s_2 := defaultCEnv "pysqlite_check_connection" [a_op] s_1.2; let s_3 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "sqlite3.Connection"), a_kwargs] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) s_3.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn [a_op, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [a_op] h; let s_2 := defaultCEnv "pysqlite_check_connection" [a_op] s_1.2; let s_3 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "sqlite3.Connection"), a_kwargs] s_2.2; let s_4 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) s_3.1))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn [a_op, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [a_op] h; let s_2 := defaultCEnv "pysqlite_check_connection" [a_op] s_1.2; let s_3 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "sqlite3.Connection"), a_kwargs] s_2.2; let s_4 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "pysqlite_statement_create" [a_op, CVal.null] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) s_3.1))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn [a_op, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [a_op] h; let s_2 := defaultCEnv "pysqlite_check_connection" [a_op] s_1.2; let s_3 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "sqlite3.Connection"), a_kwargs] s_2.2; let s_4 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "pysqlite_statement_create" [a_op, CVal.null] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) s_3.1))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn [a_op, a_args, a_kwargs] h = s_5.1)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_thm : c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_spec c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1887-1907` (`pysqlite_connection_execute_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn : CFunc :=
  { name := "pysqlite_connection_execute_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1887
    lineEnd := 1907
    params := ["self", "sql", "parameters"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "cursor" "pysqlite_connection_cursor_impl" [(.var "self"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "cursor")) .nop .nop) (.seq (.callAssign "result" "_pysqlite_query_execute" [(.var "cursor"), (.int 0), (.var "sql"), (.var "parameters")]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "cursor"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.var "cursor")))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sql : CVal) (a_parameters : CVal),
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 0), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn [a_self, a_sql, a_parameters] h = s_1.1)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_thm : c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_spec c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1920-1940` (`pysqlite_connection_executemany_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn : CFunc :=
  { name := "pysqlite_connection_executemany_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1920
    lineEnd := 1940
    params := ["self", "sql", "parameters"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "cursor" "pysqlite_connection_cursor_impl" [(.var "self"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "cursor")) .nop .nop) (.seq (.callAssign "result" "_pysqlite_query_execute" [(.var "cursor"), (.int 1), (.var "sql"), (.var "parameters")]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "cursor"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.var "cursor")))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sql : CVal) (a_parameters : CVal),
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [a_self, (CVal.int 0)] h; let s_2 := defaultCEnv "_pysqlite_query_execute" [s_1.1, (CVal.int 1), a_sql, a_parameters] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn [a_self, a_sql, a_parameters] h = s_1.1)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_thm : c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_spec c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:1952-1973` (`pysqlite_connection_executescript_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn : CFunc :=
  { name := "pysqlite_connection_executescript_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1952
    lineEnd := 1973
    params := ["self", "script_obj"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "cursor" "pysqlite_connection_cursor_impl" [(.var "self"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "cursor")) .nop .nop) (.seq (.assignLocal "meth" (.field (.field (.var "self") "state") "str_executescript")) (.seq (.callAssign "result" "PyObject_CallMethodObjArgs" [(.var "cursor"), (.var "meth"), (.var "script_obj"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "cursor"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.var "cursor"))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_script_obj : CVal),
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_cursor_impl" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [s_1.1, (fieldVal s_1.2 (s_1.2.fields o_self "state") "str_executescript"), a_script_obj, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn [(CVal.ptr o_self), a_script_obj] h = s_1.1)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_thm : c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_spec c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2074-2101` (`pysqlite_connection_iterdump_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn : CFunc :=
  { name := "pysqlite_connection_iterdump_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2074
    lineEnd := 2101
    params := ["self", "filter"]
    body := (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "iterdump" "PyImport_ImportModuleAttrString" [(.str "sqlite3.dump"), (.str "_iterdump")]) (.seq (.ifElse (.unop .not (.var "iterdump")) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "OperationalError"), (.str "Failed to obtain _iterdump() reference")])) .nop) (.ret (.int 0))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.var "self"), (.var "filter")])) (.seq (.callAssign "kwnames" "Py_BuildValue" [(.str "(s)"), (.str "filter")]) (.seq (.ifElse (.unop .not (.var "kwnames")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iterdump")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "nargsf" (.binop .bor (.int 1) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.callAssign "retval" "PyObject_Vectorcall" [(.var "iterdump"), (.binop .add (.var "args") (.int 1)), (.var "nargsf"), (.var "kwnames")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iterdump")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kwnames")])) (.ret (.var "retval")))))))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_filter : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "sqlite3.dump"), (CVal.str "_iterdump")] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "sqlite3.dump"), (CVal.str "_iterdump")] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "sqlite3.dump"), (CVal.str "_iterdump")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(s)"), (CVal.str "filter")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "sqlite3.dump"), (CVal.str "_iterdump")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(s)"), (CVal.str "filter")] s_2.2; let s_4 := defaultCEnv "PyObject_Vectorcall" [s_2.1, (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), (CVal.ptr o_self), a_filter]) (CVal.int 1)), (evalBinOp .bor (CVal.int 1) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn [(CVal.ptr o_self), a_filter] h = s_4.1)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_thm : c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_spec c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2277-2309` (`serialize_impl`). -/
def c_Modules__sqlite_connection_c_serialize_impl_L2277_fn : CFunc :=
  { name := "serialize_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2277
    lineEnd := 2309
    params := ["self", "name"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "flags" (.int 1)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "data" "sqlite3_serialize" [(.field (.var "self") "db"), (.var "name"), (.unop .addr (.var "size")), (.var "flags")]) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.assignLocal "flags" (.binop .band (.var "flags") (.unop .bnot (.int 1)))) (.callAssign "data" "sqlite3_serialize" [(.field (.var "self") "db"), (.var "name"), (.unop .addr (.var "size")), (.var "flags")])) .nop) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "self") "OperationalError"), (.str "unable to serialize '%s'"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "PyBytes_FromStringAndSize" [(.var "data"), (.var "size")]) (.seq (.ifElse (.unop .not (.binop .band (.var "flags") (.int 1))) (.exprStmt (.call "sqlite3_free" [(.var "data")])) .nop) (.ret (.var "res")))))))) }

def c_Modules__sqlite_connection_c_serialize_impl_L2277_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_serialize_impl_L2277_fn [(CVal.ptr o_self), a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyEval_SaveThread" [] s_2.2; let s_4 := defaultCEnv "sqlite3_serialize" [(s_3.2.fields o_self "db"), a_name, (evalUnOp .addr CVal.null), (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "sqlite3_serialize" [(s_4.2.fields o_self "db"), a_name, (evalUnOp .addr CVal.null), (evalBinOp .band (CVal.int 1) (evalUnOp .bnot (CVal.int 1)))] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_serialize_impl_L2277_fn [(CVal.ptr o_self), a_name] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_serialize_impl_L2277_fn [(CVal.ptr o_self), a_name] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_serialize_impl_L2277_thm : c_Modules__sqlite_connection_c_serialize_impl_L2277_spec := by unfold c_Modules__sqlite_connection_c_serialize_impl_L2277_spec c_Modules__sqlite_connection_c_serialize_impl_L2277_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2413-2447` (`pysqlite_connection_exit_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn : CFunc :=
  { name := "pysqlite_connection_exit_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2413
    lineEnd := 2447
    params := ["self", "exc_type", "exc_value", "exc_tb"]
    body := (.seq (.assignLocal "commit" (.int 0)) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.var "exc_type") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.binop .eq (.var "exc_tb") (.unop .addr (.opaque "Py_None" [])))) (.seq (.assignLocal "commit" (.int 1)) (.callAssign "result" "pysqlite_connection_commit_impl" [(.var "self")])) (.callAssign "result" "pysqlite_connection_rollback_impl" [(.var "self")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.ifElse (.var "commit") (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "result" "pysqlite_connection_rollback_impl" [(.var "self")]) (.ifElse (.binop .eq (.var "result") (.int 0)) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))))) .nop) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.unop .addr (.bool false))))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_exc_type : CVal) (a_exc_value : CVal) (a_exc_tb : CVal),
    (let s_1 := defaultCEnv "pysqlite_connection_commit_impl" [a_self] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "pysqlite_connection_rollback_impl" [a_self] s_2.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_exc_type (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_exc_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .eq a_exc_tb (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((CVal.int 1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn [a_self, a_exc_type, a_exc_value, a_exc_tb] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_commit_impl" [a_self] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "pysqlite_connection_rollback_impl" [a_self] s_2.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_exc_type (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_exc_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .eq a_exc_tb (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((CVal.int 1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn [a_self, a_exc_type, a_exc_value, a_exc_tb] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_commit_impl" [a_self] h; (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_exc_type (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_exc_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .eq a_exc_tb (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn [a_self, a_exc_type, a_exc_value, a_exc_tb] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_rollback_impl" [a_self] h; (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_exc_type (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_exc_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .eq a_exc_tb (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn [a_self, a_exc_type, a_exc_value, a_exc_tb] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_connection_rollback_impl" [a_self] h; (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_exc_type (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_exc_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .eq a_exc_tb (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn [a_self, a_exc_type, a_exc_value, a_exc_tb] h = (evalUnOp .addr (CVal.bool false)))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_thm : c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_spec c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2555-2576` (`setconfig_impl`). -/
def c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn : CFunc :=
  { name := "setconfig_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2555
    lineEnd := 2576
    params := ["self", "op", "enable"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "is_int_config" [(.var "op")])) (.ret (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unknown config 'op': %d"), (.var "op")])) .nop) (.seq (.callAssign "rc" "sqlite3_db_config" [(.field (.var "self") "db"), (.var "op"), (.var "enable"), (.unop .addr (.var "actual"))]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "enable") (.var "actual")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.field (.var "self") "state") "OperationalError"), (.str "Unable to set config")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__sqlite_connection_c_setconfig_impl_L2555_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_op : CVal) (a_enable : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "unknown config 'op': %d"), a_op] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "sqlite3_db_config" [(s_3.2.fields o_self "db"), a_op, a_enable, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "sqlite3_db_config" [(s_3.2.fields o_self "db"), a_op, a_enable, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_enable CVal.null)).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "sqlite3_db_config" [(s_3.2.fields o_self "db"), a_op, a_enable, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_enable CVal.null)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn [(CVal.ptr o_self), a_op, a_enable] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_connection_c_setconfig_impl_L2555_thm : c_Modules__sqlite_connection_c_setconfig_impl_L2555_spec := by unfold c_Modules__sqlite_connection_c_setconfig_impl_L2555_spec c_Modules__sqlite_connection_c_setconfig_impl_L2555_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:2589-2607` (`getconfig_impl`). -/
def c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn : CFunc :=
  { name := "getconfig_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2589
    lineEnd := 2607
    params := ["self", "op"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "is_int_config" [(.var "op")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unknown config 'op': %d"), (.var "op")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "rc" "sqlite3_db_config" [(.field (.var "self") "db"), (.var "op"), (.unop .neg (.int 1)), (.unop .addr (.var "current"))]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "current")))))) }

def c_Modules__sqlite_connection_c_getconfig_impl_L2589_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn [(CVal.ptr o_self), a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn [(CVal.ptr o_self), a_op] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn [(CVal.ptr o_self), a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "sqlite3_db_config" [(s_3.2.fields o_self "db"), a_op, (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn [(CVal.ptr o_self), a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "is_int_config" [a_op] s_2.2; let s_4 := defaultCEnv "sqlite3_db_config" [(s_3.2.fields o_self "db"), a_op, (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn [(CVal.ptr o_self), a_op] h = CVal.null)))

theorem c_Modules__sqlite_connection_c_getconfig_impl_L2589_thm : c_Modules__sqlite_connection_c_getconfig_impl_L2589_spec := by unfold c_Modules__sqlite_connection_c_getconfig_impl_L2589_spec c_Modules__sqlite_connection_c_getconfig_impl_L2589_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:390-413` (`symtable_new`). -/
def c_Python_symtable_c_symtable_new_L390_fn : CFunc :=
  { name := "symtable_new"
    pyFile := "Python/symtable.c"
    lineStart := 390
    lineEnd := 413
    params := []
    body := (.seq (.callAssign "st" "PyMem_Malloc" [(.opaque "sizeof_struct_symtable" [])]) (.seq (.ifElse (.binop .eq (.var "st") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "st") "st_filename" (.int 0)) (.seq (.assignField (.var "st") "st_blocks" (.int 0)) (.seq (.ifElse (.binop .eq (.call "PyList_New" [(.int 0)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_New" []) (.int 0)) .nop .nop) (.seq (.assignField (.var "st") "st_cur" (.int 0)) (.seq (.assignField (.var "st") "st_private" (.int 0)) (.seq (.ret (.var "st")) (.seq (.exprStmt (.call "_PySymtable_Free" [(.var "st")])) (.ret (.int 0)))))))))))) }

def c_Python_symtable_c_symtable_new_L390_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct_symtable" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_symtable_c_symtable_new_L390_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_symtable_new_L390_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct_symtable" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_1.2 s_1.1 "st_filename" (CVal.int 0)) s_1.1 "st_blocks" (CVal.int 0)); let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_new_L390_fn [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct_symtable" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_1.2 s_1.1 "st_filename" (CVal.int 0)) s_1.1 "st_blocks" (CVal.int 0)); let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_new_L390_fn [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct_symtable" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_1.2 s_1.1 "st_filename" (CVal.int 0)) s_1.1 "st_blocks" (CVal.int 0)); let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_new_L390_fn [] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct_symtable" [])] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_1.2 s_1.1 "st_filename" (CVal.int 0)) s_1.1 "st_blocks" (CVal.int 0)); let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_new_L390_fn [] h = s_1.1)))

theorem c_Python_symtable_c_symtable_new_L390_thm : c_Python_symtable_c_symtable_new_L390_spec := by unfold c_Python_symtable_c_symtable_new_L390_spec c_Python_symtable_c_symtable_new_L390_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:538-556` (`_PyST_GetSymbol`). -/
def c_Python_symtable_c__PyST_GetSymbol_L538_fn : CFunc :=
  { name := "_PyST_GetSymbol"
    pyFile := "Python/symtable.c"
    lineStart := 538
    lineEnd := 556
    params := ["ste", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "ste") "ste_symbols"), (.var "name"), (.unop .addr (.var "v"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "v")) (.ret (.int 0)) .nop) (.seq (.callAssign "symbol" "PyLong_AsLong" [(.var "v")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.seq (.ifElse (.binop .lt (.var "symbol") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "invalid symbol")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "symbol"))))))) }

def c_Python_symtable_c__PyST_GetSymbol_L538_spec : Prop :=
  ∀ (h : CHeap) (o_ste : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [(h.fields o_ste "ste_symbols"), a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__PyST_GetSymbol_L538_fn [(CVal.ptr o_ste), a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [(h.fields o_ste "ste_symbols"), a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → (callCFuncRet c_Python_symtable_c__PyST_GetSymbol_L538_fn [(CVal.ptr o_ste), a_name] h = (CVal.int 0))))

theorem c_Python_symtable_c__PyST_GetSymbol_L538_thm : c_Python_symtable_c__PyST_GetSymbol_L538_spec := by unfold c_Python_symtable_c__PyST_GetSymbol_L538_spec c_Python_symtable_c__PyST_GetSymbol_L538_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:579-601` (`error_at_directive`). -/
def c_Python_symtable_c_error_at_directive_L579_fn (fuel : Nat) : CFunc :=
  { name := "error_at_directive"
    pyFile := "Python/symtable.c"
    lineStart := 579
    lineEnd := 601
    params := ["ste", "name"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "ste") "ste_directives")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "ste") "ste_directives")])) (.seq (.seq (.callAssign "data" "__cwp_PyList_GET_ITEM" [(.field (.var "ste") "ste_directives"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "data"), (.unop .addr (.var "PyTuple_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 0)]), (.unop .addr (.var "PyUnicode_Type"))])])) (.ifElse (.binop .eq (.call "PyUnicode_Compare" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 0)]), (.var "name")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.field (.var "ste") "ste_table") "st_filename"), (.call "PyLong_AsLong" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 1)])]), (.binop .add (.call "PyLong_AsLong" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 2)])]) (.int 1)), (.call "PyLong_AsLong" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 3)])]), (.binop .add (.call "PyLong_AsLong" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "data"), (.int 4)])]) (.int 1))])) (.ret (.int 0))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "BUG: internal directive bookkeeping broken")])) (.ret (.int 0))))) }

def c_Python_symtable_c_error_at_directive_L579_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ste : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_ste "ste_directives")] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Python_symtable_c_error_at_directive_L579_fn (fuel + 2)) [(CVal.ptr o_ste), a_name] h).exc.isSome = true ∧ callCFuncRet (c_Python_symtable_c_error_at_directive_L579_fn (fuel + 2)) [(CVal.ptr o_ste), a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_ste "ste_directives")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_ste "ste_directives"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [s_2.1, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [s_4.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [s_2.1, (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyUnicode_Compare" [s_6.1, a_name] s_6.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_symtable_c_error_at_directive_L579_fn (fuel + 2)) [(CVal.ptr o_ste), a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_ste "ste_directives")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_ste "ste_directives"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [s_2.1, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [s_4.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [s_2.1, (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyUnicode_Compare" [s_6.1, a_name] s_6.2; let s_8 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_7.2.fields o_ste "ste_directives")] s_7.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_8.1)).truthy = false → ((callCFuncHeap (c_Python_symtable_c_error_at_directive_L579_fn (fuel + 2)) [(CVal.ptr o_ste), a_name] h).exc.isSome = true ∧ callCFuncRet (c_Python_symtable_c_error_at_directive_L579_fn (fuel + 2)) [(CVal.ptr o_ste), a_name] h = (CVal.int 0))))

theorem c_Python_symtable_c_error_at_directive_L579_thm : c_Python_symtable_c_error_at_directive_L579_spec := by unfold c_Python_symtable_c_error_at_directive_L579_spec c_Python_symtable_c_error_at_directive_L579_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:788-802` (`is_free_in_any_child`). -/
def c_Python_symtable_c_is_free_in_any_child_L788_fn (fuel : Nat) : CFunc :=
  { name := "is_free_in_any_child"
    pyFile := "Python/symtable.c"
    lineStart := 788
    lineEnd := 802
    params := ["entry", "key"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "entry") "ste_children")])) (.seq (.seq (.callAssign "child_ste" "__cwp_PyList_GET_ITEM" [(.field (.var "entry") "ste_children"), (.var "i")]) (.seq (.callAssign "scope" "_PyST_GetScope" [(.var "child_ste"), (.var "key")]) (.seq (.ifElse (.binop .lt (.var "scope") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.var "scope") (.int 4)) (.ret (.int 1)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_symtable_c_is_free_in_any_child_L788_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entry : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_entry "ste_children")] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Python_symtable_c_is_free_in_any_child_L788_fn (fuel + 2)) [(CVal.ptr o_entry), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_entry "ste_children")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_entry "ste_children"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyST_GetScope" [s_2.1, a_key] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_symtable_c_is_free_in_any_child_L788_fn (fuel + 2)) [(CVal.ptr o_entry), a_key] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_entry "ste_children")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_entry "ste_children"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyST_GetScope" [s_2.1, a_key] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 4))).truthy = true → (callCFuncRet (c_Python_symtable_c_is_free_in_any_child_L788_fn (fuel + 2)) [(CVal.ptr o_entry), a_key] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_entry "ste_children")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_entry "ste_children"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyST_GetScope" [s_2.1, a_key] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_3.2.fields o_entry "ste_children")] s_3.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 4))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_4.1)).truthy = false → (callCFuncRet (c_Python_symtable_c_is_free_in_any_child_L788_fn (fuel + 2)) [(CVal.ptr o_entry), a_key] h = (CVal.int 0))))

theorem c_Python_symtable_c_is_free_in_any_child_L788_thm : c_Python_symtable_c_is_free_in_any_child_L788_spec := by unfold c_Python_symtable_c_is_free_in_any_child_L788_spec c_Python_symtable_c_is_free_in_any_child_L788_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:1621-1635` (`check_name`). -/
def c_Python_symtable_c_check_name_L1621_fn : CFunc :=
  { name := "check_name"
    pyFile := "Python/symtable.c"
    lineStart := 1621
    lineEnd := 1635
    params := ["st", "name", "loc", "ctx"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.var "ctx") (.int 2)) (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "__debug__")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "cannot assign to __debug__")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.var "loc") "lineno"), (.binop .add (.field (.var "loc") "col_offset") (.int 1)), (.field (.var "loc") "end_lineno"), (.binop .add (.field (.var "loc") "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "ctx") (.int 3)) (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "__debug__")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "cannot delete __debug__")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.var "loc") "lineno"), (.binop .add (.field (.var "loc") "col_offset") (.int 1)), (.field (.var "loc") "end_lineno"), (.binop .add (.field (.var "loc") "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.ret (.int 1)))) }

def c_Python_symtable_c_check_name_L1621_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_name : CVal) (o_loc : Nat) (a_ctx : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__debug__")] h; (((evalBinOp .and (evalBinOp .eq a_ctx (CVal.int 2)) s_1.1)).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_name_L1621_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc), a_ctx] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_name_L1621_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc), a_ctx] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__debug__")] h; let s_2 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__debug__")] s_1.2; (((evalBinOp .and (evalBinOp .eq a_ctx (CVal.int 2)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq a_ctx (CVal.int 3)) s_2.1)).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_name_L1621_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc), a_ctx] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_name_L1621_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc), a_ctx] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__debug__")] h; let s_2 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__debug__")] s_1.2; (((evalBinOp .and (evalBinOp .eq a_ctx (CVal.int 2)) s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq a_ctx (CVal.int 3)) s_2.1)).truthy = false → (callCFuncRet c_Python_symtable_c_check_name_L1621_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc), a_ctx] h = (CVal.int 1))))

theorem c_Python_symtable_c_check_name_L1621_thm : c_Python_symtable_c_check_name_L1621_spec := by unfold c_Python_symtable_c_check_name_L1621_spec c_Python_symtable_c_check_name_L1621_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:1638-1647` (`check_keywords`). -/
def c_Python_symtable_c_check_keywords_L1638_fn (fuel : Nat) : CFunc :=
  { name := "check_keywords"
    pyFile := "Python/symtable.c"
    lineStart := 1638
    lineEnd := 1647
    params := ["st", "keywords"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "keywords") (.int 0)) (.int 0) (.field (.var "keywords") "size"))) (.seq (.seq (.assignLocal "key" (.index (.field (.var "keywords") "typed_elements") (.var "i"))) (.ifElse (.binop .and (.field (.var "key") "arg") (.unop .not (.call "check_name" [(.var "st"), (.field (.var "key") "arg"), (.opaque "compound_lit" []), (.int 2)]))) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_symtable_c_check_keywords_L1638_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_keywords : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_check_keywords_L1638_fn (fuel + 2)) [a_st, (CVal.ptr o_keywords)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "check_name" [a_st, (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg"), (CVal.opaque "compound_lit" []), (CVal.int 2)] (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = true → ((evalBinOp .and (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg") (evalUnOp .not s_1.1))).truthy = true → (callCFuncRet (c_Python_symtable_c_check_keywords_L1638_fn (fuel + 2)) [a_st, (CVal.ptr o_keywords)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_name" [a_st, (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg"), (CVal.opaque "compound_lit" []), (CVal.int 2)] (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).1)).truthy = true → ((evalBinOp .and (fieldVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_keywords "size"), h)).2.fields o_keywords "typed_elements") (CVal.int 0)) "arg") (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_keywords) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_keywords "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_check_keywords_L1638_fn (fuel + 2)) [a_st, (CVal.ptr o_keywords)] h = (CVal.int 1))))

theorem c_Python_symtable_c_check_keywords_L1638_thm : c_Python_symtable_c_check_keywords_L1638_spec := by unfold c_Python_symtable_c_check_keywords_L1638_spec c_Python_symtable_c_check_keywords_L1638_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:1752-1795` (`_PyDict_GetMethodStackRef`). -/
def c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_fn : CFunc :=
  { name := "_PyDict_GetMethodStackRef"
    pyFile := "Objects/dictobject.c"
    lineStart := 1752
    lineEnd := 1795
    params := ["mp", "key", "method"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "hash_unicode_key" [(.var "key")]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "mp")])) (.seq (.callAssign "ix" "_Py_dict_lookup_threadsafe" [(.var "mp"), (.var "key"), (.var "hash"), (.unop .addr (.var "obj"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mp")])) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.unop .deref (.var "method")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.seq (.exprStmt (.var "PyStackRef_NULL")) (.exprStmt (.call "PyStackRef_XCLOSE" [(.var "_tmp_old_op")]))))) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .and (.binop .ge (.var "ix") (.int 0)) (.binop .ne (.var "obj") (.int 0))) (.seq (.seq (.assignLocal "_tmp_dst_ref" (.unop .deref (.var "method"))) (.seq (.exprStmt (.call "PyStackRef_FromPyObjectSteal" [(.var "obj")])) (.exprStmt (.call "PyStackRef_XCLOSE" [(.var "_tmp_dst_ref")])))) (.ret (.int 1))) .nop)) (.ret (.int 0)))))))) }

def c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_spec : Prop :=
  ∀ (h : CHeap) (a_mp : CVal) (a_key : CVal) (a_method : CVal),
    (let s_1 := defaultCEnv "hash_unicode_key" [a_key] h; let s_2 := defaultCEnv "Py_INCREF" [a_mp] s_1.2; let s_3 := defaultCEnv "_Py_dict_lookup_threadsafe" [a_mp, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_fn [a_mp, a_key, a_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "hash_unicode_key" [a_key] h; let s_2 := defaultCEnv "Py_INCREF" [a_mp] s_1.2; let s_3 := defaultCEnv "_Py_dict_lookup_threadsafe" [a_mp, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .and (evalBinOp .ge s_3.1 (CVal.int 0)) (evalBinOp .ne CVal.null (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_fn [a_mp, a_key, a_method] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "hash_unicode_key" [a_key] h; let s_2 := defaultCEnv "Py_INCREF" [a_mp] s_1.2; let s_3 := defaultCEnv "_Py_dict_lookup_threadsafe" [a_mp, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .and (evalBinOp .ge s_3.1 (CVal.int 0)) (evalBinOp .ne CVal.null (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_fn [a_mp, a_key, a_method] h = (CVal.int 0))))

theorem c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_thm : c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_spec := by unfold c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_spec c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:1798-1810` (`_PyDict_HasOnlyStringKeys`). -/
def c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn (fuel : Nat) : CFunc :=
  { name := "_PyDict_HasOnlyStringKeys"
    pyFile := "Objects/dictobject.c"
    lineStart := 1798
    lineEnd := 1810
    params := ["dict"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.field (.field (.var "dict") "ma_keys") "dk_kind") (.int 0)) (.ret (.int 1)) .nop) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "dict"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.int 0)) .nop)) (.ret (.int 1)))))) }

def c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_dict : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn (fuel + 2)) [(CVal.ptr o_dict)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [(CVal.ptr o_dict), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 0))).truthy = false → (s_1.1).truthy = false → (callCFuncRet (c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn (fuel + 2)) [(CVal.ptr o_dict)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [(CVal.ptr o_dict), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn (fuel + 2)) [(CVal.ptr o_dict)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [(CVal.ptr o_dict), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyDict_Next" [(CVal.ptr o_dict), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (s_4.1).truthy = false → (callCFuncRet (c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn (fuel + 2)) [(CVal.ptr o_dict)] h = (CVal.int 1))))

theorem c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_thm : c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_spec := by unfold c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_spec c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:2308-2333` (`dict_new_presized`). -/
def c_Objects_dictobject_c_dict_new_presized_L2308_fn : CFunc :=
  { name := "dict_new_presized"
    pyFile := "Objects/dictobject.c"
    lineStart := 2308
    lineEnd := 2333
    params := ["minused", "unicode"]
    body := (.seq (.assignLocal "log2_max_presize" (.int 17)) (.seq (.assignLocal "max_presize" (.binop .shl (.int 1) (.var "log2_max_presize"))) (.seq (.ifElse (.binop .le (.var "minused") (.binop .div (.binop .shl (.int 8) (.int 1)) (.int 3))) (.ret (.call "PyDict_New" [])) .nop) (.seq (.ifElse (.binop .gt (.var "minused") (.binop .div (.binop .shl (.var "max_presize") (.int 1)) (.int 3))) (.assignLocal "log2_newsize" (.var "log2_max_presize")) (.callAssign "log2_newsize" "estimate_log2_keysize" [(.var "minused")])) (.seq (.callAssign "new_keys" "new_keys_object" [(.var "log2_newsize"), (.var "unicode")]) (.seq (.ifElse (.binop .eq (.var "new_keys") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "new_dict" [(.var "new_keys"), (.int 0), (.int 0), (.int 0)])))))))) }

def c_Objects_dictobject_c_dict_new_presized_L2308_spec : Prop :=
  ∀ (h : CHeap) (a_minused : CVal) (a_unicode : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .le a_minused (evalBinOp .div (evalBinOp .shl (CVal.int 8) (CVal.int 1)) (CVal.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict_new_presized_L2308_fn [a_minused, a_unicode] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "new_keys_object" [(CVal.int 17), a_unicode] h; (((evalBinOp .le a_minused (evalBinOp .div (evalBinOp .shl (CVal.int 8) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .gt a_minused (evalBinOp .div (evalBinOp .shl (evalBinOp .shl (CVal.int 1) (CVal.int 17)) (CVal.int 1)) (CVal.int 3)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict_new_presized_L2308_fn [a_minused, a_unicode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "new_keys_object" [(CVal.int 17), a_unicode] h; let s_2 := defaultCEnv "new_dict" [s_1.1, (CVal.int 0), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalBinOp .le a_minused (evalBinOp .div (evalBinOp .shl (CVal.int 8) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .gt a_minused (evalBinOp .div (evalBinOp .shl (evalBinOp .shl (CVal.int 1) (CVal.int 17)) (CVal.int 1)) (CVal.int 3)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dict_new_presized_L2308_fn [a_minused, a_unicode] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "estimate_log2_keysize" [a_minused] h; let s_2 := defaultCEnv "new_keys_object" [s_1.1, a_unicode] s_1.2; (((evalBinOp .le a_minused (evalBinOp .div (evalBinOp .shl (CVal.int 8) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .gt a_minused (evalBinOp .div (evalBinOp .shl (evalBinOp .shl (CVal.int 1) (CVal.int 17)) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dict_new_presized_L2308_fn [a_minused, a_unicode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "estimate_log2_keysize" [a_minused] h; let s_2 := defaultCEnv "new_keys_object" [s_1.1, a_unicode] s_1.2; let s_3 := defaultCEnv "new_dict" [s_2.1, (CVal.int 0), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .le a_minused (evalBinOp .div (evalBinOp .shl (CVal.int 8) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .gt a_minused (evalBinOp .div (evalBinOp .shl (evalBinOp .shl (CVal.int 1) (CVal.int 17)) (CVal.int 1)) (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dict_new_presized_L2308_fn [a_minused, a_unicode] h = s_3.1)))

theorem c_Objects_dictobject_c_dict_new_presized_L2308_thm : c_Objects_dictobject_c_dict_new_presized_L2308_spec := by unfold c_Objects_dictobject_c_dict_new_presized_L2308_spec c_Objects_dictobject_c_dict_new_presized_L2308_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:2342-2377` (`_PyDict_FromItems`). -/
def c_Objects_dictobject_c__PyDict_FromItems_L2342_fn (fuel : Nat) : CFunc :=
  { name := "_PyDict_FromItems"
    pyFile := "Objects/dictobject.c"
    lineStart := 2342
    lineEnd := 2377
    params := ["keys", "keys_offset", "values", "values_offset", "length"]
    body := (.seq (.assignLocal "unicode" (.int 1)) (.seq (.assignLocal "ks" (.var "keys")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.unop .deref (.var "ks")), (.unop .addr (.var "PyUnicode_Type"))])) (.assignLocal "unicode" (.int 0)) .nop) (.assignLocal "ks" (.binop .add (.var "ks") (.var "keys_offset")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "dict" "dict_new_presized" [(.var "length"), (.var "unicode")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "ks" (.var "keys")) (.seq (.assignLocal "vs" (.var "values")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "key" (.unop .deref (.var "ks"))) (.seq (.assignLocal "value" (.unop .deref (.var "vs"))) (.seq (.ifElse (.binop .lt (.call "setitem_lock_held" [(.var "dict"), (.var "key"), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "ks" (.binop .add (.var "ks") (.var "keys_offset"))) (.assignLocal "vs" (.binop .add (.var "vs") (.var "values_offset"))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "dict")))))))))) }

def c_Objects_dictobject_c__PyDict_FromItems_L2342_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_keys : CVal) (a_keys_offset : CVal) (a_values : CVal) (a_values_offset : CVal) (a_length : CVal),
    (let s_1 := defaultCEnv "dict_new_presized" [a_length, (CVal.int 1)] h; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_dictobject_c__PyDict_FromItems_L2342_fn (fuel + 2)) [a_keys, a_keys_offset, a_values, a_values_offset, a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "dict_new_presized" [a_length, (CVal.int 1)] h; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → (callCFuncRet (c_Objects_dictobject_c__PyDict_FromItems_L2342_fn (fuel + 2)) [a_keys, a_keys_offset, a_values, a_values_offset, a_length] h = s_1.1)))

theorem c_Objects_dictobject_c__PyDict_FromItems_L2342_thm : c_Objects_dictobject_c__PyDict_FromItems_L2342_spec := by unfold c_Objects_dictobject_c__PyDict_FromItems_L2342_spec c_Objects_dictobject_c__PyDict_FromItems_L2342_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:2668-2692` (`_PyDict_LoadGlobalStackRef`). -/
def c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn : CFunc :=
  { name := "_PyDict_LoadGlobalStackRef"
    pyFile := "Objects/dictobject.c"
    lineStart := 2668
    lineEnd := 2692
    params := ["globals", "builtins", "key", "res"]
    body := (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.var "PyStackRef_NULL")) (.ret (.int 0))) .nop) (.seq (.callAssign "ix" "_Py_dict_lookup_threadsafe_stackref" [(.var "globals"), (.var "key"), (.var "hash"), (.var "res")]) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "ix") (.unop .neg (.int 1))) (.unop .not (.binop .eq (.field (.unop .deref (.var "res")) "bits") (.int 1)))) (.ret (.var "globals")) .nop) (.seq (.callAssign "ix" "_Py_dict_lookup_threadsafe_stackref" [(.var "builtins"), (.var "key"), (.var "hash"), (.var "res")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.ite (.binop .eq (.field (.unop .deref (.var "res")) "bits") (.int 1)) (.int 0) (.var "builtins")))))))))) }

def c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_spec : Prop :=
  ∀ (h : CHeap) (a_globals : CVal) (a_builtins : CVal) (a_key : CVal) (a_res : CVal),
    (let s_1 := defaultCEnv "_PyObject_HashFast" [a_key] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn [a_globals, a_builtins, a_key, a_res] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_HashFast" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup_threadsafe_stackref" [a_globals, a_key, s_1.1, a_res] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn [a_globals, a_builtins, a_key, a_res] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_HashFast" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup_threadsafe_stackref" [a_globals, a_key, s_1.1, a_res] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))) (evalUnOp .not (evalBinOp .eq (fieldVal s_2.2 (evalUnOp .deref a_res) "bits") (CVal.int 1))))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn [a_globals, a_builtins, a_key, a_res] h = a_globals))) ∧
    (let s_1 := defaultCEnv "_PyObject_HashFast" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup_threadsafe_stackref" [a_globals, a_key, s_1.1, a_res] s_1.2; let s_3 := defaultCEnv "_Py_dict_lookup_threadsafe_stackref" [a_builtins, a_key, s_1.1, a_res] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))) (evalUnOp .not (evalBinOp .eq (fieldVal s_2.2 (evalUnOp .deref a_res) "bits") (CVal.int 1))))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn [a_globals, a_builtins, a_key, a_res] h = (if ((evalBinOp .eq (fieldVal s_3.2 (evalUnOp .deref a_res) "bits") (CVal.int 1))).truthy then ((CVal.int 0), s_3.2) else (a_builtins, s_3.2)).1)))

theorem c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_thm : c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_spec := by unfold c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_spec c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:2982-3017` (`delitemif_lock_held`). -/
def c_Objects_dictobject_c_delitemif_lock_held_L2982_fn : CFunc :=
  { name := "delitemif_lock_held"
    pyFile := "Objects/dictobject.c"
    lineStart := 2982
    lineEnd := 3017
    params := ["op", "key", "predicate", "arg"]
    body := (.seq (.assignLocal "mp" (.var "op")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.unop .addr (.var "old_value"))]) (.seq (.ifElse (.binop .eq (.var "ix") (.unop .neg (.int 3))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "ix") (.unop .neg (.int 1))) (.binop .eq (.var "old_value") (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "predicate" [(.var "old_value"), (.var "arg")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .gt (.var "res") (.int 0)) (.seq (.exprStmt (.call "_PyDict_NotifyEvent" [(.int 2), (.var "mp"), (.var "key"), (.int 0)])) (.seq (.exprStmt (.call "delitem_common" [(.var "mp"), (.var "hash"), (.var "ix"), (.var "old_value")])) (.ret (.int 1)))) (.ret (.int 0))))))))))))) }

def c_Objects_dictobject_c_delitemif_lock_held_L2982_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_predicate : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup" [a_op, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup" [a_op, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup" [a_op, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "predicate" [CVal.null, a_arg] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup" [a_op, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "predicate" [CVal.null, a_arg] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [a_key] h; let s_2 := defaultCEnv "_Py_dict_lookup" [a_op, a_key, s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "predicate" [CVal.null, a_arg] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 3)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq CVal.null (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_delitemif_lock_held_L2982_fn [a_op, a_key, a_predicate, a_arg] h = (CVal.int 0))))

theorem c_Objects_dictobject_c_delitemif_lock_held_L2982_thm : c_Objects_dictobject_c_delitemif_lock_held_L2982_spec := by unfold c_Objects_dictobject_c_delitemif_lock_held_L2982_spec c_Objects_dictobject_c_delitemif_lock_held_L2982_fn; c_wp_loop

/-- Mirror of `Objects/dictobject.c:5089-5104` (`_PyDict_SizeOf_LockHeld`). -/
def c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn : CFunc :=
  { name := "_PyDict_SizeOf_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 5089
    lineEnd := 5104
    params := ["mp"]
    body := (.seq (.callAssign "res" "_PyObject_SIZE" [(.call "_Py_TYPE_impl" [(.var "mp")])]) (.seq (.ifElse (.binop .ne (.field (.var "mp") "ma_values") (.int 0)) (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.call "shared_keys_usable_size" [(.field (.var "mp") "ma_keys")]) (.opaque "sizeof_PyObject__" [])))) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "mp") "ma_keys") "dk_refcnt") (.int 1)) (.assignLocal "res" (.binop .add (.var "res") (.call "_PyDict_KeysSize" [(.field (.var "mp") "ma_keys")]))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))))) }

def c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "shared_keys_usable_size" [(s_2.2.fields o_mp "ma_keys")] s_2.2; let s_4 := defaultCEnv "_PyDict_KeysSize" [(s_3.2.fields o_mp "ma_keys")] s_3.2; (((evalBinOp .ne (s_2.2.fields o_mp "ma_values") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 (s_3.2.fields o_mp "ma_keys") "dk_refcnt") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn [(CVal.ptr o_mp)] h = (evalBinOp .add (evalBinOp .add s_2.1 (evalBinOp .mul s_3.1 (CVal.opaque "sizeof_PyObject__" []))) s_4.1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "shared_keys_usable_size" [(s_2.2.fields o_mp "ma_keys")] s_2.2; (((evalBinOp .ne (s_2.2.fields o_mp "ma_values") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 (s_3.2.fields o_mp "ma_keys") "dk_refcnt") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn [(CVal.ptr o_mp)] h = (evalBinOp .add s_2.1 (evalBinOp .mul s_3.1 (CVal.opaque "sizeof_PyObject__" [])))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyDict_KeysSize" [(s_2.2.fields o_mp "ma_keys")] s_2.2; (((evalBinOp .ne (s_2.2.fields o_mp "ma_values") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 (s_2.2.fields o_mp "ma_keys") "dk_refcnt") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn [(CVal.ptr o_mp)] h = (evalBinOp .add s_2.1 s_3.1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h; let s_2 := defaultCEnv "_PyObject_SIZE" [s_1.1] s_1.2; (((evalBinOp .ne (s_2.2.fields o_mp "ma_values") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 (s_2.2.fields o_mp "ma_keys") "dk_refcnt") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn [(CVal.ptr o_mp)] h = s_2.1)))

theorem c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_thm : c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_spec := by unfold c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_spec c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-sqlite-connection-c-connection-exec-stmt-L182"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_exec_stmt"]
    statement := "connection_exec_stmt satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:182-200"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_exec_stmt_L182_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_exec_stmt_L182_thm },
  { id := "c-wp-Modules-sqlite-connection-c-clear-callback-context-L400"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["clear_callback_context"]
    statement := "clear_callback_context satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:400-406"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_clear_callback_context_L400_spec
    thm := some ``c_Modules__sqlite_connection_c_clear_callback_context_L400_thm },
  { id := "c-wp-Modules-sqlite-connection-c-connection-set-row-factory-L573"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_set_row_factory"]
    statement := "connection_set_row_factory satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:573-583"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_set_row_factory_L573_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_set_row_factory_L573_thm },
  { id := "c-wp-Modules-sqlite-connection-c-connection-set-text-factory-L593"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_set_text_factory"]
    statement := "connection_set_text_factory satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:593-603"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_set_text_factory_L593_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_set_text_factory_L593_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-close-impl-L689"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_close_impl"]
    statement := "pysqlite_connection_close_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_sqlite/connection.c:689-711"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_close_impl_L689_thm },
  { id := "c-wp-Modules-sqlite-connection-c-func-callback-L957"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["func_callback"]
    statement := "func_callback satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:957-984"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_func_callback_L957_spec
    thm := some ``c_Modules__sqlite_connection_c_func_callback_L957_thm },
  { id := "c-wp-Modules-sqlite-connection-c-create-callback-context-L1105"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["create_callback_context"]
    statement := "create_callback_context satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1105-1119"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_create_callback_context_L1105_spec
    thm := some ``c_Modules__sqlite_connection_c_create_callback_context_L1105_thm },
  { id := "c-wp-Modules-sqlite-connection-c-value-callback-L1299"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["value_callback"]
    statement := "value_callback satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:1299-1331"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_value_callback_L1299_spec
    thm := some ``c_Modules__sqlite_connection_c_value_callback_L1299_thm },
  { id := "c-wp-Modules-sqlite-connection-c-authorizer-callback-L1445"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["authorizer_callback"]
    statement := "authorizer_callback satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:1445-1481"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_authorizer_callback_L1445_spec
    thm := some ``c_Modules__sqlite_connection_c_authorizer_callback_L1445_thm },
  { id := "c-wp-Modules-sqlite-connection-c-progress-callback-L1484"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["progress_callback"]
    statement := "progress_callback satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:1484-1510"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_progress_callback_L1484_spec
    thm := some ``c_Modules__sqlite_connection_c_progress_callback_L1484_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-set-progress-hand-f9e57c-L1629"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_set_progress_handler_impl"]
    statement := "pysqlite_connection_set_progress_handler_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:1629-1652"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_set_progress_handler_impl_L1629_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-set-trace-callback-impl-L1666"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_set_trace_callback_impl"]
    statement := "pysqlite_connection_set_trace_callback_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:1666-1696"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_set_trace_callback_impl_L1666_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-set-isolation-level-L1825"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_set_isolation_level"]
    statement := "pysqlite_connection_set_isolation_level satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:1825-1849"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_set_isolation_level_L1825_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-call-L1852"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_call"]
    statement := "pysqlite_connection_call satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:1852-1874"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_call_L1852_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-execute-impl-L1887"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_execute_impl"]
    statement := "pysqlite_connection_execute_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_sqlite/connection.c:1887-1907"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_execute_impl_L1887_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-executemany-impl-L1920"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_executemany_impl"]
    statement := "pysqlite_connection_executemany_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_sqlite/connection.c:1920-1940"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_executemany_impl_L1920_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-executescript-impl-L1952"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_executescript_impl"]
    statement := "pysqlite_connection_executescript_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_sqlite/connection.c:1952-1973"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_executescript_impl_L1952_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-iterdump-impl-L2074"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_iterdump_impl"]
    statement := "pysqlite_connection_iterdump_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:2074-2101"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_iterdump_impl_L2074_thm },
  { id := "c-wp-Modules-sqlite-connection-c-serialize-impl-L2277"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["serialize_impl"]
    statement := "serialize_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2277-2309"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_serialize_impl_L2277_spec
    thm := some ``c_Modules__sqlite_connection_c_serialize_impl_L2277_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-exit-impl-L2413"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_exit_impl"]
    statement := "pysqlite_connection_exit_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:2413-2447"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_exit_impl_L2413_thm },
  { id := "c-wp-Modules-sqlite-connection-c-setconfig-impl-L2555"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["setconfig_impl"]
    statement := "setconfig_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:2555-2576"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_setconfig_impl_L2555_spec
    thm := some ``c_Modules__sqlite_connection_c_setconfig_impl_L2555_thm },
  { id := "c-wp-Modules-sqlite-connection-c-getconfig-impl-L2589"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["getconfig_impl"]
    statement := "getconfig_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:2589-2607"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_getconfig_impl_L2589_spec
    thm := some ``c_Modules__sqlite_connection_c_getconfig_impl_L2589_thm },
  { id := "c-wp-Python-symtable-c-symtable-new-L390"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_new"]
    statement := "symtable_new satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/symtable.c:390-413"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_new_L390_spec
    thm := some ``c_Python_symtable_c_symtable_new_L390_thm },
  { id := "c-wp-Python-symtable-c-PyST-GetSymbol-L538"
    pyFile := "Python/symtable.c"
    pyFns := ["_PyST_GetSymbol"]
    statement := "_PyST_GetSymbol satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/symtable.c:538-556"
    status := .proven
    prop := ``c_Python_symtable_c__PyST_GetSymbol_L538_spec
    thm := some ``c_Python_symtable_c__PyST_GetSymbol_L538_thm },
  { id := "c-wp-Python-symtable-c-error-at-directive-L579"
    pyFile := "Python/symtable.c"
    pyFns := ["error_at_directive"]
    statement := "error_at_directive satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:579-601"
    status := .proven
    prop := ``c_Python_symtable_c_error_at_directive_L579_spec
    thm := some ``c_Python_symtable_c_error_at_directive_L579_thm },
  { id := "c-wp-Python-symtable-c-is-free-in-any-child-L788"
    pyFile := "Python/symtable.c"
    pyFns := ["is_free_in_any_child"]
    statement := "is_free_in_any_child satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/symtable.c:788-802"
    status := .proven
    prop := ``c_Python_symtable_c_is_free_in_any_child_L788_spec
    thm := some ``c_Python_symtable_c_is_free_in_any_child_L788_thm },
  { id := "c-wp-Python-symtable-c-check-name-L1621"
    pyFile := "Python/symtable.c"
    pyFns := ["check_name"]
    statement := "check_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/symtable.c:1621-1635"
    status := .proven
    prop := ``c_Python_symtable_c_check_name_L1621_spec
    thm := some ``c_Python_symtable_c_check_name_L1621_thm },
  { id := "c-wp-Python-symtable-c-check-keywords-L1638"
    pyFile := "Python/symtable.c"
    pyFns := ["check_keywords"]
    statement := "check_keywords satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:1638-1647"
    status := .proven
    prop := ``c_Python_symtable_c_check_keywords_L1638_spec
    thm := some ``c_Python_symtable_c_check_keywords_L1638_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetMethodStackRef-L1752"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetMethodStackRef"]
    statement := "_PyDict_GetMethodStackRef satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:1752-1795"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetMethodStackRef_L1752_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-HasOnlyStringKeys-L1798"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_HasOnlyStringKeys"]
    statement := "_PyDict_HasOnlyStringKeys satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/dictobject.c:1798-1810"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_spec
    thm := some ``c_Objects_dictobject_c__PyDict_HasOnlyStringKeys_L1798_thm },
  { id := "c-wp-Objects-dictobject-c-dict-new-presized-L2308"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_new_presized"]
    statement := "dict_new_presized satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/dictobject.c:2308-2333"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_new_presized_L2308_spec
    thm := some ``c_Objects_dictobject_c_dict_new_presized_L2308_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-FromItems-L2342"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_FromItems"]
    statement := "_PyDict_FromItems satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/dictobject.c:2342-2377"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_FromItems_L2342_spec
    thm := some ``c_Objects_dictobject_c__PyDict_FromItems_L2342_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-LoadGlobalStackRef-L2668"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_LoadGlobalStackRef"]
    statement := "_PyDict_LoadGlobalStackRef satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:2668-2692"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_spec
    thm := some ``c_Objects_dictobject_c__PyDict_LoadGlobalStackRef_L2668_thm },
  { id := "c-wp-Objects-dictobject-c-delitemif-lock-held-L2982"
    pyFile := "Objects/dictobject.c"
    pyFns := ["delitemif_lock_held"]
    statement := "delitemif_lock_held satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/dictobject.c:2982-3017"
    status := .proven
    prop := ``c_Objects_dictobject_c_delitemif_lock_held_L2982_spec
    thm := some ``c_Objects_dictobject_c_delitemif_lock_held_L2982_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-SizeOf-LockHeld-L5089"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_SizeOf_LockHeld"]
    statement := "_PyDict_SizeOf_LockHeld satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:5089-5104"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_spec
    thm := some ``c_Objects_dictobject_c__PyDict_SizeOf_LockHeld_L5089_thm }
]

end PyLean.CWP.CWave24g
