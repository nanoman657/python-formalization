import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29m

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_sqlite/statement.c:41-113` (`pysqlite_statement_create`). -/
def c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_fn : CFunc :=
  { name := "pysqlite_statement_create"
    pyFile := "Modules/_sqlite/statement.c"
    lineStart := 41
    lineEnd := 113
    params := ["connection", "sql"]
    body := (.seq (.assignLocal "state" (.field (.var "connection") "state")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "sql_cstr" "PyUnicode_AsUTF8AndSize" [(.var "sql"), (.unop .addr (.var "size"))]) (.seq (.ifElse (.binop .eq (.var "sql_cstr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "db" (.field (.var "connection") "db")) (.seq (.callAssign "max_length" "sqlite3_limit" [(.var "db"), (.int 1), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .gt (.var "size") (.var "max_length")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "connection") "DataError"), (.str "query string is too large")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.call "strlen" [(.var "sql_cstr")]) (.var "size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "connection") "ProgrammingError"), (.str "the query contains a null character")])) (.ret (.int 0))) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_prepare_v2" [(.var "db"), (.var "sql_cstr"), (.binop .add (.var "size") (.int 1)), (.unop .addr (.var "stmt")), (.unop .addr (.var "tail"))]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.var "state"), (.var "db")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.call "lstrip_sql" [(.var "tail")]) (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.field (.var "connection") "ProgrammingError"), (.str "You can only execute one statement at a time.")])) .nop) (.seq (.assignLocal "is_dml" (.int 0)) (.seq (.callAssign "p" "lstrip_sql" [(.var "sql_cstr")]) (.seq (.ifElse (.binop .ne (.var "p") (.int 0)) (.assignLocal "is_dml" (.binop .or (.binop .or (.binop .or (.binop .eq (.call "PyOS_mystrnicmp" [(.var "p"), (.str "insert"), (.int 6)]) (.int 0)) (.binop .eq (.call "PyOS_mystrnicmp" [(.var "p"), (.str "update"), (.int 6)]) (.int 0))) (.binop .eq (.call "PyOS_mystrnicmp" [(.var "p"), (.str "delete"), (.int 6)]) (.int 0))) (.binop .eq (.call "PyOS_mystrnicmp" [(.var "p"), (.str "replace"), (.int 7)]) (.int 0)))) .nop) (.seq (.callAssign "self" "_PyObject_GC_New" [(.field (.var "state") "StatementType")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) .nop .nop) (.seq (.assignField (.var "self") "st" (.var "stmt")) (.seq (.assignField (.var "self") "is_dml" (.var "is_dml")) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.call "sqlite3_finalize" [(.var "stmt")]) (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "connection") "InternalError"), (.str "cannot finalize statement")])) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])))) .nop) (.ret (.int 0)))))))))))))))))))))))) }

def c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_spec : Prop :=
  ∀ (h : CHeap) (o_connection : Nat) (a_sql : CVal),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_sql, (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_fn [(CVal.ptr o_connection), a_sql] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_sql, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "sqlite3_limit" [(s_1.2.fields o_connection "db"), (CVal.int 1), (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt CVal.null s_2.1)).truthy = true → ((callCFuncHeap c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_fn [(CVal.ptr o_connection), a_sql] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_fn [(CVal.ptr o_connection), a_sql] h = (CVal.int 0))))

theorem c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_thm : c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_spec := by unfold c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_spec c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/util.c:34-72` (`get_exception_class`). -/
def c_Modules__sqlite_util_c_get_exception_class_L34_fn : CFunc :=
  { name := "get_exception_class"
    pyFile := "Modules/_sqlite/util.c"
    lineStart := 34
    lineEnd := 72
    params := ["state", "errorcode"]
    body := (.switch (.var "errorcode") [(0, (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0)))), (2, .nop), (7, (.ret (.call "PyErr_NoMemory" []))), (1, .nop), (11, (.ret (.field (.var "state") "DatabaseError"))), (18, (.ret (.field (.var "state") "DataError"))), (19, .nop), (21, .nop)] (.ret (.field (.var "state") "DatabaseError"))) }

def c_Modules__sqlite_util_c_get_exception_class_L34_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_errorcode : Int),
    (i_errorcode = 0 → ((callCFuncHeap c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h).exc = none ∧ callCFuncRet c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h = (CVal.int 0))) ∧
    (i_errorcode = 2 → ((callCFuncHeap c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h) = h)) ∧
    (i_errorcode = 7 → (callCFuncRet c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h = CVal.null)) ∧
    (i_errorcode = 1 → ((callCFuncHeap c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h) = h)) ∧
    (i_errorcode = 11 → (callCFuncRet c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h = (h.fields o_state "DatabaseError"))) ∧
    (i_errorcode = 18 → (callCFuncRet c_Modules__sqlite_util_c_get_exception_class_L34_fn [(CVal.ptr o_state), (CVal.int i_errorcode)] h = (h.fields o_state "DataError")))

theorem c_Modules__sqlite_util_c_get_exception_class_L34_thm : c_Modules__sqlite_util_c_get_exception_class_L34_spec := by unfold c_Modules__sqlite_util_c_get_exception_class_L34_spec c_Modules__sqlite_util_c_get_exception_class_L34_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:654-681` (`state_getslice`). -/
def c_Modules__sre_sre_c_state_getslice_L654_fn : CFunc :=
  { name := "state_getslice"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 654
    lineEnd := 681
    params := ["state", "index", "string", "empty"]
    body := (.seq (.assignLocal "index" (.binop .mul (.binop .sub (.var "index") (.int 1)) (.int 2))) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .eq (.var "string") (.unop .addr (.opaque "Py_None" []))) (.binop .ge (.var "index") (.field (.var "state") "lastmark"))) (.unop .not (.index (.field (.var "state") "mark") (.var "index")))) (.unop .not (.index (.field (.var "state") "mark") (.binop .add (.var "index") (.int 1))))) (.ifElse (.var "empty") (.assignLocal "i" (.int 0)) (.ret (.unop .addr (.opaque "Py_None" [])))) (.seq (.assignLocal "i" (.binop .div (.binop .sub (.index (.field (.var "state") "mark") (.var "index")) (.field (.var "state") "beginning")) (.field (.var "state") "charsize"))) (.seq (.assignLocal "j" (.binop .div (.binop .sub (.index (.field (.var "state") "mark") (.binop .add (.var "index") (.int 1))) (.field (.var "state") "beginning")) (.field (.var "state") "charsize"))) (.ifElse (.binop .gt (.var "i") (.var "j")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "The span of capturing group is wrong, please report a bug for the re module.")])) (.ret (.int 0))) .nop)))) (.ret (.call "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.var "i"), (.var "j")])))) }

def c_Modules__sre_sre_c_state_getslice_L654_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_index : Int) (a_string : CVal) (a_empty : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_string (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .ge (evalBinOp .mul (evalBinOp .sub (CVal.int i_index) (CVal.int 1)) (CVal.int 2)) (h.fields o_state "lastmark"))) (evalUnOp .not (indexVal h (h.fields o_state "mark") (evalBinOp .mul (evalBinOp .sub (CVal.int i_index) (CVal.int 1)) (CVal.int 2))))) (evalUnOp .not (indexVal h (h.fields o_state "mark") (evalBinOp .add (evalBinOp .mul (evalBinOp .sub (CVal.int i_index) (CVal.int 1)) (CVal.int 2)) (CVal.int 1)))))).truthy = true → (a_empty).truthy = false → (callCFuncRet c_Modules__sre_sre_c_state_getslice_L654_fn [(CVal.ptr o_state), (CVal.int i_index), a_string, a_empty] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Modules__sre_sre_c_state_getslice_L654_thm : c_Modules__sre_sre_c_state_getslice_L654_spec := by unfold c_Modules__sre_sre_c_state_getslice_L654_spec c_Modules__sre_sre_c_state_getslice_L654_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1075-1166` (`_sre_SRE_Pattern_split_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_fn (fuel : Nat) : CFunc :=
  { name := "_sre_SRE_Pattern_split_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1075
    lineEnd := 1166
    params := ["self", "string", "maxsplit"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.var "state")), (.var "self"), (.var "string"), (.int 0), (.int 9223372036854775807)])) (.ret (.int 0)) .nop) (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "list")) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0))) .nop) (.seq (.assignLocal "n" (.int 0)) (.seq (.assignLocal "last" (.field (.var "state") "start")) (.seq (.whileLoop fuel (.binop .or (.unop .not (.var "maxsplit")) (.binop .lt (.var "n") (.var "maxsplit"))) (.seq (.exprStmt (.call "state_reset" [(.unop .addr (.var "state"))])) (.seq (.assignField (.var "state") "ptr" (.field (.var "state") "start")) (.seq (.callAssign "status" "sre_search" [(.unop .addr (.var "state")), (.field (.var "self") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.ifElse (.binop .le (.var "status") (.int 0)) (.seq (.ifElse (.binop .eq (.var "status") (.int 0)) .nop .nop) (.exprStmt (.call "pattern_error" [(.var "status")]))) .nop) (.seq (.callAssign "item" "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.binop .div (.binop .sub (.var "last") (.field (.unop .addr (.var "state")) "beginning")) (.field (.unop .addr (.var "state")) "charsize")), (.binop .div (.binop .sub (.field (.var "state") "start") (.field (.unop .addr (.var "state")) "beginning")) (.field (.unop .addr (.var "state")) "charsize"))]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "self") "groups")) (.seq (.seq (.callAssign "item" "state_getslice" [(.unop .addr (.var "state")), (.binop .add (.var "i") (.int 1)), (.var "string"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "n" (.binop .add (.var "n") (.int 1))) (.seq (.assignField (.var "state") "must_advance" (.binop .eq (.field (.var "state") "ptr") (.field (.var "state") "start"))) (.assignLocal "last" (.field (.var "state") "ptr")))))))))))))))) (.seq (.callAssign "item" "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.binop .div (.binop .sub (.var "last") (.field (.unop .addr (.var "state")) "beginning")) (.field (.unop .addr (.var "state")) "charsize")), (.field (.var "state") "endpos")]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.seq (.ret (.var "list")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0)))))))))))))))))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_string : CVal) (a_maxsplit : CVal),
    (let s_1 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, (CVal.int 0), (CVal.int 9223372036854775807)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_fn (fuel + 2)) [(CVal.ptr o_self), a_string, a_maxsplit] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, (CVal.int 0), (CVal.int 9223372036854775807)] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_fn (fuel + 2)) [(CVal.ptr o_self), a_string, a_maxsplit] h = (CVal.int 0))))

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_spec c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1169-1223` (`compile_template`). -/
def c_Modules__sre_sre_c_compile_template_L1169_fn : CFunc :=
  { name := "compile_template"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1169
    lineEnd := 1223
    params := ["module_state", "pattern", "template"]
    body := (.seq (.assignLocal "func" (.field (.var "module_state") "compile_template")) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.callAssign "func" "PyImport_ImportModuleAttrString" [(.str "re"), (.str "_compile_template")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "module_state") "compile_template"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "func")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "pattern"), (.var "template")])) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "func"), (.var "args"), (.int 2), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "result") (.int 0)) (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")])) (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "template")]), (.binop .shl (.int 1) (.int 28))]) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "template"), (.unop .addr (.var "PyUnicode_Type"))]))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.callAssign "template" "_PyUnicode_Copy" [(.var "template")])) (.ifElse (.binop .and (.call "PyObject_CheckBuffer" [(.var "template")]) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "template"), (.unop .addr (.var "PyBytes_Type"))]))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.callAssign "template" "PyBytes_FromObject" [(.var "template")])) (.ret (.int 0)))) (.seq (.ifElse (.binop .eq (.var "template") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignIndex (.var "args") (.int 1) (.var "template")) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "func"), (.var "args"), (.int 2), (.int 0)]) (.exprStmt (.call "Py_DECREF" [(.var "template")])))))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "result") (.int 0)) (.binop .ne (.call "_Py_TYPE_impl" [(.var "result")]) (.field (.var "module_state") "Template_Type"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "the result of compiling a replacement string is %.200s"), (.field (.call "_Py_TYPE_impl" [(.var "result")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.ret (.var "result")))))))) }

def c_Modules__sre_sre_c_compile_template_L1169_spec : Prop :=
  ∀ (h : CHeap) (o_module_state : Nat) (a_pattern : CVal) (a_template : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "re"), (CVal.str "_compile_template")] h; (((evalBinOp .eq (h.fields o_module_state "compile_template") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_compile_template_L1169_fn [(CVal.ptr o_module_state), a_pattern, a_template] h = (CVal.int 0))))

theorem c_Modules__sre_sre_c_compile_template_L1169_thm : c_Modules__sre_sre_c_compile_template_L1169_spec := by unfold c_Modules__sre_sre_c_compile_template_L1169_spec c_Modules__sre_sre_c_compile_template_L1169_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1228-1420` (`pattern_subx`). -/
def c_Modules__sre_sre_c_pattern_subx_L1228_fn (fuel : Nat) : CFunc :=
  { name := "pattern_subx"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1228
    lineEnd := 1420
    params := ["module_state", "self", "ptemplate", "string", "count", "subn"]
    body := (.seq (.ifElse (.call "PyCallable_Check" [(.var "ptemplate")]) (.seq (.callAssign "filter" "_Py_NewRef" [(.var "ptemplate")]) (.assignLocal "filter_type" (.int 2))) (.seq (.assignField (.var "view") "buf" (.int 0)) (.seq (.callAssign "ptr" "getstring" [(.var "ptemplate"), (.unop .addr (.var "n")), (.unop .addr (.var "isbytes")), (.unop .addr (.var "charsize")), (.unop .addr (.var "view"))]) (.seq (.ifElse (.var "ptr") (.ifElse (.binop .eq (.var "charsize") (.int 1)) (.assignLocal "literal" (.binop .eq (.call "memchr" [(.var "ptr"), (.int 92), (.var "n")]) (.int 0))) (.assignLocal "literal" (.binop .eq (.call "PyUnicode_FindChar" [(.var "ptemplate"), (.int 92), (.int 0), (.var "n"), (.int 1)]) (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "literal" (.int 0)))) (.seq (.ifElse (.field (.var "view") "buf") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) .nop) (.ifElse (.var "literal") (.seq (.callAssign "filter" "_Py_NewRef" [(.var "ptemplate")]) (.assignLocal "filter_type" (.int 0))) (.seq (.callAssign "filter" "compile_template" [(.var "module_state"), (.var "self"), (.var "ptemplate")]) (.seq (.ifElse (.unop .not (.var "filter")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.call "_Py_SIZE_impl" [(.var "filter")]) (.int 0)) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "filter"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.field (.var "filter") "literal")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.assignLocal "filter_type" (.int 0))) (.assignLocal "filter_type" (.int 1)))))))))))) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.var "state")), (.var "self"), (.var "string"), (.int 0), (.int 9223372036854775807)])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filter")])) (.ret (.int 0))) .nop) (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "list")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filter")])) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "n" (.int 0)) (.seq (.whileLoop fuel (.binop .or (.unop .not (.var "count")) (.binop .lt (.var "n") (.var "count"))) (.seq (.exprStmt (.call "state_reset" [(.unop .addr (.var "state"))])) (.seq (.assignField (.var "state") "ptr" (.field (.var "state") "start")) (.seq (.callAssign "status" "sre_search" [(.unop .addr (.var "state")), (.field (.var "self") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.ifElse (.binop .le (.var "status") (.int 0)) (.seq (.ifElse (.binop .eq (.var "status") (.int 0)) .nop .nop) (.exprStmt (.call "pattern_error" [(.var "status")]))) .nop) (.seq (.assignLocal "b" (.binop .div (.binop .sub (.field (.var "state") "start") (.field (.unop .addr (.var "state")) "beginning")) (.field (.unop .addr (.var "state")) "charsize"))) (.seq (.assignLocal "e" (.binop .div (.binop .sub (.field (.var "state") "ptr") (.field (.unop .addr (.var "state")) "beginning")) (.field (.unop .addr (.var "state")) "charsize"))) (.seq (.ifElse (.binop .lt (.var "i") (.var "b")) (.seq (.callAssign "item" "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.var "i"), (.var "b")]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop))))) .nop) (.seq (.ifElse (.binop .ne (.var "filter_type") (.int 0)) (.seq (.callAssign "match" "pattern_new_match" [(.var "module_state"), (.var "self"), (.unop .addr (.var "state")), (.int 1)]) (.seq (.ifElse (.unop .not (.var "match")) .nop .nop) (.seq (.ifElse (.binop .eq (.var "filter_type") (.int 1)) (.callAssign "item" "expand_template" [(.var "filter"), (.var "match")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "item" "PyObject_CallOneArg" [(.var "filter"), (.var "match")]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "match")])) (.ifElse (.unop .not (.var "item")) .nop .nop))))) (.callAssign "item" "_Py_NewRef" [(.var "filter")])) (.seq (.ifElse (.binop .ne (.var "item") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop))) .nop) (.seq (.assignLocal "i" (.var "e")) (.seq (.assignLocal "n" (.binop .add (.var "n") (.int 1))) (.seq (.assignField (.var "state") "must_advance" (.binop .eq (.field (.var "state") "ptr") (.field (.var "state") "start"))) (.assignField (.var "state") "start" (.field (.var "state") "ptr")))))))))))))))) (.seq (.ifElse (.binop .lt (.var "i") (.field (.var "state") "endpos")) (.seq (.callAssign "item" "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.var "i"), (.field (.var "state") "endpos")]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.callAssign "status" "PyList_Append" [(.var "list"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "status") (.int 0)) .nop .nop))))) .nop) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filter")])) (.seq (.callAssign "joiner" "getslice" [(.field (.var "state") "isbytes"), (.field (.var "state") "beginning"), (.var "string"), (.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.var "joiner")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "PyList_GET_SIZE" [(.var "list")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.assignLocal "item" (.var "joiner"))) (.seq (.ifElse (.field (.var "state") "isbytes") (.callAssign "item" "PyBytes_Join" [(.var "joiner"), (.var "list")]) (.callAssign "item" "PyUnicode_Join" [(.var "joiner"), (.var "list")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "joiner")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ifElse (.unop .not (.var "item")) (.ret (.int 0)) .nop))))) (.seq (.ifElse (.var "subn") (.ret (.call "Py_BuildValue" [(.str "Nn"), (.var "item"), (.var "n")])) .nop) (.seq (.ret (.var "item")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filter")])) (.ret (.int 0))))))))))))))))))) }

def c_Modules__sre_sre_c_pattern_subx_L1228_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module_state : CVal) (o_self : Nat) (a_ptemplate : CVal) (a_string : CVal) (a_count : CVal) (a_subn : CVal),
    (let s_1 := defaultCEnv "PyCallable_Check" [a_ptemplate] h; let s_2 := defaultCEnv "_Py_NewRef" [a_ptemplate] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, (CVal.int 0), (CVal.int 9223372036854775807)] s_2.2; ((s_1.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c_pattern_subx_L1228_fn (fuel + 2)) [a_module_state, (CVal.ptr o_self), a_ptemplate, a_string, a_count, a_subn] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_ptemplate] h; let s_2 := defaultCEnv "_Py_NewRef" [a_ptemplate] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, (CVal.int 0), (CVal.int 9223372036854775807)] s_2.2; let s_4 := defaultCEnv "PyList_New" [(CVal.int 0)] s_3.2; ((s_1.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c_pattern_subx_L1228_fn (fuel + 2)) [a_module_state, (CVal.ptr o_self), a_ptemplate, a_string, a_count, a_subn] h = (CVal.int 0))))

theorem c_Modules__sre_sre_c_pattern_subx_L1228_thm : c_Modules__sre_sre_c_pattern_subx_L1228_spec := by unfold c_Modules__sre_sre_c_pattern_subx_L1228_spec c_Modules__sre_sre_c_pattern_subx_L1228_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1520-1598` (`pattern_repr`). -/
def c_Modules__sre_sre_c_pattern_repr_L1520_fn (fuel : Nat) : CFunc :=
  { name := "pattern_repr"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1520
    lineEnd := 1598
    params := ["self"]
    body := (.seq (.assignLocal "flag_names" (.opaque "init_list" [(.opaque "init_list" [(.str "re.IGNORECASE"), (.int 2)]), (.opaque "init_list" [(.str "re.LOCALE"), (.int 4)]), (.opaque "init_list" [(.str "re.MULTILINE"), (.int 8)]), (.opaque "init_list" [(.str "re.DOTALL"), (.int 16)])])) (.seq (.assignLocal "obj" (.var "self")) (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "flags" (.field (.var "obj") "flags")) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "obj") "isbytes") (.int 0)) (.binop .eq (.binop .band (.var "flags") (.binop .bor (.binop .bor (.int 4) (.int 32)) (.int 256))) (.int 32))) (.assignLocal "flags" (.binop .band (.var "flags") (.unop .bnot (.int 32)))) .nop) (.seq (.callAssign "flag_items" "PyList_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "flag_items")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.ifElse (.binop .band (.var "flags") (.field (.index (.var "flag_names") (.var "i")) "value")) (.seq (.callAssign "item" "PyUnicode_FromString" [(.field (.index (.var "flag_names") (.var "i")) "name")]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.var "flag_items"), (.var "item")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "item")])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item")])) (.assignLocal "flags" (.binop .band (.var "flags") (.unop .bnot (.field (.index (.var "flag_names") (.var "i")) "value")))))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.var "flags") (.seq (.callAssign "item" "PyUnicode_FromFormat" [(.str "0x%x"), (.var "flags")]) (.seq (.ifElse (.unop .not (.var "item")) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.var "flag_items"), (.var "item")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "item")])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "item")]))))) .nop) (.seq (.ifElse (.binop .gt (.call "PyList_Size" [(.var "flag_items")]) (.int 0)) (.seq (.callAssign "sep" "PyUnicode_FromString" [(.str "|")]) (.seq (.ifElse (.unop .not (.var "sep")) .nop .nop) (.seq (.callAssign "flags_result" "PyUnicode_Join" [(.var "sep"), (.var "flag_items")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sep")])) (.seq (.ifElse (.unop .not (.var "flags_result")) .nop .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "re.compile(%.200R, %S)"), (.field (.var "obj") "pattern"), (.var "flags_result")]) (.exprStmt (.call "Py_DECREF" [(.var "flags_result")])))))))) (.callAssign "result" "PyUnicode_FromFormat" [(.str "re.compile(%.200R)"), (.field (.var "obj") "pattern")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flag_items")])) (.ret (.var "result"))))))))))))) }

def c_Modules__sre_sre_c_pattern_repr_L1520_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .and (evalBinOp .eq (h.fields o_self "isbytes") (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (h.fields o_self "flags") (evalBinOp .bor (evalBinOp .bor (CVal.int 4) (CVal.int 32)) (CVal.int 256))) (CVal.int 32)))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c_pattern_repr_L1520_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__sre_sre_c_pattern_repr_L1520_thm : c_Modules__sre_sre_c_pattern_repr_L1520_spec := by unfold c_Modules__sre_sre_c_pattern_repr_L1520_spec c_Modules__sre_sre_c_pattern_repr_L1520_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1627-1710` (`_sre_compile_impl`). -/
def c_Modules__sre_sre_c__sre_compile_impl_L1627_fn (fuel : Nat) : CFunc :=
  { name := "_sre_compile_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1627
    lineEnd := 1710
    params := ["module", "pattern", "flags", "code", "groups", "groupindex", "indexgroup"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.var "module")]) (.seq (.callAssign "n" "PyList_GET_SIZE" [(.var "code")]) (.seq (.callAssign "self" "_PyObject_GC_NewVar" [(.field (.var "module_state") "Pattern_Type"), (.var "n")]) (.seq (.ifElse (.unop .not (.var "self")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.seq (.assignField (.var "self") "pattern" (.int 0)) (.seq (.assignField (.var "self") "groupindex" (.int 0)) (.seq (.assignField (.var "self") "indexgroup" (.int 0)) (.seq (.assignField (.var "self") "codesize" (.var "n")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "o" (.index (.field (.var "code") "ob_item") (.var "i"))) (.seq (.callAssign "value" "PyLong_AsUnsignedLong" [(.var "o")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) .nop .nop) (.seq (.assignIndex (.field (.var "self") "code") (.var "i") (.var "value")) (.ifElse (.binop .ne (.index (.field (.var "self") "code") (.var "i")) (.var "value")) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "regular expression code size limit exceeded")])) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "pattern") (.unop .addr (.opaque "Py_None" []))) (.assignField (.var "self") "isbytes" (.unop .neg (.int 1))) (.seq (.assignField (.var "view") "buf" (.int 0)) (.seq (.ifElse (.unop .not (.call "getstring" [(.var "pattern"), (.unop .addr (.var "p_length")), (.unop .addr (.field (.var "self") "isbytes")), (.unop .addr (.var "charsize")), (.unop .addr (.var "view"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.ifElse (.field (.var "view") "buf") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) .nop)))) (.seq (.assignField (.var "self") "pattern" (.call "_Py_NewRef" [(.var "pattern")])) (.seq (.assignField (.var "self") "flags" (.var "flags")) (.seq (.assignField (.var "self") "groups" (.var "groups")) (.seq (.ifElse (.binop .gt (.call "PyDict_GET_SIZE" [(.var "groupindex")]) (.int 0)) (.seq (.assignField (.var "self") "groupindex" (.call "_Py_NewRef" [(.var "groupindex")])) (.ifElse (.binop .gt (.call "PyTuple_GET_SIZE" [(.var "indexgroup")]) (.int 0)) (.assignField (.var "self") "indexgroup" (.call "_Py_NewRef" [(.var "indexgroup")])) .nop)) .nop) (.seq (.ifElse (.unop .not (.call "_validate" [(.var "self")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.ret (.var "self")))))))))))))))))))) }

def c_Modules__sre_sre_c__sre_compile_impl_L1627_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_pattern : CVal) (a_flags : CVal) (o_code : Nat) (a_groups : CVal) (a_groupindex : CVal) (a_indexgroup : CVal),
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_code)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Pattern_Type"), s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_compile_impl_L1627_fn (fuel + 2)) [a_module, a_pattern, a_flags, (CVal.ptr o_code), a_groups, a_groupindex, a_indexgroup] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_code)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Pattern_Type"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyObject_GC_Track" [s_3.1] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "weakreflist" (CVal.int 0)) s_3.1 "pattern" (CVal.int 0)) s_3.1 "groupindex" (CVal.int 0)) s_3.1 "indexgroup" (CVal.int 0)) s_3.1 "codesize" s_2.1); let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (s_5.1).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_compile_impl_L1627_fn (fuel + 2)) [a_module, a_pattern, a_flags, (CVal.ptr o_code), a_groups, a_groupindex, a_indexgroup] h = (CVal.int 0))))

theorem c_Modules__sre_sre_c__sre_compile_impl_L1627_thm : c_Modules__sre_sre_c__sre_compile_impl_L1627_spec := by unfold c_Modules__sre_sre_c__sre_compile_impl_L1627_spec c_Modules__sre_sre_c__sre_compile_impl_L1627_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1843-1926` (`_validate_charset`). -/
def c_Modules__sre_sre_c__validate_charset_L1843_fn (fuel : Nat) : CFunc :=
  { name := "_validate_charset"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1843
    lineEnd := 1926
    params := ["code", "end"]
    body := (.seq (.whileLoop fuel (.binop .lt (.var "code") (.var "end")) (.seq (.seq (.ifElse (.binop .ge (.var "code") (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "op" (.unop .deref (.binop .add (.var "code") (.int 1))))) (.switch (.var "op") [(21, .nop), (16, (.seq (.ifElse (.binop .ge (.var "code") (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "arg" (.unop .deref (.binop .add (.var "code") (.int 1)))))), (22, (.seq (.ifElse (.binop .ge (.var "code") (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "arg" (.unop .deref (.binop .add (.var "code") (.int 1)))))), (9, (.seq (.assignLocal "offset" (.binop .div (.int 256) (.binop .mul (.int 8) (.opaque "sizeof_Py_UCS4" [])))) (.seq (.ifElse (.binop .gt (.var "offset") (.binop .sub (.var "end") (.var "code"))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "code" (.binop .add (.var "code") (.var "offset")))))), (10, (.seq (.seq (.ifElse (.binop .ge (.var "code") (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "arg" (.unop .deref (.binop .add (.var "code") (.int 1))))) (.seq (.assignLocal "offset" (.binop .div (.int 256) (.opaque "sizeof_Py_UCS4" []))) (.seq (.ifElse (.binop .gt (.var "offset") (.binop .sub (.var "end") (.var "code"))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 256)) (.seq (.ifElse (.binop .ge (.index (.var "code") (.var "i")) (.var "arg")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "code" (.binop .add (.var "code") (.var "offset"))) (.seq (.assignLocal "offset" (.binop .mul (.var "arg") (.binop .div (.int 256) (.binop .mul (.int 8) (.opaque "sizeof_Py_UCS4" []))))) (.seq (.ifElse (.binop .gt (.var "offset") (.binop .sub (.var "end") (.var "code"))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "code" (.binop .add (.var "code") (.var "offset"))))))))))), (8, (.seq (.seq (.ifElse (.binop .ge (.var "code") (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "arg" (.unop .deref (.binop .add (.var "code") (.int 1))))) (.switch (.var "arg") [(0, .nop)] (.ret (.unop .neg (.int 1))))))] (.ret (.unop .neg (.int 1)))))) (.ret (.int 0))) }

def c_Modules__sre_sre_c__validate_charset_L1843_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (a_end : CVal),
    (((evalBinOp .lt (CVal.ptr o_code) a_end)).truthy = false → (callCFuncRet (c_Modules__sre_sre_c__validate_charset_L1843_fn (fuel + 2)) [(CVal.ptr o_code), a_end] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.ptr o_code) a_end)).truthy = true → ((evalBinOp .ge (CVal.ptr o_code) a_end)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__validate_charset_L1843_fn (fuel + 2)) [(CVal.ptr o_code), a_end] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__sre_sre_c__validate_charset_L1843_thm : c_Modules__sre_sre_c__validate_charset_L1843_spec := by unfold c_Modules__sre_sre_c__validate_charset_L1843_spec c_Modules__sre_sre_c__validate_charset_L1843_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2726-2798` (`pattern_new_match`). -/
def c_Modules__sre_sre_c_pattern_new_match_L2726_fn (fuel : Nat) : CFunc :=
  { name := "pattern_new_match"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2726
    lineEnd := 2798
    params := ["module_state", "pattern", "state", "status"]
    body := (.seq (.ifElse (.binop .gt (.var "status") (.int 0)) (.seq (.callAssign "match" "_PyObject_GC_NewVar" [(.field (.var "module_state") "Match_Type"), (.binop .mul (.int 2) (.binop .add (.field (.var "pattern") "groups") (.int 1)))]) (.seq (.ifElse (.unop .not (.var "match")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "pattern")])) (.seq (.assignField (.var "match") "pattern" (.var "pattern")) (.seq (.assignField (.var "match") "string" (.call "_Py_NewRef" [(.field (.var "state") "string")])) (.seq (.assignField (.var "match") "regs" (.int 0)) (.seq (.assignField (.var "match") "groups" (.binop .add (.field (.var "pattern") "groups") (.int 1))) (.seq (.assignLocal "base" (.field (.var "state") "beginning")) (.seq (.assignLocal "n" (.field (.var "state") "charsize")) (.seq (.assignIndex (.field (.var "match") "mark") (.int 0) (.binop .div (.binop .sub (.field (.var "state") "start") (.var "base")) (.var "n"))) (.seq (.assignIndex (.field (.var "match") "mark") (.int 1) (.binop .div (.binop .sub (.field (.var "state") "ptr") (.var "base")) (.var "n"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "pattern") "groups")) (.seq (.ifElse (.binop .and (.binop .and (.binop .le (.binop .add (.var "j") (.int 1)) (.field (.var "state") "lastmark")) (.index (.field (.var "state") "mark") (.var "j"))) (.index (.field (.var "state") "mark") (.binop .add (.var "j") (.int 1)))) (.seq (.assignIndex (.field (.var "match") "mark") (.binop .add (.var "j") (.int 2)) (.binop .div (.binop .sub (.index (.field (.var "state") "mark") (.var "j")) (.var "base")) (.var "n"))) (.seq (.assignIndex (.field (.var "match") "mark") (.binop .add (.var "j") (.int 3)) (.binop .div (.binop .sub (.index (.field (.var "state") "mark") (.binop .add (.var "j") (.int 1))) (.var "base")) (.var "n"))) (.ifElse (.binop .gt (.index (.field (.var "match") "mark") (.binop .add (.var "j") (.int 2))) (.index (.field (.var "match") "mark") (.binop .add (.var "j") (.int 3)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "The span of capturing group is wrong, please report a bug for the re module.")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "match")])) (.ret (.int 0)))) .nop))) (.assignIndex (.field (.var "match") "mark") (.binop .add (.var "j") (.int 2)) (.unop .neg (.int 1)))) (.exprStmt (.opaque "CompoundAssignOperator" []))))) (.seq (.assignField (.var "match") "pos" (.field (.var "state") "pos")) (.seq (.assignField (.var "match") "endpos" (.field (.var "state") "endpos")) (.seq (.assignField (.var "match") "lastindex" (.field (.var "state") "lastindex")) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "match")])) (.ret (.var "match")))))))))))))))))) (.ifElse (.binop .eq (.var "status") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop)) (.seq (.exprStmt (.call "pattern_error" [(.var "status")])) (.ret (.int 0)))) }

def c_Modules__sre_sre_c_pattern_new_match_L2726_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_module_state : Nat) (o_pattern : Nat) (o_state : Nat) (a_status : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(h.fields o_module_state "Match_Type"), (evalBinOp .mul (CVal.int 2) (evalBinOp .add (h.fields o_pattern "groups") (CVal.int 1)))] h; (((evalBinOp .gt a_status (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c_pattern_new_match_L2726_fn (fuel + 2)) [(CVal.ptr o_module_state), (CVal.ptr o_pattern), (CVal.ptr o_state), a_status] h = (CVal.int 0)))) ∧
    (((evalBinOp .gt a_status (CVal.int 0))).truthy = false → ((evalBinOp .eq a_status (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sre_sre_c_pattern_new_match_L2726_fn (fuel + 2)) [(CVal.ptr o_module_state), (CVal.ptr o_pattern), (CVal.ptr o_state), a_status] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .gt a_status (CVal.int 0))).truthy = false → ((evalBinOp .eq a_status (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sre_sre_c_pattern_new_match_L2726_fn (fuel + 2)) [(CVal.ptr o_module_state), (CVal.ptr o_pattern), (CVal.ptr o_state), a_status] h = (CVal.int 0)))

theorem c_Modules__sre_sre_c_pattern_new_match_L2726_thm : c_Modules__sre_sre_c_pattern_new_match_L2726_spec := by unfold c_Modules__sre_sre_c_pattern_new_match_L2726_spec c_Modules__sre_sre_c_pattern_new_match_L2726_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2916-2954` (`_sre_SRE_Scanner_search_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_fn : CFunc :=
  { name := "_sre_SRE_Scanner_search_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2916
    lineEnd := 2954
    params := ["self", "cls"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.seq (.assignLocal "state" (.unop .addr (.field (.var "self") "state"))) (.seq (.ifElse (.unop .not (.call "scanner_begin" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "state") "start") (.int 0)) (.seq (.exprStmt (.call "scanner_end" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.seq (.exprStmt (.call "state_reset" [(.var "state")])) (.seq (.assignField (.var "state") "ptr" (.field (.var "state") "start")) (.seq (.callAssign "status" "sre_search" [(.var "state"), (.field (.field (.var "self") "pattern") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "scanner_end" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.callAssign "match" "pattern_new_match" [(.var "module_state"), (.field (.var "self") "pattern"), (.var "state"), (.var "status")]) (.seq (.ifElse (.binop .eq (.var "status") (.int 0)) (.assignField (.var "state") "start" (.int 0)) (.seq (.assignField (.var "state") "must_advance" (.binop .eq (.field (.var "state") "ptr") (.field (.var "state") "start"))) (.assignField (.var "state") "start" (.field (.var "state") "ptr")))) (.seq (.exprStmt (.call "scanner_end" [(.var "self")])) (.ret (.var "match"))))))))))))) }

def c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "scanner_begin" [(CVal.ptr o_self)] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "scanner_begin" [(CVal.ptr o_self)] s_2.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq (fieldVal s_3.2 (evalUnOp .addr (s_2.2.fields o_self "state")) "start") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_fn [(CVal.ptr o_self), a_cls] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_thm : c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_spec c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:3114-3160` (`pattern_richcompare`). -/
def c_Modules__sre_sre_c_pattern_richcompare_L3114_fn : CFunc :=
  { name := "pattern_richcompare"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 3114
    lineEnd := 3160
    params := ["lefto", "righto", "op"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "lefto")]) (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "tp")])]) (.seq (.ifElse (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "righto"), (.field (.var "module_state") "Pattern_Type")])) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.binop .eq (.var "lefto") (.var "righto")) (.ret (.call "PyBool_FromLong" [(.binop .eq (.var "op") (.int 2))])) .nop) (.seq (.assignLocal "left" (.var "lefto")) (.seq (.assignLocal "right" (.var "righto")) (.seq (.assignLocal "cmp" (.binop .and (.binop .and (.binop .eq (.field (.var "left") "flags") (.field (.var "right") "flags")) (.binop .eq (.field (.var "left") "isbytes") (.field (.var "right") "isbytes"))) (.binop .eq (.field (.var "left") "codesize") (.field (.var "right") "codesize")))) (.seq (.ifElse (.var "cmp") (.assignLocal "cmp" (.binop .eq (.call "memcmp" [(.field (.var "left") "code"), (.field (.var "right") "code"), (.binop .mul (.opaque "sizeof_" []) (.field (.var "left") "codesize"))]) (.int 0))) .nop) (.seq (.ifElse (.var "cmp") (.seq (.callAssign "cmp" "PyObject_RichCompareBool" [(.field (.var "left") "pattern"), (.field (.var "right") "pattern"), (.int 2)]) (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.assignLocal "cmp" (.unop .not (.var "cmp"))) .nop) (.ret (.call "PyBool_FromLong" [(.var "cmp")]))))))))))))) }

def c_Modules__sre_sre_c_pattern_richcompare_L3114_spec : Prop :=
  ∀ (h : CHeap) (o_lefto : Nat) (o_righto : Nat) (a_op : CVal),
    (((evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3)))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_richcompare_L3114_fn [(CVal.ptr o_lefto), (CVal.ptr o_righto), a_op] h = (evalUnOp .addr CVal.null))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_lefto)] h; let s_2 := defaultCEnv "PyType_GetModule" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_sre_module_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_righto), (fieldVal s_3.2 s_3.1 "Pattern_Type")] s_3.2; (((evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3)))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_richcompare_L3114_fn [(CVal.ptr o_lefto), (CVal.ptr o_righto), a_op] h = (evalUnOp .addr CVal.null))))

theorem c_Modules__sre_sre_c_pattern_richcompare_L3114_thm : c_Modules__sre_sre_c_pattern_richcompare_L3114_spec := by unfold c_Modules__sre_sre_c_pattern_richcompare_L3114_spec c_Modules__sre_sre_c_pattern_richcompare_L3114_fn; c_wp_loop

/-- Mirror of `Modules/_stat.c:293-320` (`_PyLong_AsMode_t`). -/
def c_Modules__stat_c__PyLong_AsMode_t_L293_fn : CFunc :=
  { name := "_PyLong_AsMode_t"
    pyFile := "Modules/_stat.c"
    lineStart := 293
    lineEnd := 320
    params := ["op"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 24))]) (.callAssign "value" "PyLong_AsUnsignedLong" [(.var "op")]) (.seq (.callAssign "op" "PyNumber_Index" [(.var "op")]) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "value" "PyLong_AsUnsignedLong" [(.var "op")]) (.exprStmt (.call "Py_DECREF" [(.var "op")])))))) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "mode" (.var "value")) (.seq (.ifElse (.binop .ne (.var "mode") (.var "value")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "mode out of range")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "mode")))))) }

def c_Modules__stat_c__PyLong_AsMode_t_L293_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "PyNumber_Index" [a_op] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__stat_c__PyLong_AsMode_t_L293_fn [a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "PyLong_AsUnsignedLong" [a_op] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = true → (callCFuncRet c_Modules__stat_c__PyLong_AsMode_t_L293_fn [a_op] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__stat_c__PyLong_AsMode_t_L293_thm : c_Modules__stat_c__PyLong_AsMode_t_L293_spec := by unfold c_Modules__stat_c__PyLong_AsMode_t_L293_spec c_Modules__stat_c__PyLong_AsMode_t_L293_fn; c_wp_loop

/-- Mirror of `Modules/_stat.c:404-421` (`filetype`). -/
def c_Modules__stat_c_filetype_L404_fn : CFunc :=
  { name := "filetype"
    pyFile := "Modules/_stat.c"
    lineStart := 404
    lineEnd := 421
    params := ["mode"]
    body := (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 32768)) (.ret (.int 45)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 16384)) (.ret (.int 100)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 40960)) (.ret (.int 108)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 24576)) (.ret (.int 98)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 8192)) (.ret (.int 99)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 4096)) (.ret (.int 112)) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "mode") (.int 61440)) (.int 49152)) (.ret (.int 115)) .nop) (.seq (.ifElse (.int 0) (.ret (.int 68)) .nop) (.seq (.ifElse (.int 0) (.ret (.int 80)) .nop) (.seq (.ifElse (.int 0) (.ret (.int 119)) .nop) (.ret (.int 63)))))))))))) }

def c_Modules__stat_c_filetype_L404_spec : Prop :=
  ∀ (h : CHeap) (a_mode : CVal),
    (((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 32768))).truthy = true → (callCFuncRet c_Modules__stat_c_filetype_L404_fn [a_mode] h = (CVal.int 45))) ∧
    (((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 32768))).truthy = false → ((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 16384))).truthy = true → (callCFuncRet c_Modules__stat_c_filetype_L404_fn [a_mode] h = (CVal.int 100))) ∧
    (((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 32768))).truthy = false → ((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 16384))).truthy = false → ((evalBinOp .eq (evalBinOp .band a_mode (CVal.int 61440)) (CVal.int 40960))).truthy = true → (callCFuncRet c_Modules__stat_c_filetype_L404_fn [a_mode] h = (CVal.int 108)))

theorem c_Modules__stat_c_filetype_L404_thm : c_Modules__stat_c_filetype_L404_spec := by unfold c_Modules__stat_c_filetype_L404_spec c_Modules__stat_c_filetype_L404_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1503-1564` (`local_new`). -/
def c_Modules__threadmodule_c_local_new_L1503_fn : CFunc :=
  { name := "local_new"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1503
    lineEnd := 1564
    params := ["type", "args", "kw"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "type") "tp_init") (.field (.var "PyBaseObject_Type") "tp_init")) (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .ne (.var "args") (.int 0)) (.callAssign "rc" "PyObject_IsTrue" [(.var "args")]) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "rc") (.int 0)) (.binop .ne (.var "kw") (.int 0))) (.callAssign "rc" "PyObject_IsTrue" [(.var "kw")]) .nop) (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Initialization arguments are not supported")])) .nop) (.ret (.int 0))) .nop)))) .nop) (.seq (.callAssign "module" "PyType_GetModuleByDef" [(.var "type"), (.unop .addr (.var "thread_module"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "state" "get_thread_state" [(.var "module")]) (.seq (.callAssign "localdicts" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "localdicts") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "thread_watchdogs" "PySet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "thread_watchdogs") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "localdicts")])) (.ret (.int 0))) .nop) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "localdicts")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "thread_watchdogs")])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "self") "localdicts" (.var "localdicts")) (.seq (.assignField (.var "self") "thread_watchdogs" (.var "thread_watchdogs")) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "self")])) (.seq (.assignField (.var "self") "args" (.call "_Py_XNewRef" [(.var "args")])) (.seq (.assignField (.var "self") "kw" (.call "_Py_XNewRef" [(.var "kw")])) (.seq (.assignLocal "localsdict" (.int 0)) (.seq (.assignLocal "sentinel_wr" (.int 0)) (.seq (.ifElse (.binop .lt (.call "create_localsdict" [(.var "self"), (.var "state"), (.unop .addr (.var "localsdict")), (.unop .addr (.var "sentinel_wr"))]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "localsdict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sentinel_wr")])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0)))))))))))))))))))))))) }

def c_Modules__threadmodule_c_local_new_L1503_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_args : CVal) (a_kw : CVal),
    (let s_1 := defaultCEnv "PyObject_IsTrue" [a_args] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_kw] s_1.2; (((evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))).truthy = true → ((evalBinOp .ne a_args (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .ne a_kw (CVal.int 0)))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_local_new_L1503_fn [(CVal.ptr o_type), a_args, a_kw] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsTrue" [a_args] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_kw] s_1.2; (((evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))).truthy = true → ((evalBinOp .ne a_args (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .ne a_kw (CVal.int 0)))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__threadmodule_c_local_new_L1503_fn [(CVal.ptr o_type), a_args, a_kw] h).exc.isSome = true ∧ callCFuncRet c_Modules__threadmodule_c_local_new_L1503_fn [(CVal.ptr o_type), a_args, a_kw] h = (CVal.int 0))))

theorem c_Modules__threadmodule_c_local_new_L1503_thm : c_Modules__threadmodule_c_local_new_L1503_spec := by unfold c_Modules__threadmodule_c_local_new_L1503_spec c_Modules__threadmodule_c_local_new_L1503_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1634-1690` (`create_localsdict`). -/
def c_Modules__threadmodule_c_create_localsdict_L1634_fn : CFunc :=
  { name := "create_localsdict"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1634
    lineEnd := 1690
    params := ["self", "state", "localsdict", "sentinel_wr"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "ldict" (.int 0)) (.seq (.assignLocal "wr" (.int 0)) (.seq (.ifElse (.binop .lt (.call "create_localdummies" [(.var "state")]) (.int 0)) .nop .nop) (.seq (.callAssign "ldict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "ldict") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.field (.var "self") "localdicts"), (.field (.var "tstate") "threading_local_key"), (.var "ldict")]) (.int 0)) .nop .nop) (.seq (.callAssign "wr" "create_sentinel_wr" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "wr") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.field (.var "self") "localdicts"), (.field (.var "tstate") "threading_local_key")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while deleting thread local of %R"), (.var "self")])) .nop) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))) .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.field (.var "self") "thread_watchdogs"), (.var "wr")]) (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.field (.var "self") "localdicts"), (.field (.var "tstate") "threading_local_key")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while deleting thread local of %R"), (.var "self")])) .nop) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))) .nop) (.seq (.exprStmt (.var "ldict")) (.seq (.exprStmt (.var "wr")) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ldict")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "wr")])) (.ret (.unop .neg (.int 1)))))))))))))))))) }

def c_Modules__threadmodule_c_create_localsdict_L1634_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_state : CVal) (a_localsdict : CVal) (a_sentinel_wr : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "create_localdummies" [a_state] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [(s_3.2.fields o_self "localdicts"), (fieldVal s_3.2 s_1.1 "threading_local_key"), s_3.1] s_3.2; let s_5 := defaultCEnv "create_sentinel_wr" [(CVal.ptr o_self)] s_4.2; let s_6 := defaultCEnv "PyErr_GetRaisedException" [] s_5.2; let s_7 := defaultCEnv "PyDict_DelItem" [(s_6.2.fields o_self "localdicts"), (fieldVal s_6.2 s_1.1 "threading_local_key")] s_6.2; let s_8 := defaultCEnv "PyErr_SetRaisedException" [s_6.1] s_7.2; let s_9 := defaultCEnv "PySet_Add" [(s_8.2.fields o_self "thread_watchdogs"), s_5.1] s_8.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_create_localsdict_L1634_fn [(CVal.ptr o_self), a_state, a_localsdict, a_sentinel_wr] h = (CVal.int 0))))

theorem c_Modules__threadmodule_c_create_localsdict_L1634_thm : c_Modules__threadmodule_c_create_localsdict_L1634_spec := by unfold c_Modules__threadmodule_c_create_localsdict_L1634_spec c_Modules__threadmodule_c_create_localsdict_L1634_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1696-1745` (`_ldict`). -/
def c_Modules__threadmodule_c__ldict_L1696_fn : CFunc :=
  { name := "_ldict"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1696
    lineEnd := 1745
    params := ["self", "state"]
    body := (.seq (.ifElse (.binop .lt (.call "create_localdummies" [(.var "state")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "self") "localdicts"), (.field (.var "tstate") "threading_local_key"), (.unop .addr (.var "ldict"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "ldict") (.int 0)) (.ret (.var "ldict")) .nop) (.seq (.ifElse (.binop .lt (.call "create_localsdict" [(.var "self"), (.var "state"), (.unop .addr (.var "ldict")), (.unop .addr (.var "wr"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_init") (.field (.var "PyBaseObject_Type") "tp_init")) (.binop .lt (.call "tp_init" [(.var "self"), (.field (.var "self") "args"), (.field (.var "self") "kw")]) (.int 0))) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.field (.var "self") "localdicts"), (.field (.var "tstate") "threading_local_key")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while deleting thread local of %R"), (.var "self")])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Discard" [(.field (.var "self") "thread_watchdogs"), (.var "wr")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while discarding thread watchdog of %R"), (.var "self")])) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "wr")])) (.ret (.int 0)))))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "wr")])) (.ret (.var "ldict"))))))))) }

def c_Modules__threadmodule_c__ldict_L1696_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_state : CVal),
    (let s_1 := defaultCEnv "create_localdummies" [a_state] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c__ldict_L1696_fn [(CVal.ptr o_self), a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "create_localdummies" [a_state] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [(s_2.2.fields o_self "localdicts"), (fieldVal s_2.2 s_2.1 "threading_local_key"), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c__ldict_L1696_fn [(CVal.ptr o_self), a_state] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "create_localdummies" [a_state] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [(s_2.2.fields o_self "localdicts"), (fieldVal s_2.2 s_2.1 "threading_local_key"), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c__ldict_L1696_fn [(CVal.ptr o_self), a_state] h = CVal.null)))

theorem c_Modules__threadmodule_c__ldict_L1696_thm : c_Modules__threadmodule_c__ldict_L1696_spec := by unfold c_Modules__threadmodule_c__ldict_L1696_spec c_Modules__threadmodule_c__ldict_L1696_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1748-1778` (`local_setattro`). -/
def c_Modules__threadmodule_c_local_setattro_L1748_fn : CFunc :=
  { name := "local_setattro"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1748
    lineEnd := 1778
    params := ["op", "name", "v"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "module" "PyType_GetModuleByDef" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "thread_module"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "state" "get_thread_state" [(.var "module")]) (.seq (.callAssign "ldict" "_ldict" [(.var "self"), (.var "state")]) (.seq (.ifElse (.binop .eq (.var "ldict") (.int 0)) .nop .nop) (.seq (.callAssign "r" "PyObject_RichCompareBool" [(.var "name"), (.unop .addr (.opaque "_Py_ID:__dict__" [])), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "r") (.unop .neg (.int 1))) .nop .nop) (.seq (.ifElse (.binop .eq (.var "r") (.int 1)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.100s' object attribute %R is read-only"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "name")])) .nop) (.seq (.callAssign "st" "_PyObject_GenericSetAttrWithDict" [(.var "op"), (.var "name"), (.var "v"), (.var "ldict")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.seq (.ret (.var "st")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ldict")])) (.ret (.unop .neg (.int 1)))))))))))))))) }

def c_Modules__threadmodule_c_local_setattro_L1748_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_name : CVal) (a_v : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "PyType_GetModuleByDef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "get_thread_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_ldict" [a_op, s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_RichCompareBool" [a_name, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" [])), (CVal.int 2)] s_4.2; let s_6 := defaultCEnv "_PyObject_GenericSetAttrWithDict" [a_op, a_name, a_v, s_4.1] s_5.2; (((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_local_setattro_L1748_fn [a_op, a_name, a_v] h = s_6.1)))

theorem c_Modules__threadmodule_c_local_setattro_L1748_thm : c_Modules__threadmodule_c_local_setattro_L1748_spec := by unfold c_Modules__threadmodule_c_local_setattro_L1748_spec c_Modules__threadmodule_c_local_setattro_L1748_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1808-1847` (`local_getattro`). -/
def c_Modules__threadmodule_c_local_getattro_L1808_fn : CFunc :=
  { name := "local_getattro"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1808
    lineEnd := 1847
    params := ["op", "name"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "module" "PyType_GetModuleByDef" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "thread_module"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "state" "get_thread_state" [(.var "module")]) (.seq (.callAssign "ldict" "_ldict" [(.var "self"), (.var "state")]) (.seq (.ifElse (.binop .eq (.var "ldict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "r" "PyObject_RichCompareBool" [(.var "name"), (.unop .addr (.opaque "_Py_ID:__dict__" [])), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "r") (.int 1)) (.ret (.var "ldict")) .nop) (.seq (.ifElse (.binop .eq (.var "r") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "self"), (.field (.var "state") "local_type")])) (.seq (.callAssign "res" "_PyObject_GenericGetAttrWithDict" [(.var "op"), (.var "name"), (.var "ldict"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_GetItemRef" [(.var "ldict"), (.var "name"), (.unop .addr (.var "value"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.ret (.var "value"))) .nop) (.seq (.callAssign "res" "_PyObject_GenericGetAttrWithDict" [(.var "op"), (.var "name"), (.var "ldict"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ldict")])) (.ret (.var "res"))))))))))))))) }

def c_Modules__threadmodule_c_local_getattro_L1808_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "PyType_GetModuleByDef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "get_thread_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_ldict" [a_op, s_3.1] s_3.2; (((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_local_getattro_L1808_fn [a_op, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "PyType_GetModuleByDef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "get_thread_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_ldict" [a_op, s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_RichCompareBool" [a_name, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" [])), (CVal.int 2)] s_4.2; (((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_local_getattro_L1808_fn [a_op, a_name] h = s_4.1)))

theorem c_Modules__threadmodule_c_local_getattro_L1808_thm : c_Modules__threadmodule_c_local_getattro_L1808_spec := by unfold c_Modules__threadmodule_c_local_getattro_L1808_spec c_Modules__threadmodule_c_local_getattro_L1808_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1852-1878` (`clear_locals`). -/
def c_Modules__threadmodule_c_clear_locals_L1852_fn : CFunc :=
  { name := "clear_locals"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1852
    lineEnd := 1878
    params := ["locals_and_key", "dummyweakref"]
    body := (.seq (.callAssign "localweakref" "PyTuple_GetItem" [(.var "locals_and_key"), (.int 0)]) (.seq (.callAssign "self" "_PyWeakref_GET_REF" [(.var "localweakref")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "localdicts") (.int 0)) (.seq (.callAssign "key" "PyTuple_GetItem" [(.var "locals_and_key"), (.int 1)]) (.ifElse (.binop .lt (.call "PyDict_Pop" [(.field (.var "self") "localdicts"), (.var "key"), (.int 0)]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing thread local %R"), (.var "self")])) .nop)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "thread_watchdogs") (.int 0)) (.ifElse (.binop .lt (.call "PySet_Discard" [(.field (.var "self") "thread_watchdogs"), (.var "dummyweakref")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing thread local %R"), (.var "self")])) .nop) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" []))))))))) }

def c_Modules__threadmodule_c_clear_locals_L1852_spec : Prop :=
  ∀ (h : CHeap) (a_locals_and_key : CVal) (a_dummyweakref : CVal),
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_locals_and_key, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyWeakref_GET_REF" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_clear_locals_L1852_fn [a_locals_and_key, a_dummyweakref] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_locals_and_key, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyWeakref_GET_REF" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 s_2.1 "localdicts") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 s_2.1 "thread_watchdogs") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_clear_locals_L1852_fn [a_locals_and_key, a_dummyweakref] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__threadmodule_c_clear_locals_L1852_thm : c_Modules__threadmodule_c_clear_locals_L1852_spec := by unfold c_Modules__threadmodule_c_clear_locals_L1852_spec c_Modules__threadmodule_c_clear_locals_L1852_fn; c_wp_loop

/-- Mirror of `Modules/_weakref.c:75-109` (`_weakref_getweakrefs`). -/
def c_Modules__weakref_c__weakref_getweakrefs_L75_fn (fuel : Nat) : CFunc :=
  { name := "_weakref_getweakrefs"
    pyFile := "Modules/_weakref.c"
    lineStart := 75
    lineEnd := 109
    params := ["module", "object"]
    body := (.seq (.ifElse (.unop .not (.call "_PyType_SUPPORTS_WEAKREFS" [(.call "__cwp_Py_TYPE" [(.var "object")])])) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.seq (.callAssign "result" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "current" (.unop .deref (.call "_PyObject_GET_WEAKREFS_LISTPTR" [(.var "object")]))) (.seq (.whileLoop fuel (.binop .ne (.var "current") (.int 0)) (.seq (.assignLocal "curobj" (.var "current")) (.seq (.ifElse (.call "_Py_TryIncref" [(.var "curobj")]) (.ifElse (.call "PyList_Append" [(.var "result"), (.var "curobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "curobj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.int 0)))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "curobj")]))) .nop) (.assignLocal "current" (.field (.var "current") "wr_next"))))) (.ret (.var "result"))))))) }

def c_Modules__weakref_c__weakref_getweakrefs_L75_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_object : Nat),
    (let s_1 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(h.fields o_object "__type__")] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__weakref_c__weakref_getweakrefs_L75_fn (fuel + 2)) [a_module, (CVal.ptr o_object)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [(h.fields o_object "__type__")] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__weakref_c__weakref_getweakrefs_L75_fn (fuel + 2)) [a_module, (CVal.ptr o_object)] h = (CVal.int 0))))

theorem c_Modules__weakref_c__weakref_getweakrefs_L75_thm : c_Modules__weakref_c__weakref_getweakrefs_L75_spec := by unfold c_Modules__weakref_c__weakref_getweakrefs_L75_spec c_Modules__weakref_c__weakref_getweakrefs_L75_fn; c_wp_loop

/-- Mirror of `Modules/_zoneinfo.c:227-290` (`zoneinfo_new_instance`). -/
def c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_fn : CFunc :=
  { name := "zoneinfo_new_instance"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 227
    lineEnd := 290
    params := ["state", "type", "key"]
    body := (.seq (.assignLocal "file_obj" (.int 0)) (.seq (.assignLocal "file_path" (.int 0)) (.seq (.callAssign "file_path" "PyObject_CallFunctionObjArgs" [(.field (.var "state") "_tzpath_find_tzfile"), (.var "key"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "file_path") (.int 0)) (.ret (.int 0)) (.ifElse (.binop .eq (.var "file_path") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "meth" (.field (.var "state") "_common_mod")) (.seq (.callAssign "file_obj" "PyObject_CallMethod" [(.var "meth"), (.str "load_tzdata"), (.str "O"), (.var "key")]) (.ifElse (.binop .eq (.var "file_obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "file_path")])) (.ret (.int 0))) .nop))) .nop)) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "file_obj") (.int 0)) (.seq (.assignLocal "func" (.field (.var "state") "io_open")) (.seq (.callAssign "file_obj" "PyObject_CallFunction" [(.var "func"), (.str "Os"), (.var "file_path"), (.str "rb")]) (.ifElse (.binop .eq (.var "file_obj") (.int 0)) .nop .nop))) .nop) (.seq (.assignLocal "self_zinfo" (.var "self")) (.seq (.ifElse (.call "load_data" [(.var "state"), (.var "self_zinfo"), (.var "file_obj")]) .nop .nop) (.seq (.callAssign "rv" "PyObject_CallMethod" [(.var "file_obj"), (.str "close"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "file_obj")), (.int 0)])) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "rv")])) (.seq (.assignField (.var "self_zinfo") "key" (.call "__cwp_Py_NewRef" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.seq (.ifElse (.binop .ne (.var "file_obj") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "tmp" "PyObject_CallMethod" [(.var "file_obj"), (.str "close"), (.int 0)]) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tmp")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "file_obj")]))))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "file_path")])) (.ret (.var "self")))))))))))))))))))) }

def c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_type : CVal) (o_key : Nat),
    (let s_1 := defaultCEnv "PyObject_CallFunctionObjArgs" [(h.fields o_state "_tzpath_find_tzfile"), (CVal.ptr o_key), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_fn [(CVal.ptr o_state), a_type, (CVal.ptr o_key)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallFunctionObjArgs" [(h.fields o_state "_tzpath_find_tzfile"), (CVal.ptr o_key), (CVal.int 0)] h; let s_2 := defaultCEnv "PyObject_CallMethod" [(s_1.2.fields o_state "_common_mod"), (CVal.str "load_tzdata"), (CVal.str "O"), (CVal.ptr o_key)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_fn [(CVal.ptr o_state), a_type, (CVal.ptr o_key)] h = (CVal.int 0))))

theorem c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_thm : c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_spec c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_fn; c_wp_loop

/-- Mirror of `Modules/_zoneinfo.c:507-567` (`zoneinfo_ZoneInfo_clear_cache_impl`). -/
def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_fn (fuel : Nat) : CFunc :=
  { name := "zoneinfo_ZoneInfo_clear_cache_impl"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 507
    lineEnd := 567
    params := ["type", "cls", "only_keys"]
    body := (.seq (.callAssign "state" "zoneinfo_get_state_by_cls" [(.var "cls")]) (.seq (.callAssign "weak_cache" "get_weak_cache" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "weak_cache") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "only_keys") (.int 0)) (.binop .eq (.var "only_keys") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "rv" "PyObject_CallMethod" [(.var "weak_cache"), (.str "clear"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "rv") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "rv")])) .nop) (.exprStmt (.call "clear_strong_cache" [(.var "state"), (.var "type")])))) (.seq (.assignLocal "item" (.int 0)) (.seq (.callAssign "pop" "PyUnicode_FromString" [(.str "pop")]) (.seq (.ifElse (.binop .eq (.var "pop") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "weak_cache")])) (.ret (.int 0))) .nop) (.seq (.callAssign "iter" "PyObject_GetIter" [(.var "only_keys")]) (.seq (.ifElse (.binop .eq (.var "iter") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pop")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "weak_cache")])) (.ret (.int 0)))) .nop) (.seq (.whileLoop fuel (.call "PyIter_Next" [(.var "iter")]) (.seq (.ifElse (.binop .lt (.call "eject_from_strong_cache" [(.var "state"), (.var "type"), (.var "item")]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) .nop) (.seq (.callAssign "tmp" "PyObject_CallMethodObjArgs" [(.var "weak_cache"), (.var "pop"), (.var "item"), (.unop .addr (.opaque "Py_None" [])), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")]))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iter")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pop")])))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "weak_cache")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))) }

def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_only_keys : CVal),
    (let s_1 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "get_weak_cache" [s_1.1, a_type] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_fn (fuel + 2)) [a_type, a_cls, a_only_keys] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "get_weak_cache" [s_1.1, a_type] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethod" [s_2.1, (CVal.str "clear"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "clear_strong_cache" [s_1.1, a_type] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "PyErr_Occurred" [] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_only_keys (CVal.int 0)) (evalBinOp .eq a_only_keys (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet (c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_fn (fuel + 2)) [a_type, a_cls, a_only_keys] h = (CVal.int 0))))

theorem c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_thm : c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_spec c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:23-56` (`_Py_parse_zstd_dict`). -/
def c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_fn : CFunc :=
  { name := "_Py_parse_zstd_dict"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 23
    lineEnd := 56
    params := ["state", "dict", "ptype"]
    body := (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "dict"), (.field (.var "state") "ZstdDict_type")]) (.ret (.var "dict")) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "dict"), (.unop .addr (.var "PyTuple_Type"))]) (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "dict")]) (.int 2))) (.call "PyObject_TypeCheck" [(.index (.field (.var "dict") "ob_item") (.int 0)), (.field (.var "state") "ZstdDict_type")])) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.index (.field (.var "dict") "ob_item") (.int 1))]), (.binop .shl (.int 1) (.int 24))])) (.seq (.callAssign "type" "PyLong_AsInt" [(.index (.field (.var "dict") "ob_item") (.int 1))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "type") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ifElse (.binop .or (.binop .or (.binop .eq (.var "type") (.int 0)) (.binop .eq (.var "type") (.int 1))) (.binop .eq (.var "type") (.int 2))) (.seq (.exprStmt (.var "type")) (.ret (.index (.field (.var "dict") "ob_item") (.int 0)))) .nop))) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "zstd_dict argument should be a ZstdDict object.")])) (.ret (.int 0)))))) }

def c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_dict : Nat) (a_ptype : CVal),
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_fn [(CVal.ptr o_state), (CVal.ptr o_dict), a_ptype] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_dict), (h.fields o_state "ZstdDict_type")] h; (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_fn [(CVal.ptr o_state), (CVal.ptr o_dict), a_ptype] h = (CVal.ptr o_dict))))

theorem c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_thm : c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_spec := by unfold c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_spec c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:60-109` (`set_zstd_error`). -/
def c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn : CFunc :=
  { name := "set_zstd_error"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 60
    lineEnd := 109
    params := ["state", "type", "zstd_ret"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret .void) .nop) (.seq (.switch (.var "type") [(0, (.assignLocal "msg" (.str "Unable to decompress Zstandard data: %s"))), (1, (.assignLocal "msg" (.str "Unable to compress Zstandard data: %s"))), (2, (.assignLocal "msg" (.str "Unable to set pledged uncompressed content size: %s"))), (3, (.assignLocal "msg" (.str "Unable to load Zstandard dictionary or prefix for decompression: %s"))), (4, (.assignLocal "msg" (.str "Unable to load Zstandard dictionary or prefix for compression: %s"))), (5, (.assignLocal "msg" (.str "Unable to get zstd compression parameter bounds: %s"))), (6, (.assignLocal "msg" (.str "Unable to get zstd decompression parameter bounds: %s"))), (7, (.assignLocal "msg" (.str "Unable to set zstd compression level: %s"))), (8, (.assignLocal "msg" (.str "Unable to train the Zstandard dictionary: %s"))), (9, (.assignLocal "msg" (.str "Unable to finalize the Zstandard dictionary: %s")))] (.exprStmt (.call "__builtin_unreachable" []))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ZstdError"), (.var "msg"), (.call "ZSTD_getErrorName" [(.var "zstd_ret")])]))))) }

def c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_type : Int) (a_zstd_ret : CVal),
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h = CVal.void)) ∧
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → i_type = 0 → ((callCFuncHeap c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → i_type = 1 → ((callCFuncHeap c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → i_type = 2 → ((callCFuncHeap c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → i_type = 3 → ((callCFuncHeap c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.ptr o_state) (CVal.int 0))).truthy = false → i_type = 4 → ((callCFuncHeap c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn [(CVal.ptr o_state), (CVal.int i_type), a_zstd_ret] h).exc.isSome = true))

theorem c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_thm : c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_spec := by unfold c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_spec c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:210-255` (`calculate_samples_stats`). -/
def c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn (fuel : Nat) : CFunc :=
  { name := "calculate_samples_stats"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 210
    lineEnd := 255
    params := ["samples_bytes", "samples_sizes", "chunk_sizes"]
    body := (.seq (.callAssign "chunks_number" "PyTuple_GET_SIZE" [(.var "samples_sizes")]) (.seq (.ifElse (.binop .gt (.var "chunks_number") (.int 4294967295)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "The number of samples should be <= %u."), (.int 4294967295)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.ite (.binop .gt (.var "chunks_number") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_size_t" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "chunks_number") (.opaque "sizeof_size_t" []))]))) (.seq (.ifElse (.binop .eq (.unop .deref (.var "chunk_sizes")) (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "sizes_sum" "PyBytes_GET_SIZE" [(.var "samples_bytes")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "chunks_number")) (.seq (.seq (.callAssign "size" "PyLong_AsSize_t" [(.index (.field (.var "samples_sizes") "ob_item") (.var "i"))]) (.seq (.assignIndex (.unop .deref (.var "chunk_sizes")) (.var "i") (.var "size")) (.seq (.ifElse (.binop .and (.binop .eq (.var "size") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")]) .nop .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.var "sizes_sum") (.var "size")) .nop .nop) (.assignLocal "sizes_sum" (.binop .sub (.var "sizes_sum") (.var "size"))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "sizes_sum") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "The samples size tuple doesn't match the concatenation's size.")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "chunks_number"))))))))) }

def c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_samples_bytes : CVal) (o_samples_sizes : Nat) (a_chunk_sizes : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_samples_sizes)] h; (((evalBinOp .gt s_1.1 (CVal.int 4294967295))).truthy = true → ((callCFuncHeap (c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn (fuel + 2)) [a_samples_bytes, (CVal.ptr o_samples_sizes), a_chunk_sizes] h).exc.isSome = true ∧ callCFuncRet (c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn (fuel + 2)) [a_samples_bytes, (CVal.ptr o_samples_sizes), a_chunk_sizes] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_samples_sizes)] h; (((evalBinOp .gt s_1.1 (CVal.int 4294967295))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_chunk_sizes) (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn (fuel + 2)) [a_samples_bytes, (CVal.ptr o_samples_sizes), a_chunk_sizes] h).exc.isSome = true ∧ callCFuncRet (c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn (fuel + 2)) [a_samples_bytes, (CVal.ptr o_samples_sizes), a_chunk_sizes] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_thm : c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_spec := by unfold c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_spec c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:273-331` (`_zstd_train_dict_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_fn : CFunc :=
  { name := "_zstd_train_dict_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 273
    lineEnd := 331
    params := ["module", "samples_bytes", "samples_sizes", "dict_size"]
    body := (.seq (.assignLocal "dst_dict_bytes" (.int 0)) (.seq (.assignLocal "chunk_sizes" (.int 0)) (.seq (.ifElse (.binop .le (.var "dict_size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "dict_size argument should be positive number.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "chunks_number" "calculate_samples_stats" [(.var "samples_bytes"), (.var "samples_sizes"), (.unop .addr (.var "chunk_sizes"))]) (.seq (.ifElse (.binop .lt (.var "chunks_number") (.int 0)) .nop .nop) (.seq (.callAssign "dst_dict_bytes" "PyBytes_FromStringAndSize" [(.int 0), (.var "dict_size")]) (.seq (.ifElse (.binop .eq (.var "dst_dict_bytes") (.int 0)) .nop .nop) (.seq (.callAssign "dst_dict_buffer" "PyBytes_AS_STRING" [(.var "dst_dict_bytes")]) (.seq (.callAssign "samples_buffer" "PyBytes_AS_STRING" [(.var "samples_bytes")]) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "zstd_ret" "ZDICT_trainFromBuffer" [(.var "dst_dict_buffer"), (.var "dict_size"), (.var "samples_buffer"), (.var "chunk_sizes"), (.var "chunks_number")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.call "ZDICT_isError" [(.var "zstd_ret")]) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.exprStmt (.call "set_zstd_error" [(.var "mod_state"), (.int 8), (.var "zstd_ret")]))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.var "dst_dict_bytes")), (.var "zstd_ret")]) (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "dst_dict_bytes"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "chunk_sizes")])) (.ret (.var "dst_dict_bytes")))))))))))))))) }

def c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_samples_bytes : CVal) (a_samples_sizes : CVal) (a_dict_size : CVal),
    (((evalBinOp .le a_dict_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_fn [a_module, a_samples_bytes, a_samples_sizes, a_dict_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_fn [a_module, a_samples_bytes, a_samples_sizes, a_dict_size] h = (CVal.int 0)))

theorem c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_thm : c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_spec c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:352-423` (`_zstd_finalize_dict_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_fn : CFunc :=
  { name := "_zstd_finalize_dict_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 352
    lineEnd := 423
    params := ["module", "custom_dict_bytes", "samples_bytes", "samples_sizes", "dict_size", "compression_level"]
    body := (.seq (.assignLocal "chunk_sizes" (.int 0)) (.seq (.assignLocal "dst_dict_bytes" (.int 0)) (.seq (.ifElse (.binop .le (.var "dict_size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "dict_size argument should be positive number.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "chunks_number" "calculate_samples_stats" [(.var "samples_bytes"), (.var "samples_sizes"), (.unop .addr (.var "chunk_sizes"))]) (.seq (.ifElse (.binop .lt (.var "chunks_number") (.int 0)) .nop .nop) (.seq (.callAssign "dst_dict_bytes" "PyBytes_FromStringAndSize" [(.int 0), (.var "dict_size")]) (.seq (.ifElse (.binop .eq (.var "dst_dict_bytes") (.int 0)) .nop .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))) (.seq (.ifElse (.call "ZDICT_isError" [(.var "zstd_ret")]) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.exprStmt (.call "set_zstd_error" [(.var "mod_state"), (.int 9), (.var "zstd_ret")]))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.var "dst_dict_bytes")), (.var "zstd_ret")]) (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "dst_dict_bytes"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "chunk_sizes")])) (.ret (.var "dst_dict_bytes")))))))))))))) }

def c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_custom_dict_bytes : CVal) (a_samples_bytes : CVal) (a_samples_sizes : CVal) (a_dict_size : CVal) (a_compression_level : CVal),
    (((evalBinOp .le a_dict_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_fn [a_module, a_custom_dict_bytes, a_samples_bytes, a_samples_sizes, a_dict_size, a_compression_level] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_fn [a_module, a_custom_dict_bytes, a_samples_bytes, a_samples_sizes, a_dict_size, a_compression_level] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "calculate_samples_stats" [a_samples_bytes, a_samples_sizes, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), a_dict_size] s_1.2; let s_3 := defaultCEnv "PyEval_SaveThread" [] s_2.2; let s_4 := defaultCEnv "PyEval_RestoreThread" [s_3.1] s_3.2; let s_5 := defaultCEnv "ZDICT_isError" [CVal.null] s_4.2; let s_6 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr s_2.1), CVal.null] s_5.2; (((evalBinOp .le a_dict_size (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_2.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_fn [a_module, a_custom_dict_bytes, a_samples_bytes, a_samples_sizes, a_dict_size, a_compression_level] h = s_2.1)))

theorem c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_thm : c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_spec c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/compressor.c:130-198` (`_zstd_set_c_parameters`). -/
def c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_fn (fuel : Nat) : CFunc :=
  { name := "_zstd_set_c_parameters"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 130
    lineEnd := 198
    params := ["self", "options"]
    body := (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "mod_state") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "options")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "ZstdCompressor() argument 'options' must be dict, not %T"), (.var "options")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "options"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .eq (.call "_Py_TYPE_impl" [(.var "key")]) (.field (.var "mod_state") "DParameter_type")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "compression options dictionary key must not be a DecompressionParameter attribut")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "value")])) (.seq (.callAssign "key_v" "PyLong_AsInt" [(.var "key")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "key_v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "value_v" "PyLong_AsInt" [(.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "value_v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ifElse (.binop .lt (.call "_zstd_set_c_level" [(.var "self"), (.var "value_v")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ifElse (.binop .ne (.var "value_v") (.int 0)) (.assignField (.var "self") "use_multithread" (.int 1)) .nop) .nop) (.seq (.callAssign "zstd_ret" "ZSTD_CCtx_setParameter" [(.opaque "RecoveryExpr" []), (.var "key_v"), (.var "value_v")]) (.ifElse (.call "ZSTD_isError" [(.var "zstd_ret")]) (.seq (.exprStmt (.call "set_parameter_error" [(.int 1), (.var "key_v"), (.var "value_v")])) (.ret (.unop .neg (.int 1)))) .nop)))))))))))))) (.ret (.int 0))))))) }

def c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_options : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_fn (fuel + 2)) [(CVal.ptr o_self), a_options] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_options] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap (c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_fn (fuel + 2)) [(CVal.ptr o_self), a_options] h).exc.isSome = true ∧ callCFuncRet (c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_fn (fuel + 2)) [(CVal.ptr o_self), a_options] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_thm : c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_spec := by unfold c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_spec c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/compressor.c:208-270` (`_get_CDict`). -/
def c_Modules__zstd_compressor_c__get_CDict_L208_fn : CFunc :=
  { name := "_get_CDict"
    pyFile := "Modules/_zstd/compressor.c"
    lineStart := 208
    lineEnd := 270
    params := ["self", "compressionLevel"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "level" (.int 0)) (.seq (.assignLocal "capsule" (.int 0)) (.seq (.callAssign "level" "PyLong_FromLong" [(.var "compressionLevel")]) (.seq (.ifElse (.binop .eq (.var "level") (.int 0)) .nop .nop) (.seq (.callAssign "ret" "PyDict_GetItemRef" [(.field (.var "self") "c_dicts"), (.var "level"), (.unop .addr (.var "capsule"))]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "capsule") (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ifElse (.binop .ne (.var "mod_state") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.field (.var "mod_state") "ZstdError"), (.str "Failed to create a ZSTD_CDict instance from Zstandard dictionary content.")])) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "capsule") (.int 0)) .nop .nop) (.seq (.callAssign "ret" "PyDict_SetItem" [(.field (.var "self") "c_dicts"), (.var "level"), (.var "capsule")]) (.ifElse (.binop .lt (.var "ret") (.int 0)) .nop .nop))))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "level")])) (.exprStmt (.call "Py_XDECREF" [(.var "capsule")]))))))))))) }

def c_Modules__zstd_compressor_c__get_CDict_L208_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_compressionLevel : CVal),
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_compressionLevel] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_self "c_dicts"), s_1.1, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyEval_SaveThread" [] s_2.2; let s_4 := defaultCEnv "PyEval_RestoreThread" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyDict_SetItem" [(s_4.2.fields o_self "c_dicts"), s_1.1, (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "Py_XDECREF" [s_1.1] s_5.2; let s_7 := defaultCEnv "Py_XDECREF" [(CVal.int 0)] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__zstd_compressor_c__get_CDict_L208_fn [(CVal.ptr o_self), a_compressionLevel] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Modules__zstd_compressor_c__get_CDict_L208_fn [(CVal.ptr o_self), a_compressionLevel] h).exc = (s_7.2).exc)))

theorem c_Modules__zstd_compressor_c__get_CDict_L208_thm : c_Modules__zstd_compressor_c__get_CDict_L208_spec := by unfold c_Modules__zstd_compressor_c__get_CDict_L208_spec c_Modules__zstd_compressor_c__get_CDict_L208_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-sqlite-statement-c-pysqlite-statement-create-L41"
    pyFile := "Modules/_sqlite/statement.c"
    pyFns := ["pysqlite_statement_create"]
    statement := "pysqlite_statement_create satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sqlite/statement.c:41-113"
    status := .proven
    prop := ``c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_spec
    thm := some ``c_Modules__sqlite_statement_c_pysqlite_statement_create_L41_thm },
  { id := "c-wp-Modules-sqlite-util-c-get-exception-class-L34"
    pyFile := "Modules/_sqlite/util.c"
    pyFns := ["get_exception_class"]
    statement := "get_exception_class satisfies exact postconditions on 6 concrete branch path(s)"
    source := "Modules/_sqlite/util.c:34-72"
    status := .proven
    prop := ``c_Modules__sqlite_util_c_get_exception_class_L34_spec
    thm := some ``c_Modules__sqlite_util_c_get_exception_class_L34_thm },
  { id := "c-wp-Modules-sre-sre-c-state-getslice-L654"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["state_getslice"]
    statement := "state_getslice satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_sre/sre.c:654-681"
    status := .proven
    prop := ``c_Modules__sre_sre_c_state_getslice_L654_spec
    thm := some ``c_Modules__sre_sre_c_state_getslice_L654_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-split-impl-L1075"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_split_impl"]
    statement := "_sre_SRE_Pattern_split_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sre/sre.c:1075-1166"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_split_impl_L1075_thm },
  { id := "c-wp-Modules-sre-sre-c-compile-template-L1169"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["compile_template"]
    statement := "compile_template satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_sre/sre.c:1169-1223"
    status := .proven
    prop := ``c_Modules__sre_sre_c_compile_template_L1169_spec
    thm := some ``c_Modules__sre_sre_c_compile_template_L1169_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-subx-L1228"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_subx"]
    statement := "pattern_subx satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sre/sre.c:1228-1420"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_subx_L1228_spec
    thm := some ``c_Modules__sre_sre_c_pattern_subx_L1228_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-repr-L1520"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_repr"]
    statement := "pattern_repr satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_sre/sre.c:1520-1598"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_repr_L1520_spec
    thm := some ``c_Modules__sre_sre_c_pattern_repr_L1520_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-compile-impl-L1627"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_compile_impl"]
    statement := "_sre_compile_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sre/sre.c:1627-1710"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_compile_impl_L1627_spec
    thm := some ``c_Modules__sre_sre_c__sre_compile_impl_L1627_thm },
  { id := "c-wp-Modules-sre-sre-c-validate-charset-L1843"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_validate_charset"]
    statement := "_validate_charset satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_sre/sre.c:1843-1926"
    status := .proven
    prop := ``c_Modules__sre_sre_c__validate_charset_L1843_spec
    thm := some ``c_Modules__sre_sre_c__validate_charset_L1843_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-new-match-L2726"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_new_match"]
    statement := "pattern_new_match satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/_sre/sre.c:2726-2798"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_new_match_L2726_spec
    thm := some ``c_Modules__sre_sre_c_pattern_new_match_L2726_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Scanner-search-impl-L2916"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Scanner_search_impl"]
    statement := "_sre_SRE_Scanner_search_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_sre/sre.c:2916-2954"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Scanner_search_impl_L2916_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-richcompare-L3114"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_richcompare"]
    statement := "pattern_richcompare satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_sre/sre.c:3114-3160"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_richcompare_L3114_spec
    thm := some ``c_Modules__sre_sre_c_pattern_richcompare_L3114_thm },
  { id := "c-wp-Modules-stat-c-PyLong-AsMode-t-L293"
    pyFile := "Modules/_stat.c"
    pyFns := ["_PyLong_AsMode_t"]
    statement := "_PyLong_AsMode_t satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_stat.c:293-320"
    status := .proven
    prop := ``c_Modules__stat_c__PyLong_AsMode_t_L293_spec
    thm := some ``c_Modules__stat_c__PyLong_AsMode_t_L293_thm },
  { id := "c-wp-Modules-stat-c-filetype-L404"
    pyFile := "Modules/_stat.c"
    pyFns := ["filetype"]
    statement := "filetype satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_stat.c:404-421"
    status := .proven
    prop := ``c_Modules__stat_c_filetype_L404_spec
    thm := some ``c_Modules__stat_c_filetype_L404_thm },
  { id := "c-wp-Modules-threadmodule-c-local-new-L1503"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["local_new"]
    statement := "local_new satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_threadmodule.c:1503-1564"
    status := .proven
    prop := ``c_Modules__threadmodule_c_local_new_L1503_spec
    thm := some ``c_Modules__threadmodule_c_local_new_L1503_thm },
  { id := "c-wp-Modules-threadmodule-c-create-localsdict-L1634"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["create_localsdict"]
    statement := "create_localsdict satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_threadmodule.c:1634-1690"
    status := .proven
    prop := ``c_Modules__threadmodule_c_create_localsdict_L1634_spec
    thm := some ``c_Modules__threadmodule_c_create_localsdict_L1634_thm },
  { id := "c-wp-Modules-threadmodule-c-ldict-L1696"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["_ldict"]
    statement := "_ldict satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_threadmodule.c:1696-1745"
    status := .proven
    prop := ``c_Modules__threadmodule_c__ldict_L1696_spec
    thm := some ``c_Modules__threadmodule_c__ldict_L1696_thm },
  { id := "c-wp-Modules-threadmodule-c-local-setattro-L1748"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["local_setattro"]
    statement := "local_setattro satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_threadmodule.c:1748-1778"
    status := .proven
    prop := ``c_Modules__threadmodule_c_local_setattro_L1748_spec
    thm := some ``c_Modules__threadmodule_c_local_setattro_L1748_thm },
  { id := "c-wp-Modules-threadmodule-c-local-getattro-L1808"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["local_getattro"]
    statement := "local_getattro satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_threadmodule.c:1808-1847"
    status := .proven
    prop := ``c_Modules__threadmodule_c_local_getattro_L1808_spec
    thm := some ``c_Modules__threadmodule_c_local_getattro_L1808_thm },
  { id := "c-wp-Modules-threadmodule-c-clear-locals-L1852"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["clear_locals"]
    statement := "clear_locals satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_threadmodule.c:1852-1878"
    status := .proven
    prop := ``c_Modules__threadmodule_c_clear_locals_L1852_spec
    thm := some ``c_Modules__threadmodule_c_clear_locals_L1852_thm },
  { id := "c-wp-Modules-weakref-c-weakref-getweakrefs-L75"
    pyFile := "Modules/_weakref.c"
    pyFns := ["_weakref_getweakrefs"]
    statement := "_weakref_getweakrefs satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_weakref.c:75-109"
    status := .proven
    prop := ``c_Modules__weakref_c__weakref_getweakrefs_L75_spec
    thm := some ``c_Modules__weakref_c__weakref_getweakrefs_L75_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-new-instance-L227"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_new_instance"]
    statement := "zoneinfo_new_instance satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_zoneinfo.c:227-290"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_new_instance_L227_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-ZoneInfo-clear-cache-impl-L507"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_ZoneInfo_clear_cache_impl"]
    statement := "zoneinfo_ZoneInfo_clear_cache_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_zoneinfo.c:507-567"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_clear_cache_impl_L507_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-Py-parse-zstd-dict-L23"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_Py_parse_zstd_dict"]
    statement := "_Py_parse_zstd_dict satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:23-56"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__Py_parse_zstd_dict_L23_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-set-zstd-error-L60"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["set_zstd_error"]
    statement := "set_zstd_error satisfies exact postconditions on 6 concrete branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:60-109"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_spec
    thm := some ``c_Modules__zstd__zstdmodule_c_set_zstd_error_L60_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-calculate-samples-stats-L210"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["calculate_samples_stats"]
    statement := "calculate_samples_stats satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_zstd/_zstdmodule.c:210-255"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_spec
    thm := some ``c_Modules__zstd__zstdmodule_c_calculate_samples_stats_L210_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-train-dict-impl-L273"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_train_dict_impl"]
    statement := "_zstd_train_dict_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:273-331"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_train_dict_impl_L273_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-finalize-dict-impl-L352"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_finalize_dict_impl"]
    statement := "_zstd_finalize_dict_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:352-423"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_finalize_dict_impl_L352_thm },
  { id := "c-wp-Modules-zstd-compressor-c-zstd-set-c-parameters-L130"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_zstd_set_c_parameters"]
    statement := "_zstd_set_c_parameters satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_zstd/compressor.c:130-198"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_spec
    thm := some ``c_Modules__zstd_compressor_c__zstd_set_c_parameters_L130_thm },
  { id := "c-wp-Modules-zstd-compressor-c-get-CDict-L208"
    pyFile := "Modules/_zstd/compressor.c"
    pyFns := ["_get_CDict"]
    statement := "_get_CDict satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_zstd/compressor.c:208-270"
    status := .proven
    prop := ``c_Modules__zstd_compressor_c__get_CDict_L208_spec
    thm := some ``c_Modules__zstd_compressor_c__get_CDict_L208_thm }
]

end PyLean.CWP.CWave29m
