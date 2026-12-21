import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/genericaliasobject.c:768-772` (`ga_mro_entries`). -/
def c_Objects_genericaliasobject_c_ga_mro_entries_L768_fn : CFunc :=
  { name := "ga_mro_entries"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 768
    lineEnd := 772
    params := ["self", "args"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.ret (.call "PyTuple_Pack" [(.int 1), (.field (.var "alias") "origin")]))) }

def c_Objects_genericaliasobject_c_ga_mro_entries_L768_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal),
    callCFuncRet c_Objects_genericaliasobject_c_ga_mro_entries_L768_fn [(.ptr o_self), a_args] h = (defaultCEnv "PyTuple_Pack" [(.int 1), (h.fields o_self "origin")] h).1

theorem c_Objects_genericaliasobject_c_ga_mro_entries_L768_thm : c_Objects_genericaliasobject_c_ga_mro_entries_L768_spec := by unfold c_Objects_genericaliasobject_c_ga_mro_entries_L768_spec c_Objects_genericaliasobject_c_ga_mro_entries_L768_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:775-780` (`ga_instancecheck`). -/
def c_Objects_genericaliasobject_c_ga_instancecheck_L775_fn : CFunc :=
  { name := "ga_instancecheck"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 775
    lineEnd := 780
    params := ["self", "_unused_ignored"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "isinstance() argument 2 cannot be a parameterized generic")])) (.ret (.int 0))) }

def c_Objects_genericaliasobject_c_ga_instancecheck_L775_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (callCFuncHeap c_Objects_genericaliasobject_c_ga_instancecheck_L775_fn [a_self, a__unused_ignored] h).exc.isSome = true ∧
    callCFuncRet c_Objects_genericaliasobject_c_ga_instancecheck_L775_fn [a_self, a__unused_ignored] h = (.int 0)

theorem c_Objects_genericaliasobject_c_ga_instancecheck_L775_thm : c_Objects_genericaliasobject_c_ga_instancecheck_L775_spec := by unfold c_Objects_genericaliasobject_c_ga_instancecheck_L775_spec c_Objects_genericaliasobject_c_ga_instancecheck_L775_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:783-788` (`ga_subclasscheck`). -/
def c_Objects_genericaliasobject_c_ga_subclasscheck_L783_fn : CFunc :=
  { name := "ga_subclasscheck"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 783
    lineEnd := 788
    params := ["self", "_unused_ignored"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "issubclass() argument 2 cannot be a parameterized generic")])) (.ret (.int 0))) }

def c_Objects_genericaliasobject_c_ga_subclasscheck_L783_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (callCFuncHeap c_Objects_genericaliasobject_c_ga_subclasscheck_L783_fn [a_self, a__unused_ignored] h).exc.isSome = true ∧
    callCFuncRet c_Objects_genericaliasobject_c_ga_subclasscheck_L783_fn [a_self, a__unused_ignored] h = (.int 0)

theorem c_Objects_genericaliasobject_c_ga_subclasscheck_L783_thm : c_Objects_genericaliasobject_c_ga_subclasscheck_L783_spec := by unfold c_Objects_genericaliasobject_c_ga_subclasscheck_L783_spec c_Objects_genericaliasobject_c_ga_subclasscheck_L783_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:542-551` (`stmt_step`). -/
def c_Modules__sqlite_cursor_c_stmt_step_L542_fn : CFunc :=
  { name := "stmt_step"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 542
    lineEnd := 551
    params := ["statement"]
    body := (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_step" [(.var "statement")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ret (.var "rc"))) }

def c_Modules__sqlite_cursor_c_stmt_step_L542_spec : Prop :=
  ∀ (h : CHeap) (a_statement : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_stmt_step_L542_fn [a_statement] h = (defaultCEnv "sqlite3_step" [a_statement] (defaultCEnv "PyEval_SaveThread" [] h).2).1

theorem c_Modules__sqlite_cursor_c_stmt_step_L542_thm : c_Modules__sqlite_cursor_c_stmt_step_L542_spec := by unfold c_Modules__sqlite_cursor_c_stmt_step_L542_spec c_Modules__sqlite_cursor_c_stmt_step_L542_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1035-1040` (`pysqlite_cursor_execute_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_fn : CFunc :=
  { name := "pysqlite_cursor_execute_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1035
    lineEnd := 1040
    params := ["self", "sql", "parameters"]
    body := (.ret (.call "_pysqlite_query_execute" [(.var "self"), (.int 0), (.var "sql"), (.var "parameters")])) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sql : CVal) (a_parameters : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_fn [a_self, a_sql, a_parameters] h = (defaultCEnv "_pysqlite_query_execute" [a_self, (.int 0), a_sql, a_parameters] h).1

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1053-1058` (`pysqlite_cursor_executemany_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_fn : CFunc :=
  { name := "pysqlite_cursor_executemany_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1053
    lineEnd := 1058
    params := ["self", "sql", "seq_of_parameters"]
    body := (.ret (.call "_pysqlite_query_execute" [(.var "self"), (.int 1), (.var "sql"), (.var "seq_of_parameters")])) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sql : CVal) (a_seq_of_parameters : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_fn [a_self, a_sql, a_seq_of_parameters] h = (defaultCEnv "_pysqlite_query_execute" [a_self, (.int 1), a_sql, a_seq_of_parameters] h).1

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1200-1211` (`pysqlite_cursor_fetchone_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_fn : CFunc :=
  { name := "pysqlite_cursor_fetchone_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1200
    lineEnd := 1211
    params := ["self"]
    body := (.seq (.callAssign "row" "pysqlite_cursor_iternext" [(.var "self")]) (.seq (.ifElse (.binop .and (.unop .not (.var "row")) (.unop .not (.call "PyErr_Occurred" []))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.var "row")))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "pysqlite_cursor_iternext" [a_self] h).1) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "pysqlite_cursor_iternext" [a_self] h).2).1))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_fn [a_self] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "pysqlite_cursor_iternext" [a_self] h).1) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "pysqlite_cursor_iternext" [a_self] h).2).1))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_fn [a_self] h = (defaultCEnv "pysqlite_cursor_iternext" [a_self] h).1))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1295-1299` (`pysqlite_cursor_setinputsizes_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_fn : CFunc :=
  { name := "pysqlite_cursor_setinputsizes_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1295
    lineEnd := 1299
    params := ["self", "sizes"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sizes : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_fn [a_self, a_sizes] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1312-1317` (`pysqlite_cursor_setoutputsize_impl`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_fn : CFunc :=
  { name := "pysqlite_cursor_setoutputsize_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1312
    lineEnd := 1317
    params := ["self", "size", "column"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_size : CVal) (a_column : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_fn [a_self, a_size, a_column] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1367-1371` (`_sqlite3_Cursor_arraysize_get_impl`). -/
def c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_fn : CFunc :=
  { name := "_sqlite3_Cursor_arraysize_get_impl"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1367
    lineEnd := 1371
    params := ["self"]
    body := (.ret (.call "PyLong_FromUInt32" [(.field (.var "self") "arraysize")])) }

def c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromUInt32" [(h.fields o_self "arraysize")] h).1

theorem c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_thm : c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_spec := by unfold c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_spec c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1414-1418` (`cursor_get_row_factory`). -/
def c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_fn : CFunc :=
  { name := "cursor_get_row_factory"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1414
    lineEnd := 1418
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_Py_NewRef" [(.field (.var "self") "row_factory")]))) }

def c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "row_factory")] h).1

theorem c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_thm : c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_spec := by unfold c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_spec c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:1465-1474` (`pysqlite_cursor_setup_types`). -/
def c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_fn : CFunc :=
  { name := "pysqlite_cursor_setup_types"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1465
    lineEnd := 1474
    params := ["module"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "cursor_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "CursorType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_fn [a_module] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_fn [a_module] h = (.int 0)))

theorem c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_thm : c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_spec := by unfold c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_spec c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_fn; c_wp

/-- Mirror of `Objects/genobject.c:69-71` (`_PyGen_GetCode`). -/
def c_Objects_genobject_c__PyGen_GetCode_L69_fn : CFunc :=
  { name := "_PyGen_GetCode"
    pyFile := "Objects/genobject.c"
    lineStart := 69
    lineEnd := 71
    params := ["gen"]
    body := (.ret (.call "_PyFrame_GetCode" [(.unop .addr (.field (.var "gen") "gi_iframe"))])) }

def c_Objects_genobject_c__PyGen_GetCode_L69_spec : Prop :=
  ∀ (h : CHeap) (o_gen : Nat),
    callCFuncRet c_Objects_genobject_c__PyGen_GetCode_L69_fn [(.ptr o_gen)] h = (defaultCEnv "_PyFrame_GetCode" [(evalUnOp .addr (h.fields o_gen "gi_iframe"))] h).1

theorem c_Objects_genobject_c__PyGen_GetCode_L69_thm : c_Objects_genobject_c__PyGen_GetCode_L69_spec := by unfold c_Objects_genobject_c__PyGen_GetCode_L69_spec c_Objects_genobject_c__PyGen_GetCode_L69_fn; c_wp

/-- Mirror of `Objects/genobject.c:74-79` (`PyGen_GetCode`). -/
def c_Objects_genobject_c_PyGen_GetCode_L74_fn : CFunc :=
  { name := "PyGen_GetCode"
    pyFile := "Objects/genobject.c"
    lineStart := 74
    lineEnd := 79
    params := ["gen"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "res" "_PyGen_GetCode" [(.var "gen")]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "res")])) (.ret (.var "res"))))) }

def c_Objects_genobject_c_PyGen_GetCode_L74_spec : Prop :=
  ∀ (h : CHeap) (a_gen : CVal),
    callCFuncRet c_Objects_genobject_c_PyGen_GetCode_L74_fn [a_gen] h = (defaultCEnv "_PyGen_GetCode" [a_gen] h).1

theorem c_Objects_genobject_c_PyGen_GetCode_L74_thm : c_Objects_genobject_c_PyGen_GetCode_L74_spec := by unfold c_Objects_genobject_c_PyGen_GetCode_L74_spec c_Objects_genobject_c_PyGen_GetCode_L74_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:877-884` (`ga_parameters`). -/
def c_Objects_genericaliasobject_c_ga_parameters_L877_fn : CFunc :=
  { name := "ga_parameters"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 877
    lineEnd := 884
    params := ["self", "unused"]
    body := (.seq (.callAssign "result" "ga_parameters_lock_held" [(.var "self")]) (.ret (.var "result"))) }

def c_Objects_genericaliasobject_c_ga_parameters_L877_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    callCFuncRet c_Objects_genericaliasobject_c_ga_parameters_L877_fn [a_self, a_unused] h = (defaultCEnv "ga_parameters_lock_held" [a_self] h).1

theorem c_Objects_genericaliasobject_c_ga_parameters_L877_thm : c_Objects_genericaliasobject_c_ga_parameters_L877_spec := by unfold c_Objects_genericaliasobject_c_ga_parameters_L877_spec c_Objects_genericaliasobject_c_ga_parameters_L877_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:887-894` (`ga_unpacked_tuple_args`). -/
def c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_fn : CFunc :=
  { name := "ga_unpacked_tuple_args"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 887
    lineEnd := 894
    params := ["self", "unused"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.binop .and (.field (.var "alias") "starred") (.binop .eq (.field (.var "alias") "origin") (.unop .addr (.var "PyTuple_Type")))) (.ret (.call "_Py_NewRef" [(.field (.var "alias") "args")])) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_unused : CVal),
    (((evalBinOp .and (h.fields o_self "starred") (evalBinOp .eq (h.fields o_self "origin") (evalUnOp .addr .null)))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_fn [(.ptr o_self), a_unused] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "args")] h).1)) ∧
    (((evalBinOp .and (h.fields o_self "starred") (evalBinOp .eq (h.fields o_self "origin") (evalUnOp .addr .null)))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_fn [(.ptr o_self), a_unused] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_thm : c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_spec := by unfold c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_spec c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:1052-1060` (`ga_iter`). -/
def c_Objects_genericaliasobject_c_ga_iter_L1052_fn : CFunc :=
  { name := "ga_iter"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 1052
    lineEnd := 1060
    params := ["self"]
    body := (.seq (.callAssign "gi" "_PyObject_GC_New" [(.unop .addr (.var "_Py_GenericAliasIterType"))]) (.seq (.ifElse (.binop .eq (.var "gi") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "gi") "obj" (.call "_Py_NewRef" [(.var "self")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "gi")])) (.ret (.var "gi")))))) }

def c_Objects_genericaliasobject_c_ga_iter_L1052_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_iter_L1052_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_iter_L1052_fn [a_self] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1))

theorem c_Objects_genericaliasobject_c_ga_iter_L1052_thm : c_Objects_genericaliasobject_c_ga_iter_L1052_spec := by unfold c_Objects_genericaliasobject_c_ga_iter_L1052_spec c_Objects_genericaliasobject_c_ga_iter_L1052_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:1092-1104` (`Py_GenericAlias`). -/
def c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_fn : CFunc :=
  { name := "Py_GenericAlias"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 1092
    lineEnd := 1104
    params := ["origin", "args"]
    body := (.seq (.callAssign "alias" "PyType_GenericAlloc" [(.unop .addr (.var "Py_GenericAliasType")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "alias") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "setup_ga" [(.var "alias"), (.var "origin"), (.var "args")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "alias")])) (.ret (.int 0))) .nop) (.ret (.var "alias"))))) }

def c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_spec : Prop :=
  ∀ (h : CHeap) (a_origin : CVal) (a_args : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_fn [a_origin, a_args] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "setup_ga" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_origin, a_args] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).1)).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_fn [a_origin, a_args] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "setup_ga" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_origin, a_args] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).1)).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_fn [a_origin, a_args] h = (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1))

theorem c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_thm : c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_spec := by unfold c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_spec c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:51-59` (`check_cursor_locked`). -/
def c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn : CFunc :=
  { name := "check_cursor_locked"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 51
    lineEnd := 59
    params := ["cur"]
    body := (.seq (.ifElse (.field (.var "cur") "locked") (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.field (.var "cur") "connection") "ProgrammingError"), (.str "Recursive use of cursors not allowed.")])) (.ret (.int 0))) .nop) (.ret (.int 1))) }

def c_Modules__sqlite_cursor_c_check_cursor_locked_L51_spec : Prop :=
  ∀ (h : CHeap) (o_cur : Nat),
    (((h.fields o_cur "locked")).truthy = true → ((callCFuncHeap c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn [(.ptr o_cur)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn [(.ptr o_cur)] h = (.int 0))) ∧
    (((h.fields o_cur "locked")).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn [(.ptr o_cur)] h = (.int 1)))

theorem c_Modules__sqlite_cursor_c_check_cursor_locked_L51_thm : c_Modules__sqlite_cursor_c_check_cursor_locked_L51_spec := by unfold c_Modules__sqlite_cursor_c_check_cursor_locked_L51_spec c_Modules__sqlite_cursor_c_check_cursor_locked_L51_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:89-94` (`cursor_cannot_reset_stmt_error`). -/
def c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_fn : CFunc :=
  { name := "cursor_cannot_reset_stmt_error"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 89
    lineEnd := 94
    params := ["cursor", "chain_exceptions"]
    body := (.exprStmt (.call "cursor_sqlite3_internal_error" [(.var "cursor"), (.str "cannot reset statement"), (.var "chain_exceptions")])) }

def c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_spec : Prop :=
  ∀ (h : CHeap) (a_cursor : CVal) (a_chain_exceptions : CVal),
    (callCFuncHeap c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_fn [a_cursor, a_chain_exceptions] h).fields = ((defaultCEnv "cursor_sqlite3_internal_error" [a_cursor, (.str "cannot reset statement"), a_chain_exceptions] h).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_fn [a_cursor, a_chain_exceptions] h).exc = ((defaultCEnv "cursor_sqlite3_internal_error" [a_cursor, (.str "cannot reset statement"), a_chain_exceptions] h).2).exc

theorem c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_thm : c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_spec := by unfold c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_spec c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:147-158` (`stmt_reset`). -/
def c_Modules__sqlite_cursor_c_stmt_reset_L147_fn : CFunc :=
  { name := "stmt_reset"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 147
    lineEnd := 158
    params := ["self"]
    body := (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "self") "st") (.int 0)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_reset" [(.field (.var "self") "st")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) .nop) (.ret (.var "rc")))) }

def c_Modules__sqlite_cursor_c_stmt_reset_L147_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .ne (h.fields o_self "st") (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_stmt_reset_L147_fn [(.ptr o_self)] h = (defaultCEnv "sqlite3_reset" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "st")] (defaultCEnv "PyEval_SaveThread" [] h).2).1)) ∧
    (((evalBinOp .ne (h.fields o_self "st") (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_stmt_reset_L147_fn [(.ptr o_self)] h = (.int 0)))

theorem c_Modules__sqlite_cursor_c_stmt_reset_L147_thm : c_Modules__sqlite_cursor_c_stmt_reset_L147_spec := by unfold c_Modules__sqlite_cursor_c_stmt_reset_L147_spec c_Modules__sqlite_cursor_c_stmt_reset_L147_fn; c_wp

/-- Mirror of `Modules/_sqlite/cursor.c:480-501` (`check_cursor`). -/
def c_Modules__sqlite_cursor_c_check_cursor_L480_fn : CFunc :=
  { name := "check_cursor"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 480
    lineEnd := 501
    params := ["cur"]
    body := (.seq (.ifElse (.unop .not (.field (.var "cur") "initialized")) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.call "_Py_TYPE_impl" [(.var "cur")])]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "Base Cursor.__init__ not called.")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.field (.var "cur") "closed") (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.field (.field (.var "cur") "connection") "state") "ProgrammingError"), (.str "Cannot operate on a closed cursor.")])) (.ret (.int 0))) .nop) (.ret (.binop .and (.binop .and (.call "pysqlite_check_thread" [(.field (.var "cur") "connection")]) (.call "pysqlite_check_connection" [(.field (.var "cur") "connection")])) (.call "check_cursor_locked" [(.var "cur")]))))))) }

def c_Modules__sqlite_cursor_c_check_cursor_L480_spec : Prop :=
  ∀ (h : CHeap) (o_cur : Nat),
    (((evalUnOp .not (h.fields o_cur "initialized"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_cur "initialized"))).truthy = false → ((h.fields o_cur "closed")).truthy = true → ((callCFuncHeap c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_cur "initialized"))).truthy = false → ((h.fields o_cur "closed")).truthy = false → ((callCFuncHeap c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h).fields = ((defaultCEnv "check_cursor_locked" [(.ptr o_cur)] (defaultCEnv "pysqlite_check_connection" [((defaultCEnv "pysqlite_check_thread" [(h.fields o_cur "connection")] h).2.fields o_cur "connection")] (defaultCEnv "pysqlite_check_thread" [(h.fields o_cur "connection")] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_cursor_c_check_cursor_L480_fn [(.ptr o_cur)] h).exc = ((defaultCEnv "check_cursor_locked" [(.ptr o_cur)] (defaultCEnv "pysqlite_check_connection" [((defaultCEnv "pysqlite_check_thread" [(h.fields o_cur "connection")] h).2.fields o_cur "connection")] (defaultCEnv "pysqlite_check_thread" [(h.fields o_cur "connection")] h).2).2).2).exc))

theorem c_Modules__sqlite_cursor_c_check_cursor_L480_thm : c_Modules__sqlite_cursor_c_check_cursor_L480_spec := by unfold c_Modules__sqlite_cursor_c_check_cursor_L480_spec c_Modules__sqlite_cursor_c_check_cursor_L480_fn; c_wp

/-- Mirror of `Objects/genobject.c:829-834` (`gen_repr`). -/
def c_Objects_genobject_c_gen_repr_L829_fn : CFunc :=
  { name := "gen_repr"
    pyFile := "Objects/genobject.c"
    lineStart := 829
    lineEnd := 834
    params := ["self"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<generator object %S at %p>"), (.field (.var "gen") "gi_qualname"), (.var "gen")]))) }

def c_Objects_genobject_c_gen_repr_L829_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_genobject_c_gen_repr_L829_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<generator object %S at %p>"), (h.fields o_self "gi_qualname"), (.ptr o_self)] h).1

theorem c_Objects_genobject_c_gen_repr_L829_thm : c_Objects_genobject_c_gen_repr_L829_spec := by unfold c_Objects_genobject_c_gen_repr_L829_spec c_Objects_genobject_c_gen_repr_L829_fn; c_wp

/-- Mirror of `Objects/genobject.c:891-914` (`gen_getyieldfrom`). -/
def c_Objects_genobject_c_gen_getyieldfrom_L891_fn : CFunc :=
  { name := "gen_getyieldfrom"
    pyFile := "Objects/genobject.c"
    lineStart := 891
    lineEnd := 914
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.ifElse (.binop .ne (.var "frame_state") (.var "FRAME_SUSPENDED_YIELD_FROM")) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.call "PyStackRef_AsPyObjectBorrow" [(.call "_PyFrame_StackPeek" [(.unop .addr (.field (.var "gen") "gi_iframe")), (.int 2)])])]))))) }

def c_Objects_genobject_c_gen_getyieldfrom_L891_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .ne (h.fields o_self "gi_frame_state") .null)).truthy = true → (callCFuncRet c_Objects_genobject_c_gen_getyieldfrom_L891_fn [(.ptr o_self), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .ne (h.fields o_self "gi_frame_state") .null)).truthy = false → (callCFuncRet c_Objects_genobject_c_gen_getyieldfrom_L891_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [(defaultCEnv "_PyFrame_StackPeek" [(evalUnOp .addr (h.fields o_self "gi_iframe")), (.int 2)] h).1] (defaultCEnv "_PyFrame_StackPeek" [(evalUnOp .addr (h.fields o_self "gi_iframe")), (.int 2)] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [(defaultCEnv "_PyFrame_StackPeek" [(evalUnOp .addr (h.fields o_self "gi_iframe")), (.int 2)] h).1] (defaultCEnv "_PyFrame_StackPeek" [(evalUnOp .addr (h.fields o_self "gi_iframe")), (.int 2)] h).2).2).1))

theorem c_Objects_genobject_c_gen_getyieldfrom_L891_thm : c_Objects_genobject_c_gen_getyieldfrom_L891_spec := by unfold c_Objects_genobject_c_gen_getyieldfrom_L891_spec c_Objects_genobject_c_gen_getyieldfrom_L891_fn; c_wp

/-- Mirror of `Objects/genobject.c:954-965` (`_gen_getframe`). -/
def c_Objects_genobject_c__gen_getframe_L954_fn : CFunc :=
  { name := "_gen_getframe"
    pyFile := "Objects/genobject.c"
    lineStart := 954
    lineEnd := 965
    params := ["gen", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "gen"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.ifElse (.binop .eq (.var "frame_state") (.var "FRAME_CLEARED")) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_XNewRef" [(.call "_PyFrame_GetFrameObject" [(.unop .addr (.field (.var "gen") "gi_iframe"))])]))))) }

def c_Objects_genobject_c__gen_getframe_L954_spec : Prop :=
  ∀ (h : CHeap) (o_gen : Nat) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c__gen_getframe_L954_fn [(.ptr o_gen), a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2.fields o_gen "gi_frame_state") .null)).truthy = true → (callCFuncRet c_Objects_genobject_c__gen_getframe_L954_fn [(.ptr o_gen), a_name] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2.fields o_gen "gi_frame_state") .null)).truthy = false → (callCFuncRet c_Objects_genobject_c__gen_getframe_L954_fn [(.ptr o_gen), a_name] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "_PyFrame_GetFrameObject" [(evalUnOp .addr ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2.fields o_gen "gi_iframe"))] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2).1] (defaultCEnv "_PyFrame_GetFrameObject" [(evalUnOp .addr ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2.fields o_gen "gi_iframe"))] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_gen), a_name] h).2).2).1))

theorem c_Objects_genobject_c__gen_getframe_L954_thm : c_Objects_genobject_c__gen_getframe_L954_spec := by unfold c_Objects_genobject_c__gen_getframe_L954_spec c_Objects_genobject_c__gen_getframe_L954_fn; c_wp

/-- Mirror of `Objects/genobject.c:968-972` (`gen_getframe`). -/
def c_Objects_genobject_c_gen_getframe_L968_fn : CFunc :=
  { name := "gen_getframe"
    pyFile := "Objects/genobject.c"
    lineStart := 968
    lineEnd := 972
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.ret (.call "_gen_getframe" [(.var "gen"), (.str "gi_frame")]))) }

def c_Objects_genobject_c_gen_getframe_L968_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_getframe_L968_fn [a_self, a__unused_ignored] h = (defaultCEnv "_gen_getframe" [a_self, (.str "gi_frame")] h).1

theorem c_Objects_genobject_c_gen_getframe_L968_thm : c_Objects_genobject_c_gen_getframe_L968_spec := by unfold c_Objects_genobject_c_gen_getframe_L968_spec c_Objects_genobject_c_gen_getframe_L968_fn; c_wp

/-- Mirror of `Objects/genobject.c:975-981` (`_gen_getcode`). -/
def c_Objects_genobject_c__gen_getcode_L975_fn : CFunc :=
  { name := "_gen_getcode"
    pyFile := "Objects/genobject.c"
    lineStart := 975
    lineEnd := 981
    params := ["gen", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "gen"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.call "_PyGen_GetCode" [(.var "gen")])]))) }

def c_Objects_genobject_c__gen_getcode_L975_spec : Prop :=
  ∀ (h : CHeap) (a_gen : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_gen, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c__gen_getcode_L975_fn [a_gen, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_gen, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c__gen_getcode_L975_fn [a_gen, a_name] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_PyGen_GetCode" [a_gen] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_gen, a_name] h).2).1] (defaultCEnv "_PyGen_GetCode" [a_gen] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), a_gen, a_name] h).2).2).1))

theorem c_Objects_genobject_c__gen_getcode_L975_thm : c_Objects_genobject_c__gen_getcode_L975_spec := by unfold c_Objects_genobject_c__gen_getcode_L975_spec c_Objects_genobject_c__gen_getcode_L975_fn; c_wp

/-- Mirror of `Objects/genobject.c:984-988` (`gen_getcode`). -/
def c_Objects_genobject_c_gen_getcode_L984_fn : CFunc :=
  { name := "gen_getcode"
    pyFile := "Objects/genobject.c"
    lineStart := 984
    lineEnd := 988
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.ret (.call "_gen_getcode" [(.var "gen"), (.str "gi_code")]))) }

def c_Objects_genobject_c_gen_getcode_L984_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_getcode_L984_fn [a_self, a__unused_ignored] h = (defaultCEnv "_gen_getcode" [a_self, (.str "gi_code")] h).1

theorem c_Objects_genobject_c_gen_getcode_L984_thm : c_Objects_genobject_c_gen_getcode_L984_spec := by unfold c_Objects_genobject_c_gen_getcode_L984_spec c_Objects_genobject_c_gen_getcode_L984_fn; c_wp

/-- Mirror of `Objects/genobject.c:1011-1019` (`gen_sizeof`). -/
def c_Objects_genobject_c_gen_sizeof_L1011_fn : CFunc :=
  { name := "gen_sizeof"
    pyFile := "Objects/genobject.c"
    lineStart := 1011
    lineEnd := 1019
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "op")) (.seq (.assignLocal "res" (.binop .add (.opaque "OffsetOfExpr" []) (.opaque "OffsetOfExpr" []))) (.seq (.callAssign "code" "_PyGen_GetCode" [(.var "gen")]) (.seq (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.call "_PyFrame_NumSlotsForCodeObject" [(.var "code")]) (.opaque "sizeof_PyObject__" [])))) (.ret (.call "PyLong_FromSsize_t" [(.var "res")])))))) }

def c_Objects_genobject_c_gen_sizeof_L1011_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_sizeof_L1011_fn [a_op, a__unused_ignored] h = (defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .add (evalBinOp .add (.opaque "OffsetOfExpr" []) (.opaque "OffsetOfExpr" [])) (evalBinOp .mul (defaultCEnv "_PyFrame_NumSlotsForCodeObject" [(defaultCEnv "_PyGen_GetCode" [a_op] h).1] (defaultCEnv "_PyGen_GetCode" [a_op] h).2).1 (.opaque "sizeof_PyObject__" [])))] (defaultCEnv "_PyFrame_NumSlotsForCodeObject" [(defaultCEnv "_PyGen_GetCode" [a_op] h).1] (defaultCEnv "_PyGen_GetCode" [a_op] h).2).2).1

theorem c_Objects_genobject_c_gen_sizeof_L1011_thm : c_Objects_genobject_c_gen_sizeof_L1011_spec := by unfold c_Objects_genobject_c_gen_sizeof_L1011_spec c_Objects_genobject_c_gen_sizeof_L1011_fn; c_wp

/-- Mirror of `Objects/genobject.c:1202-1205` (`PyGen_NewWithQualName`). -/
def c_Objects_genobject_c_PyGen_NewWithQualName_L1202_fn : CFunc :=
  { name := "PyGen_NewWithQualName"
    pyFile := "Objects/genobject.c"
    lineStart := 1202
    lineEnd := 1205
    params := ["f", "name", "qualname"]
    body := (.ret (.call "gen_new_with_qualname" [(.unop .addr (.var "PyGen_Type")), (.var "f"), (.var "name"), (.var "qualname")])) }

def c_Objects_genobject_c_PyGen_NewWithQualName_L1202_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_name : CVal) (a_qualname : CVal),
    callCFuncRet c_Objects_genobject_c_PyGen_NewWithQualName_L1202_fn [a_f, a_name, a_qualname] h = (defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr .null), a_f, a_name, a_qualname] h).1

theorem c_Objects_genobject_c_PyGen_NewWithQualName_L1202_thm : c_Objects_genobject_c_PyGen_NewWithQualName_L1202_spec := by unfold c_Objects_genobject_c_PyGen_NewWithQualName_L1202_spec c_Objects_genobject_c_PyGen_NewWithQualName_L1202_fn; c_wp

/-- Mirror of `Objects/genobject.c:1208-1211` (`PyGen_New`). -/
def c_Objects_genobject_c_PyGen_New_L1208_fn : CFunc :=
  { name := "PyGen_New"
    pyFile := "Objects/genobject.c"
    lineStart := 1208
    lineEnd := 1211
    params := ["f"]
    body := (.ret (.call "gen_new_with_qualname" [(.unop .addr (.var "PyGen_Type")), (.var "f"), (.int 0), (.int 0)])) }

def c_Objects_genobject_c_PyGen_New_L1208_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal),
    callCFuncRet c_Objects_genobject_c_PyGen_New_L1208_fn [a_f] h = (defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr .null), a_f, (.int 0), (.int 0)] h).1

theorem c_Objects_genobject_c_PyGen_New_L1208_thm : c_Objects_genobject_c_PyGen_New_L1208_spec := by unfold c_Objects_genobject_c_PyGen_New_L1208_spec c_Objects_genobject_c_PyGen_New_L1208_fn; c_wp

/-- Mirror of `Objects/genobject.c:1287-1292` (`coro_repr`). -/
def c_Objects_genobject_c_coro_repr_L1287_fn : CFunc :=
  { name := "coro_repr"
    pyFile := "Objects/genobject.c"
    lineStart := 1287
    lineEnd := 1292
    params := ["self"]
    body := (.seq (.assignLocal "coro" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<coroutine object %S at %p>"), (.field (.var "coro") "cr_qualname"), (.var "coro")]))) }

def c_Objects_genobject_c_coro_repr_L1287_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_genobject_c_coro_repr_L1287_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<coroutine object %S at %p>"), (h.fields o_self "cr_qualname"), (.ptr o_self)] h).1

theorem c_Objects_genobject_c_coro_repr_L1287_thm : c_Objects_genobject_c_coro_repr_L1287_spec := by unfold c_Objects_genobject_c_coro_repr_L1287_spec c_Objects_genobject_c_coro_repr_L1287_fn; c_wp

/-- Mirror of `Objects/genobject.c:1295-1304` (`coro_await`). -/
def c_Objects_genobject_c_coro_await_L1295_fn : CFunc :=
  { name := "coro_await"
    pyFile := "Objects/genobject.c"
    lineStart := 1295
    lineEnd := 1304
    params := ["coro"]
    body := (.seq (.callAssign "cw" "_PyObject_GC_New" [(.unop .addr (.var "_PyCoroWrapper_Type"))]) (.seq (.ifElse (.binop .eq (.var "cw") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "cw") "cw_coroutine" (.call "_Py_NewRef" [(.var "coro")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/genobject.c"), (.int 1302), (.var "cw")])) (.ret (.var "cw")))))) }

def c_Objects_genobject_c_coro_await_L1295_spec : Prop :=
  ∀ (h : CHeap) (a_coro : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_coro_await_L1295_fn [a_coro] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c_coro_await_L1295_fn [a_coro] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1))

theorem c_Objects_genobject_c_coro_await_L1295_thm : c_Objects_genobject_c_coro_await_L1295_spec := by unfold c_Objects_genobject_c_coro_await_L1295_spec c_Objects_genobject_c_coro_await_L1295_fn; c_wp

/-- Mirror of `Objects/genobject.c:1307-1310` (`cr_getframe`). -/
def c_Objects_genobject_c_cr_getframe_L1307_fn : CFunc :=
  { name := "cr_getframe"
    pyFile := "Objects/genobject.c"
    lineStart := 1307
    lineEnd := 1310
    params := ["coro", "_unused_ignored"]
    body := (.ret (.call "_gen_getframe" [(.var "coro"), (.str "cr_frame")])) }

def c_Objects_genobject_c_cr_getframe_L1307_spec : Prop :=
  ∀ (h : CHeap) (a_coro : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_cr_getframe_L1307_fn [a_coro, a__unused_ignored] h = (defaultCEnv "_gen_getframe" [a_coro, (.str "cr_frame")] h).1

theorem c_Objects_genobject_c_cr_getframe_L1307_thm : c_Objects_genobject_c_cr_getframe_L1307_spec := by unfold c_Objects_genobject_c_cr_getframe_L1307_spec c_Objects_genobject_c_cr_getframe_L1307_fn; c_wp

/-- Mirror of `Objects/genobject.c:1313-1316` (`cr_getcode`). -/
def c_Objects_genobject_c_cr_getcode_L1313_fn : CFunc :=
  { name := "cr_getcode"
    pyFile := "Objects/genobject.c"
    lineStart := 1313
    lineEnd := 1316
    params := ["coro", "_unused_ignored"]
    body := (.ret (.call "_gen_getcode" [(.var "coro"), (.str "cr_code")])) }

def c_Objects_genobject_c_cr_getcode_L1313_spec : Prop :=
  ∀ (h : CHeap) (a_coro : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_cr_getcode_L1313_fn [a_coro, a__unused_ignored] h = (defaultCEnv "_gen_getcode" [a_coro, (.str "cr_code")] h).1

theorem c_Objects_genobject_c_cr_getcode_L1313_thm : c_Objects_genobject_c_cr_getcode_L1313_spec := by unfold c_Objects_genobject_c_cr_getcode_L1313_spec c_Objects_genobject_c_cr_getcode_L1313_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-genericaliasobject-c-ga-mro-entries-L768"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_mro_entries"]
    statement := "ga_mro_entries satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genericaliasobject.c:768-772"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_mro_entries_L768_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_mro_entries_L768_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-instancecheck-L775"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_instancecheck"]
    statement := "ga_instancecheck satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/genericaliasobject.c:775-780"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_instancecheck_L775_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_instancecheck_L775_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-subclasscheck-L783"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_subclasscheck"]
    statement := "ga_subclasscheck satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/genericaliasobject.c:783-788"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_subclasscheck_L783_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_subclasscheck_L783_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-stmt-step-L542"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["stmt_step"]
    statement := "stmt_step satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:542-551"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_stmt_step_L542_spec
    thm := some ``c_Modules__sqlite_cursor_c_stmt_step_L542_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-execute-impl-L1035"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_execute_impl"]
    statement := "pysqlite_cursor_execute_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1035-1040"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_execute_impl_L1035_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-executemany-impl-L1053"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_executemany_impl"]
    statement := "pysqlite_cursor_executemany_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1053-1058"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_executemany_impl_L1053_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-fetchone-impl-L1200"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_fetchone_impl"]
    statement := "pysqlite_cursor_fetchone_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:1200-1211"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_fetchone_impl_L1200_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-setinputsizes-impl-L1295"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_setinputsizes_impl"]
    statement := "pysqlite_cursor_setinputsizes_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1295-1299"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setinputsizes_impl_L1295_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-setoutputsize-impl-L1312"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_setoutputsize_impl"]
    statement := "pysqlite_cursor_setoutputsize_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1312-1317"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setoutputsize_impl_L1312_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-sqlite3-Cursor-arraysize-get-impl-L1367"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["_sqlite3_Cursor_arraysize_get_impl"]
    statement := "_sqlite3_Cursor_arraysize_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1367-1371"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_spec
    thm := some ``c_Modules__sqlite_cursor_c__sqlite3_Cursor_arraysize_get_impl_L1367_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-cursor-get-row-factory-L1414"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["cursor_get_row_factory"]
    statement := "cursor_get_row_factory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/cursor.c:1414-1418"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_spec
    thm := some ``c_Modules__sqlite_cursor_c_cursor_get_row_factory_L1414_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-cursor-setup-types-L1465"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["pysqlite_cursor_setup_types"]
    statement := "pysqlite_cursor_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:1465-1474"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_spec
    thm := some ``c_Modules__sqlite_cursor_c_pysqlite_cursor_setup_types_L1465_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-GetCode-L69"
    pyFile := "Objects/genobject.c"
    pyFns := ["_PyGen_GetCode"]
    statement := "_PyGen_GetCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:69-71"
    status := .proven
    prop := ``c_Objects_genobject_c__PyGen_GetCode_L69_spec
    thm := some ``c_Objects_genobject_c__PyGen_GetCode_L69_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-GetCode-L74"
    pyFile := "Objects/genobject.c"
    pyFns := ["PyGen_GetCode"]
    statement := "PyGen_GetCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:74-79"
    status := .proven
    prop := ``c_Objects_genobject_c_PyGen_GetCode_L74_spec
    thm := some ``c_Objects_genobject_c_PyGen_GetCode_L74_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-parameters-L877"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_parameters"]
    statement := "ga_parameters satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genericaliasobject.c:877-884"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_parameters_L877_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_parameters_L877_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-unpacked-tuple-args-L887"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_unpacked_tuple_args"]
    statement := "ga_unpacked_tuple_args satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genericaliasobject.c:887-894"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_unpacked_tuple_args_L887_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-iter-L1052"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_iter"]
    statement := "ga_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genericaliasobject.c:1052-1060"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_iter_L1052_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_iter_L1052_thm },
  { id := "c-wp-Objects-genericaliasobject-c-Py-GenericAlias-L1092"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["Py_GenericAlias"]
    statement := "Py_GenericAlias satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/genericaliasobject.c:1092-1104"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_spec
    thm := some ``c_Objects_genericaliasobject_c_Py_GenericAlias_L1092_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-check-cursor-locked-L51"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["check_cursor_locked"]
    statement := "check_cursor_locked satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:51-59"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_check_cursor_locked_L51_spec
    thm := some ``c_Modules__sqlite_cursor_c_check_cursor_locked_L51_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-cursor-cannot-reset-stmt-error-L89"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["cursor_cannot_reset_stmt_error"]
    statement := "cursor_cannot_reset_stmt_error satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/cursor.c:89-94"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_spec
    thm := some ``c_Modules__sqlite_cursor_c_cursor_cannot_reset_stmt_error_L89_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-stmt-reset-L147"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["stmt_reset"]
    statement := "stmt_reset satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:147-158"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_stmt_reset_L147_spec
    thm := some ``c_Modules__sqlite_cursor_c_stmt_reset_L147_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-check-cursor-L480"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["check_cursor"]
    statement := "check_cursor satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/cursor.c:480-501"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_check_cursor_L480_spec
    thm := some ``c_Modules__sqlite_cursor_c_check_cursor_L480_thm },
  { id := "c-wp-Objects-genobject-c-gen-repr-L829"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_repr"]
    statement := "gen_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:829-834"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_repr_L829_spec
    thm := some ``c_Objects_genobject_c_gen_repr_L829_thm },
  { id := "c-wp-Objects-genobject-c-gen-getyieldfrom-L891"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getyieldfrom"]
    statement := "gen_getyieldfrom satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genobject.c:891-914"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getyieldfrom_L891_spec
    thm := some ``c_Objects_genobject_c_gen_getyieldfrom_L891_thm },
  { id := "c-wp-Objects-genobject-c-gen-getframe-L954"
    pyFile := "Objects/genobject.c"
    pyFns := ["_gen_getframe"]
    statement := "_gen_getframe satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/genobject.c:954-965"
    status := .proven
    prop := ``c_Objects_genobject_c__gen_getframe_L954_spec
    thm := some ``c_Objects_genobject_c__gen_getframe_L954_thm },
  { id := "c-wp-Objects-genobject-c-gen-getframe-L968"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getframe"]
    statement := "gen_getframe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:968-972"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getframe_L968_spec
    thm := some ``c_Objects_genobject_c_gen_getframe_L968_thm },
  { id := "c-wp-Objects-genobject-c-gen-getcode-L975"
    pyFile := "Objects/genobject.c"
    pyFns := ["_gen_getcode"]
    statement := "_gen_getcode satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genobject.c:975-981"
    status := .proven
    prop := ``c_Objects_genobject_c__gen_getcode_L975_spec
    thm := some ``c_Objects_genobject_c__gen_getcode_L975_thm },
  { id := "c-wp-Objects-genobject-c-gen-getcode-L984"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getcode"]
    statement := "gen_getcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:984-988"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getcode_L984_spec
    thm := some ``c_Objects_genobject_c_gen_getcode_L984_thm },
  { id := "c-wp-Objects-genobject-c-gen-sizeof-L1011"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_sizeof"]
    statement := "gen_sizeof satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1011-1019"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_sizeof_L1011_spec
    thm := some ``c_Objects_genobject_c_gen_sizeof_L1011_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-NewWithQualName-L1202"
    pyFile := "Objects/genobject.c"
    pyFns := ["PyGen_NewWithQualName"]
    statement := "PyGen_NewWithQualName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1202-1205"
    status := .proven
    prop := ``c_Objects_genobject_c_PyGen_NewWithQualName_L1202_spec
    thm := some ``c_Objects_genobject_c_PyGen_NewWithQualName_L1202_thm },
  { id := "c-wp-Objects-genobject-c-PyGen-New-L1208"
    pyFile := "Objects/genobject.c"
    pyFns := ["PyGen_New"]
    statement := "PyGen_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1208-1211"
    status := .proven
    prop := ``c_Objects_genobject_c_PyGen_New_L1208_spec
    thm := some ``c_Objects_genobject_c_PyGen_New_L1208_thm },
  { id := "c-wp-Objects-genobject-c-coro-repr-L1287"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_repr"]
    statement := "coro_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1287-1292"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_repr_L1287_spec
    thm := some ``c_Objects_genobject_c_coro_repr_L1287_thm },
  { id := "c-wp-Objects-genobject-c-coro-await-L1295"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_await"]
    statement := "coro_await satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genobject.c:1295-1304"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_await_L1295_spec
    thm := some ``c_Objects_genobject_c_coro_await_L1295_thm },
  { id := "c-wp-Objects-genobject-c-cr-getframe-L1307"
    pyFile := "Objects/genobject.c"
    pyFns := ["cr_getframe"]
    statement := "cr_getframe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1307-1310"
    status := .proven
    prop := ``c_Objects_genobject_c_cr_getframe_L1307_spec
    thm := some ``c_Objects_genobject_c_cr_getframe_L1307_thm },
  { id := "c-wp-Objects-genobject-c-cr-getcode-L1313"
    pyFile := "Objects/genobject.c"
    pyFns := ["cr_getcode"]
    statement := "cr_getcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1313-1316"
    status := .proven
    prop := ``c_Objects_genobject_c_cr_getcode_L1313_spec
    thm := some ``c_Objects_genobject_c_cr_getcode_L1313_thm }
]

end PyLean.CWP.CWave6d
