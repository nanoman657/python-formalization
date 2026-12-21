import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_sqlite/connection.c:1789-1799` (`pysqlite_connection_get_isolation_level`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_fn : CFunc :=
  { name := "pysqlite_connection_get_isolation_level"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1789
    lineEnd := 1799
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "isolation_level") (.int 0)) (.ret (.call "PyUnicode_FromString" [(.field (.var "self") "isolation_level")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_fn [(.ptr o_op), a__unused_closure] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = false → ((evalBinOp .ne ((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "isolation_level") (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "isolation_level")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = false → ((evalBinOp .ne ((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "isolation_level") (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_thm : c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_spec c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1802-1809` (`pysqlite_connection_get_total_changes`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_fn : CFunc :=
  { name := "pysqlite_connection_get_total_changes"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1802
    lineEnd := 1809
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromLong" [(.call "sqlite3_total_changes" [(.field (.var "self") "db")])])))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_fn [(.ptr o_op), a__unused_closure] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "sqlite3_total_changes" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2).1] (defaultCEnv "sqlite3_total_changes" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2).2).1))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_thm : c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_spec c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1812-1822` (`pysqlite_connection_get_in_transaction`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_fn : CFunc :=
  { name := "pysqlite_connection_get_in_transaction"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1812
    lineEnd := 1822
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")])) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_fn [(.ptr o_op), a__unused_closure] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "sqlite3_get_autocommit" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "sqlite3_get_autocommit" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2.fields o_op "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_op)] h).2).1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.bool false))))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_thm : c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_spec c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:2042-2057` (`pysqlite_connection_interrupt_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_fn : CFunc :=
  { name := "pysqlite_connection_interrupt_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2042
    lineEnd := 2057
    params := ["self"]
    body := (.seq (.assignLocal "retval" (.int 0)) (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) .nop .nop) (.seq (.exprStmt (.call "sqlite3_interrupt" [(.field (.var "self") "db")])) (.seq (.callAssign "retval" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.ret (.var "retval")))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "sqlite3_interrupt" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).2.fields o_self "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "sqlite3_interrupt" [((defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).2.fields o_self "db")] (defaultCEnv "pysqlite_check_connection" [(.ptr o_self)] h).2).2).1))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_thm : c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_spec c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:2389-2396` (`pysqlite_connection_enter_impl`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_fn : CFunc :=
  { name := "pysqlite_connection_enter_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2389
    lineEnd := 2396
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "pysqlite_check_connection" [(.var "self")])) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "self")]))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [a_self] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_fn [a_self] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "pysqlite_check_connection" [a_self] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] (defaultCEnv "pysqlite_check_connection" [a_self] h).2).1))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_thm : c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_spec c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:2493-2497` (`getlimit_impl`). -/
def c_Modules__sqlite_connection_c_getlimit_impl_L2493_fn : CFunc :=
  { name := "getlimit_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2493
    lineEnd := 2497
    params := ["self", "category"]
    body := (.ret (.call "setlimit_impl" [(.var "self"), (.var "category"), (.unop .neg (.int 1))])) }

def c_Modules__sqlite_connection_c_getlimit_impl_L2493_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_category : CVal),
    callCFuncRet c_Modules__sqlite_connection_c_getlimit_impl_L2493_fn [a_self, a_category] h = (defaultCEnv "setlimit_impl" [a_self, a_category, (evalUnOp .neg (.int 1))] h).1

theorem c_Modules__sqlite_connection_c_getlimit_impl_L2493_thm : c_Modules__sqlite_connection_c_getlimit_impl_L2493_spec := by unfold c_Modules__sqlite_connection_c_getlimit_impl_L2493_spec c_Modules__sqlite_connection_c_getlimit_impl_L2493_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:2658-2661` (`get_sig`). -/
def c_Modules__sqlite_connection_c_get_sig_L2658_fn : CFunc :=
  { name := "get_sig"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2658
    lineEnd := 2661
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "(sql, /)")])) }

def c_Modules__sqlite_connection_c_get_sig_L2658_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules__sqlite_connection_c_get_sig_L2658_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [(.str "(sql, /)")] h).1

theorem c_Modules__sqlite_connection_c_get_sig_L2658_thm : c_Modules__sqlite_connection_c_get_sig_L2658_spec := by unfold c_Modules__sqlite_connection_c_get_sig_L2658_spec c_Modules__sqlite_connection_c_get_sig_L2658_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:2751-2760` (`pysqlite_connection_setup_types`). -/
def c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_fn : CFunc :=
  { name := "pysqlite_connection_setup_types"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2751
    lineEnd := 2760
    params := ["module"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "connection_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "ConnectionType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_fn [a_module] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_fn [a_module] h = (.int 0)))

theorem c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_thm : c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_spec c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_fn; c_wp

/-- Mirror of `Objects/descrobject.c:34-39` (`descr_name`). -/
def c_Objects_descrobject_c_descr_name_L34_fn : CFunc :=
  { name := "descr_name"
    pyFile := "Objects/descrobject.c"
    lineStart := 34
    lineEnd := 39
    params := ["descr"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "descr") "d_name") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "descr") "d_name")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.field (.var "descr") "d_name")) .nop) (.ret (.int 0))) }

def c_Objects_descrobject_c_descr_name_L34_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat),
    (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (.int 0)) (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).2).1)).truthy = true → (callCFuncRet c_Objects_descrobject_c_descr_name_L34_fn [(.ptr o_descr)] h = ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).2).2.fields o_descr "d_name"))) ∧
    (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (.int 0)) (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h).2).1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_name_L34_fn [(.ptr o_descr)] h = (.int 0)))

theorem c_Objects_descrobject_c_descr_name_L34_thm : c_Objects_descrobject_c_descr_name_L34_spec := by unfold c_Objects_descrobject_c_descr_name_L34_spec c_Objects_descrobject_c_descr_name_L34_fn; c_wp

/-- Mirror of `Objects/descrobject.c:56-59` (`method_repr`). -/
def c_Objects_descrobject_c_method_repr_L56_fn : CFunc :=
  { name := "method_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 56
    lineEnd := 59
    params := ["descr"]
    body := (.ret (.call "descr_repr" [(.var "descr"), (.str "method")])) }

def c_Objects_descrobject_c_method_repr_L56_spec : Prop :=
  ∀ (h : CHeap) (a_descr : CVal),
    callCFuncRet c_Objects_descrobject_c_method_repr_L56_fn [a_descr] h = (defaultCEnv "descr_repr" [a_descr, (.str "method")] h).1

theorem c_Objects_descrobject_c_method_repr_L56_thm : c_Objects_descrobject_c_method_repr_L56_spec := by unfold c_Objects_descrobject_c_method_repr_L56_spec c_Objects_descrobject_c_method_repr_L56_fn; c_wp

/-- Mirror of `Objects/descrobject.c:62-65` (`member_repr`). -/
def c_Objects_descrobject_c_member_repr_L62_fn : CFunc :=
  { name := "member_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 62
    lineEnd := 65
    params := ["descr"]
    body := (.ret (.call "descr_repr" [(.var "descr"), (.str "member")])) }

def c_Objects_descrobject_c_member_repr_L62_spec : Prop :=
  ∀ (h : CHeap) (a_descr : CVal),
    callCFuncRet c_Objects_descrobject_c_member_repr_L62_fn [a_descr] h = (defaultCEnv "descr_repr" [a_descr, (.str "member")] h).1

theorem c_Objects_descrobject_c_member_repr_L62_thm : c_Objects_descrobject_c_member_repr_L62_spec := by unfold c_Objects_descrobject_c_member_repr_L62_spec c_Objects_descrobject_c_member_repr_L62_fn; c_wp

/-- Mirror of `Objects/descrobject.c:68-71` (`getset_repr`). -/
def c_Objects_descrobject_c_getset_repr_L68_fn : CFunc :=
  { name := "getset_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 68
    lineEnd := 71
    params := ["descr"]
    body := (.ret (.call "descr_repr" [(.var "descr"), (.str "attribute")])) }

def c_Objects_descrobject_c_getset_repr_L68_spec : Prop :=
  ∀ (h : CHeap) (a_descr : CVal),
    callCFuncRet c_Objects_descrobject_c_getset_repr_L68_fn [a_descr] h = (defaultCEnv "descr_repr" [a_descr, (.str "attribute")] h).1

theorem c_Objects_descrobject_c_getset_repr_L68_thm : c_Objects_descrobject_c_getset_repr_L68_spec := by unfold c_Objects_descrobject_c_getset_repr_L68_spec c_Objects_descrobject_c_getset_repr_L68_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:126-137` (`sqlite3_int64_converter`). -/
def c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn : CFunc :=
  { name := "sqlite3_int64_converter"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 126
    lineEnd := 137
    params := ["obj", "result"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected 'int'")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_pysqlite_long_as_int64" [(.var "obj")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.int 1))))) }

def c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (.int 1) (.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn [a_obj, a_result] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (.int 1) (.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_pysqlite_long_as_int64" [a_obj] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (.int 1) (.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn [a_obj, a_result] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (.int 1) (.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_pysqlite_long_as_int64" [a_obj] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (.int 1) (.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn [a_obj, a_result] h = (.int 1)))

theorem c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_thm : c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_spec := by unfold c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_spec c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:431-443` (`remove_callbacks`). -/
def c_Modules__sqlite_connection_c_remove_callbacks_L431_fn : CFunc :=
  { name := "remove_callbacks"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 431
    lineEnd := 443
    params := ["db"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "rc" "sqlite3_trace_v2" [(.var "db"), (.int 1), (.int 0), (.int 0)]) (.seq (.exprStmt (.var "rc")) (.seq (.exprStmt (.call "sqlite3_progress_handler" [(.var "db"), (.int 0), (.int 0), (.int 0)])) (.seq (.callAssign "rc" "sqlite3_set_authorizer" [(.var "db"), (.int 0), (.int 0)]) (.exprStmt (.var "rc"))))))) }

def c_Modules__sqlite_connection_c_remove_callbacks_L431_spec : Prop :=
  ∀ (h : CHeap) (a_db : CVal),
    (callCFuncHeap c_Modules__sqlite_connection_c_remove_callbacks_L431_fn [a_db] h).fields = ((defaultCEnv "sqlite3_set_authorizer" [a_db, (.int 0), (.int 0)] (defaultCEnv "sqlite3_progress_handler" [a_db, (.int 0), (.int 0), (.int 0)] (defaultCEnv "sqlite3_trace_v2" [a_db, (.int 1), (.int 0), (.int 0)] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_connection_c_remove_callbacks_L431_fn [a_db] h).exc = ((defaultCEnv "sqlite3_set_authorizer" [a_db, (.int 0), (.int 0)] (defaultCEnv "sqlite3_progress_handler" [a_db, (.int 0), (.int 0), (.int 0)] (defaultCEnv "sqlite3_trace_v2" [a_db, (.int 1), (.int 0), (.int 0)] h).2).2).2).exc

theorem c_Modules__sqlite_connection_c_remove_callbacks_L431_thm : c_Modules__sqlite_connection_c_remove_callbacks_L431_spec := by unfold c_Modules__sqlite_connection_c_remove_callbacks_L431_spec c_Modules__sqlite_connection_c_remove_callbacks_L431_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:446-472` (`connection_close`). -/
def c_Modules__sqlite_connection_c_connection_close_L446_fn : CFunc :=
  { name := "connection_close"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 446
    lineEnd := 472
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "db") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "self") "autocommit") (.var "AUTOCOMMIT_DISABLED")) (.unop .not (.call "sqlite3_get_autocommit" [(.field (.var "self") "db")]))) (.ifElse (.binop .lt (.call "connection_exec_stmt" [(.var "self"), (.str "ROLLBACK")]) (.int 0)) (.assignLocal "rc" (.unop .neg (.int 1))) .nop) .nop) (.seq (.assignLocal "db" (.field (.var "self") "db")) (.seq (.assignField (.var "self") "db" (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sqlite3_close_v2" [(.var "db")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.exprStmt (.call "free_callback_contexts" [(.var "self")])) (.ret (.var "rc"))))))))) }

def c_Modules__sqlite_connection_c_connection_close_L446_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "db") (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_connection_close_L446_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "db") (.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_self "autocommit") .null) (evalUnOp .not (defaultCEnv "sqlite3_get_autocommit" [(h.fields o_self "db")] h).1))).truthy = true → ((evalBinOp .lt (defaultCEnv "connection_exec_stmt" [(.ptr o_self), (.str "ROLLBACK")] (defaultCEnv "sqlite3_get_autocommit" [(h.fields o_self "db")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_connection_close_L446_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_self "db") (.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_self "autocommit") .null) (evalUnOp .not (defaultCEnv "sqlite3_get_autocommit" [(h.fields o_self "db")] h).1))).truthy = true → ((evalBinOp .lt (defaultCEnv "connection_exec_stmt" [(.ptr o_self), (.str "ROLLBACK")] (defaultCEnv "sqlite3_get_autocommit" [(h.fields o_self "db")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_close_L446_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "db") (.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_self "autocommit") .null) (evalUnOp .not (defaultCEnv "sqlite3_get_autocommit" [(h.fields o_self "db")] h).1))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_connection_close_L446_fn [(.ptr o_self)] h = (.int 0)))

theorem c_Modules__sqlite_connection_c_connection_close_L446_thm : c_Modules__sqlite_connection_c_connection_close_L446_spec := by unfold c_Modules__sqlite_connection_c_connection_close_L446_spec c_Modules__sqlite_connection_c_connection_close_L446_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:566-570` (`connection_get_row_factory`). -/
def c_Modules__sqlite_connection_c_connection_get_row_factory_L566_fn : CFunc :=
  { name := "connection_get_row_factory"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 566
    lineEnd := 570
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_Py_NewRef" [(.field (.var "self") "row_factory")]))) }

def c_Modules__sqlite_connection_c_connection_get_row_factory_L566_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__sqlite_connection_c_connection_get_row_factory_L566_fn [(.ptr o_op), a_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "row_factory")] h).1

theorem c_Modules__sqlite_connection_c_connection_get_row_factory_L566_thm : c_Modules__sqlite_connection_c_connection_get_row_factory_L566_spec := by unfold c_Modules__sqlite_connection_c_connection_get_row_factory_L566_spec c_Modules__sqlite_connection_c_connection_get_row_factory_L566_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:586-590` (`connection_get_text_factory`). -/
def c_Modules__sqlite_connection_c_connection_get_text_factory_L586_fn : CFunc :=
  { name := "connection_get_text_factory"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 586
    lineEnd := 590
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_Py_NewRef" [(.field (.var "self") "text_factory")]))) }

def c_Modules__sqlite_connection_c_connection_get_text_factory_L586_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__sqlite_connection_c_connection_get_text_factory_L586_fn [(.ptr o_op), a_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "text_factory")] h).1

theorem c_Modules__sqlite_connection_c_connection_get_text_factory_L586_thm : c_Modules__sqlite_connection_c_connection_get_text_factory_L586_spec := by unfold c_Modules__sqlite_connection_c_connection_get_text_factory_L586_spec c_Modules__sqlite_connection_c_connection_get_text_factory_L586_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:718-734` (`pysqlite_check_connection`). -/
def c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn : CFunc :=
  { name := "pysqlite_check_connection"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 718
    lineEnd := 734
    params := ["con"]
    body := (.seq (.ifElse (.unop .not (.field (.var "con") "initialized")) (.seq (.callAssign "state" "pysqlite_get_state_by_type" [(.call "_Py_TYPE_impl" [(.var "con")])]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "Base Connection.__init__ not called.")])) (.ret (.int 0)))) .nop) (.ifElse (.unop .not (.field (.var "con") "db")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.field (.var "con") "state") "ProgrammingError"), (.str "Cannot operate on a closed database.")])) (.ret (.int 0))) (.ret (.int 1)))) }

def c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_spec : Prop :=
  ∀ (h : CHeap) (o_con : Nat),
    (((evalUnOp .not (h.fields o_con "initialized"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn [(.ptr o_con)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn [(.ptr o_con)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_con "initialized"))).truthy = false → ((evalUnOp .not (h.fields o_con "db"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn [(.ptr o_con)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn [(.ptr o_con)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_con "initialized"))).truthy = false → ((evalUnOp .not (h.fields o_con "db"))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn [(.ptr o_con)] h = (.int 1)))

theorem c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_thm : c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_spec c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1122-1129` (`free_callback_context`). -/
def c_Modules__sqlite_connection_c_free_callback_context_L1122_fn : CFunc :=
  { name := "free_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1122
    lineEnd := 1129
    params := ["ctx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "ctx") "callable")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "ctx") "module")])) (.exprStmt (.call "PyMem_Free" [(.var "ctx")])))))) }

def c_Modules__sqlite_connection_c_free_callback_context_L1122_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (callCFuncHeap c_Modules__sqlite_connection_c_free_callback_context_L1122_fn [(.ptr o_ctx)] h).fields = ((defaultCEnv "PyMem_Free" [(.ptr o_ctx)] (defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_XDECREF" [(h.fields o_ctx "callable")] h).2.fields o_ctx "module")] (defaultCEnv "Py_XDECREF" [(h.fields o_ctx "callable")] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_connection_c_free_callback_context_L1122_fn [(.ptr o_ctx)] h).exc = ((defaultCEnv "PyMem_Free" [(.ptr o_ctx)] (defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_XDECREF" [(h.fields o_ctx "callable")] h).2.fields o_ctx "module")] (defaultCEnv "Py_XDECREF" [(h.fields o_ctx "callable")] h).2).2).2).exc

theorem c_Modules__sqlite_connection_c_free_callback_context_L1122_thm : c_Modules__sqlite_connection_c_free_callback_context_L1122_spec := by unfold c_Modules__sqlite_connection_c_free_callback_context_L1122_spec c_Modules__sqlite_connection_c_free_callback_context_L1122_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1132-1138` (`incref_callback_context`). -/
def c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn : CFunc :=
  { name := "incref_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1132
    lineEnd := 1138
    params := ["ctx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "ctx") "refcount" (.binop .add (.field (.var "ctx") "refcount") (.int 1)))))) }

def c_Modules__sqlite_connection_c_incref_callback_context_L1132_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (callCFuncHeap c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn [(.ptr o_ctx)] h).fields o_ctx "refcount" = (evalBinOp .add (h.fields o_ctx "refcount") (.int 1)) ∧
    (∀ f' : String, f' ≠ "refcount" → (callCFuncHeap c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn [(.ptr o_ctx)] h).fields o_ctx f' = h.fields o_ctx f')

theorem c_Modules__sqlite_connection_c_incref_callback_context_L1132_thm : c_Modules__sqlite_connection_c_incref_callback_context_L1132_spec := by unfold c_Modules__sqlite_connection_c_incref_callback_context_L1132_spec c_Modules__sqlite_connection_c_incref_callback_context_L1132_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1176-1187` (`check_num_params`). -/
def c_Modules__sqlite_connection_c_check_num_params_L1176_fn : CFunc :=
  { name := "check_num_params"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1176
    lineEnd := 1187
    params := ["self", "n", "name"]
    body := (.seq (.callAssign "limit" "sqlite3_limit" [(.field (.var "self") "db"), (.int 6), (.unop .neg (.int 1))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.binop .lt (.var "n") (.unop .neg (.int 1))) (.binop .gt (.var "n") (.var "limit"))) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "self") "ProgrammingError"), (.str "'%s' must be between -1 and %d, not %d"), (.var "name"), (.var "limit"), (.var "n")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Modules__sqlite_connection_c_check_num_params_L1176_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_n : CVal) (a_name : CVal),
    (((evalBinOp .or (evalBinOp .lt a_n (evalUnOp .neg (.int 1))) (evalBinOp .gt a_n (defaultCEnv "sqlite3_limit" [(h.fields o_self "db"), (.int 6), (evalUnOp .neg (.int 1))] h).1))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_check_num_params_L1176_fn [(.ptr o_self), a_n, a_name] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_check_num_params_L1176_fn [(.ptr o_self), a_n, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_n (evalUnOp .neg (.int 1))) (evalBinOp .gt a_n (defaultCEnv "sqlite3_limit" [(h.fields o_self "db"), (.int 6), (evalUnOp .neg (.int 1))] h).1))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_check_num_params_L1176_fn [(.ptr o_self), a_n, a_name] h = (.int 0)))

theorem c_Modules__sqlite_connection_c_check_num_params_L1176_thm : c_Modules__sqlite_connection_c_check_num_params_L1176_spec := by unfold c_Modules__sqlite_connection_c_check_num_params_L1176_spec c_Modules__sqlite_connection_c_check_num_params_L1176_fn; c_wp

/-- Mirror of `Modules/_sqlite/connection.c:1773-1786` (`pysqlite_check_thread`). -/
def c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn : CFunc :=
  { name := "pysqlite_check_thread"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1773
    lineEnd := 1786
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "check_same_thread") (.ifElse (.binop .ne (.call "PyThread_get_thread_ident" []) (.field (.var "self") "thread_ident")) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "self") "ProgrammingError"), (.str "SQLite objects created in a thread can only be used in that same thread. The obj"), (.field (.var "self") "thread_ident"), (.call "PyThread_get_thread_ident" [])])) (.ret (.int 0))) .nop) .nop) (.ret (.int 1))) }

def c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "check_same_thread")).truthy = true → ((evalBinOp .ne (defaultCEnv "PyThread_get_thread_ident" [] h).1 ((defaultCEnv "PyThread_get_thread_ident" [] h).2.fields o_self "thread_ident"))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((h.fields o_self "check_same_thread")).truthy = true → ((evalBinOp .ne (defaultCEnv "PyThread_get_thread_ident" [] h).1 ((defaultCEnv "PyThread_get_thread_ident" [] h).2.fields o_self "thread_ident"))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn [(.ptr o_self)] h = (.int 1))) ∧
    (((h.fields o_self "check_same_thread")).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn [(.ptr o_self)] h = (.int 1)))

theorem c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_thm : c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_spec := by unfold c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_spec c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_fn; c_wp

/-- Mirror of `Objects/descrobject.c:973-982` (`PyDescr_NewClassMethod`). -/
def c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_fn : CFunc :=
  { name := "PyDescr_NewClassMethod"
    pyFile := "Objects/descrobject.c"
    lineStart := 973
    lineEnd := 982
    params := ["type", "method"]
    body := (.seq (.callAssign "descr" "descr_new" [(.unop .addr (.var "PyClassMethodDescr_Type")), (.var "type"), (.field (.var "method") "ml_name")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.assignField (.var "descr") "d_method" (.var "method")) .nop) (.ret (.var "descr")))) }

def c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_method : Nat),
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_method "ml_name")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_fn [a_type, (.ptr o_method)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_method "ml_name")] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_method "ml_name")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_fn [a_type, (.ptr o_method)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_method "ml_name")] h).1))

theorem c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_thm : c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_spec := by unfold c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_spec c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_fn; c_wp

/-- Mirror of `Objects/descrobject.c:985-1000` (`PyDescr_NewMember`). -/
def c_Objects_descrobject_c_PyDescr_NewMember_L985_fn : CFunc :=
  { name := "PyDescr_NewMember"
    pyFile := "Objects/descrobject.c"
    lineStart := 985
    lineEnd := 1000
    params := ["type", "member"]
    body := (.seq (.ifElse (.binop .band (.field (.var "member") "flags") (.binop .shl (.int 1) (.int 3))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyDescr_NewMember used with Py_RELATIVE_OFFSET")])) (.ret (.int 0))) .nop) (.seq (.callAssign "descr" "descr_new" [(.unop .addr (.var "PyMemberDescr_Type")), (.var "type"), (.field (.var "member") "name")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.assignField (.var "descr") "d_member" (.var "member")) .nop) (.ret (.var "descr"))))) }

def c_Objects_descrobject_c_PyDescr_NewMember_L985_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_member : Nat),
    (((evalBinOp .band (h.fields o_member "flags") (evalBinOp .shl (.int 1) (.int 3)))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_PyDescr_NewMember_L985_fn [a_type, (.ptr o_member)] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_PyDescr_NewMember_L985_fn [a_type, (.ptr o_member)] h = (.int 0))) ∧
    (((evalBinOp .band (h.fields o_member "flags") (evalBinOp .shl (.int 1) (.int 3)))).truthy = false → ((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_member "name")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewMember_L985_fn [a_type, (.ptr o_member)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_member "name")] h).1)) ∧
    (((evalBinOp .band (h.fields o_member "flags") (evalBinOp .shl (.int 1) (.int 3)))).truthy = false → ((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_member "name")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewMember_L985_fn [a_type, (.ptr o_member)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_member "name")] h).1))

theorem c_Objects_descrobject_c_PyDescr_NewMember_L985_thm : c_Objects_descrobject_c_PyDescr_NewMember_L985_spec := by unfold c_Objects_descrobject_c_PyDescr_NewMember_L985_spec c_Objects_descrobject_c_PyDescr_NewMember_L985_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1003-1012` (`PyDescr_NewGetSet`). -/
def c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_fn : CFunc :=
  { name := "PyDescr_NewGetSet"
    pyFile := "Objects/descrobject.c"
    lineStart := 1003
    lineEnd := 1012
    params := ["type", "getset"]
    body := (.seq (.callAssign "descr" "descr_new" [(.unop .addr (.var "PyGetSetDescr_Type")), (.var "type"), (.field (.var "getset") "name")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.assignField (.var "descr") "d_getset" (.var "getset")) .nop) (.ret (.var "descr")))) }

def c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_getset : Nat),
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_getset "name")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_fn [a_type, (.ptr o_getset)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_getset "name")] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_getset "name")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_fn [a_type, (.ptr o_getset)] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_getset "name")] h).1))

theorem c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_thm : c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_spec := by unfold c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_spec c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1015-1026` (`PyDescr_NewWrapper`). -/
def c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_fn : CFunc :=
  { name := "PyDescr_NewWrapper"
    pyFile := "Objects/descrobject.c"
    lineStart := 1015
    lineEnd := 1026
    params := ["type", "base", "wrapped"]
    body := (.seq (.callAssign "descr" "descr_new" [(.unop .addr (.var "PyWrapperDescr_Type")), (.var "type"), (.field (.var "base") "name")]) (.seq (.ifElse (.binop .ne (.var "descr") (.int 0)) (.seq (.assignField (.var "descr") "d_base" (.var "base")) (.assignField (.var "descr") "d_wrapped" (.var "wrapped"))) .nop) (.ret (.var "descr")))) }

def c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_base : Nat) (a_wrapped : CVal),
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_base "name")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_fn [a_type, (.ptr o_base), a_wrapped] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_base "name")] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_base "name")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_fn [a_type, (.ptr o_base), a_wrapped] h = (defaultCEnv "descr_new" [(evalUnOp .addr .null), a_type, (h.fields o_base "name")] h).1))

theorem c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_thm : c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_spec := by unfold c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_spec c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1029-1032` (`PyDescr_IsData`). -/
def c_Objects_descrobject_c_PyDescr_IsData_L1029_fn : CFunc :=
  { name := "PyDescr_IsData"
    pyFile := "Objects/descrobject.c"
    lineStart := 1029
    lineEnd := 1032
    params := ["ob"]
    body := (.ret (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "ob")]) "tp_descr_set") (.int 0))) }

def c_Objects_descrobject_c_PyDescr_IsData_L1029_spec : Prop :=
  ∀ (h : CHeap) (a_ob : CVal),
    callCFuncRet c_Objects_descrobject_c_PyDescr_IsData_L1029_fn [a_ob] h = (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [a_ob] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_ob] h).2.fields o "tp_descr_set" | v => CVal.opaque "field:tp_descr_set" [v]) (.int 0))

theorem c_Objects_descrobject_c_PyDescr_IsData_L1029_thm : c_Objects_descrobject_c_PyDescr_IsData_L1029_spec := by unfold c_Objects_descrobject_c_PyDescr_IsData_L1029_spec c_Objects_descrobject_c_PyDescr_IsData_L1029_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1045-1049` (`mappingproxy_len`). -/
def c_Objects_descrobject_c_mappingproxy_len_L1045_fn : CFunc :=
  { name := "mappingproxy_len"
    pyFile := "Objects/descrobject.c"
    lineStart := 1045
    lineEnd := 1049
    params := ["self"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_Size" [(.field (.var "pp") "mapping")]))) }

def c_Objects_descrobject_c_mappingproxy_len_L1045_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_len_L1045_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_Size" [(h.fields o_self "mapping")] h).1

theorem c_Objects_descrobject_c_mappingproxy_len_L1045_thm : c_Objects_descrobject_c_mappingproxy_len_L1045_spec := by unfold c_Objects_descrobject_c_mappingproxy_len_L1045_spec c_Objects_descrobject_c_mappingproxy_len_L1045_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1052-1056` (`mappingproxy_getitem`). -/
def c_Objects_descrobject_c_mappingproxy_getitem_L1052_fn : CFunc :=
  { name := "mappingproxy_getitem"
    pyFile := "Objects/descrobject.c"
    lineStart := 1052
    lineEnd := 1056
    params := ["self", "key"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_GetItem" [(.field (.var "pp") "mapping"), (.var "key")]))) }

def c_Objects_descrobject_c_mappingproxy_getitem_L1052_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_getitem_L1052_fn [(.ptr o_self), a_key] h = (defaultCEnv "PyObject_GetItem" [(h.fields o_self "mapping"), a_key] h).1

theorem c_Objects_descrobject_c_mappingproxy_getitem_L1052_thm : c_Objects_descrobject_c_mappingproxy_getitem_L1052_spec := by unfold c_Objects_descrobject_c_mappingproxy_getitem_L1052_spec c_Objects_descrobject_c_mappingproxy_getitem_L1052_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1077-1081` (`mappingproxy_ior`). -/
def c_Objects_descrobject_c_mappingproxy_ior_L1077_fn : CFunc :=
  { name := "mappingproxy_ior"
    pyFile := "Objects/descrobject.c"
    lineStart := 1077
    lineEnd := 1081
    params := ["self", "_unused_other"]
    body := (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'|=' is not supported by %s; use '|' instead"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) }

def c_Objects_descrobject_c_mappingproxy_ior_L1077_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_other : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_ior_L1077_fn [a_self, a__unused_other] h = (defaultCEnv "PyErr_Format" [.null, (.str "'|=' is not supported by %s; use '|' instead"), (match (defaultCEnv "_Py_TYPE_impl" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_self] h).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v])] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).1

theorem c_Objects_descrobject_c_mappingproxy_ior_L1077_thm : c_Objects_descrobject_c_mappingproxy_ior_L1077_spec := by unfold c_Objects_descrobject_c_mappingproxy_ior_L1077_spec c_Objects_descrobject_c_mappingproxy_ior_L1077_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1089-1096` (`mappingproxy_contains`). -/
def c_Objects_descrobject_c_mappingproxy_contains_L1089_fn : CFunc :=
  { name := "mappingproxy_contains"
    pyFile := "Objects/descrobject.c"
    lineStart := 1089
    lineEnd := 1096
    params := ["self", "key"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ifElse (.call "_Py_IS_TYPE_impl" [(.field (.var "pp") "mapping"), (.unop .addr (.var "PyDict_Type"))]) (.ret (.call "PyDict_Contains" [(.field (.var "pp") "mapping"), (.var "key")])) (.ret (.call "PySequence_Contains" [(.field (.var "pp") "mapping"), (.var "key")])))) }

def c_Objects_descrobject_c_mappingproxy_contains_L1089_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_contains_L1089_fn [(.ptr o_self), a_key] h = (defaultCEnv "PyDict_Contains" [((defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).2.fields o_self "mapping"), a_key] (defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_contains_L1089_fn [(.ptr o_self), a_key] h = (defaultCEnv "PySequence_Contains" [((defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).2.fields o_self "mapping"), a_key] (defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_descrobject_c_mappingproxy_contains_L1089_thm : c_Objects_descrobject_c_mappingproxy_contains_L1089_spec := by unfold c_Objects_descrobject_c_mappingproxy_contains_L1089_spec c_Objects_descrobject_c_mappingproxy_contains_L1089_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1197-1201` (`mappingproxy_getiter`). -/
def c_Objects_descrobject_c_mappingproxy_getiter_L1197_fn : CFunc :=
  { name := "mappingproxy_getiter"
    pyFile := "Objects/descrobject.c"
    lineStart := 1197
    lineEnd := 1201
    params := ["self"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_GetIter" [(.field (.var "pp") "mapping")]))) }

def c_Objects_descrobject_c_mappingproxy_getiter_L1197_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_getiter_L1197_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_GetIter" [(h.fields o_self "mapping")] h).1

theorem c_Objects_descrobject_c_mappingproxy_getiter_L1197_thm : c_Objects_descrobject_c_mappingproxy_getiter_L1197_spec := by unfold c_Objects_descrobject_c_mappingproxy_getiter_L1197_spec c_Objects_descrobject_c_mappingproxy_getiter_L1197_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1204-1208` (`mappingproxy_hash`). -/
def c_Objects_descrobject_c_mappingproxy_hash_L1204_fn : CFunc :=
  { name := "mappingproxy_hash"
    pyFile := "Objects/descrobject.c"
    lineStart := 1204
    lineEnd := 1208
    params := ["self"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_Hash" [(.field (.var "pp") "mapping")]))) }

def c_Objects_descrobject_c_mappingproxy_hash_L1204_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_hash_L1204_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_Hash" [(h.fields o_self "mapping")] h).1

theorem c_Objects_descrobject_c_mappingproxy_hash_L1204_thm : c_Objects_descrobject_c_mappingproxy_hash_L1204_spec := by unfold c_Objects_descrobject_c_mappingproxy_hash_L1204_spec c_Objects_descrobject_c_mappingproxy_hash_L1204_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1211-1215` (`mappingproxy_str`). -/
def c_Objects_descrobject_c_mappingproxy_str_L1211_fn : CFunc :=
  { name := "mappingproxy_str"
    pyFile := "Objects/descrobject.c"
    lineStart := 1211
    lineEnd := 1215
    params := ["self"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_Str" [(.field (.var "pp") "mapping")]))) }

def c_Objects_descrobject_c_mappingproxy_str_L1211_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_str_L1211_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_Str" [(h.fields o_self "mapping")] h).1

theorem c_Objects_descrobject_c_mappingproxy_str_L1211_thm : c_Objects_descrobject_c_mappingproxy_str_L1211_spec := by unfold c_Objects_descrobject_c_mappingproxy_str_L1211_spec c_Objects_descrobject_c_mappingproxy_str_L1211_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1218-1222` (`mappingproxy_repr`). -/
def c_Objects_descrobject_c_mappingproxy_repr_L1218_fn : CFunc :=
  { name := "mappingproxy_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 1218
    lineEnd := 1222
    params := ["self"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "mappingproxy(%R)"), (.field (.var "pp") "mapping")]))) }

def c_Objects_descrobject_c_mappingproxy_repr_L1218_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_repr_L1218_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "mappingproxy(%R)"), (h.fields o_self "mapping")] h).1

theorem c_Objects_descrobject_c_mappingproxy_repr_L1218_thm : c_Objects_descrobject_c_mappingproxy_repr_L1218_spec := by unfold c_Objects_descrobject_c_mappingproxy_repr_L1218_spec c_Objects_descrobject_c_mappingproxy_repr_L1218_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-get-isolation-level-L1789"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_get_isolation_level"]
    statement := "pysqlite_connection_get_isolation_level satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:1789-1799"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_get_isolation_level_L1789_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-get-total-changes-L1802"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_get_total_changes"]
    statement := "pysqlite_connection_get_total_changes satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1802-1809"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_get_total_changes_L1802_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-get-in-transaction-L1812"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_get_in_transaction"]
    statement := "pysqlite_connection_get_in_transaction satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:1812-1822"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_get_in_transaction_L1812_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-interrupt-impl-L2042"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_interrupt_impl"]
    statement := "pysqlite_connection_interrupt_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2042-2057"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_interrupt_impl_L2042_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-enter-impl-L2389"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_enter_impl"]
    statement := "pysqlite_connection_enter_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2389-2396"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_enter_impl_L2389_thm },
  { id := "c-wp-Modules-sqlite-connection-c-getlimit-impl-L2493"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["getlimit_impl"]
    statement := "getlimit_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/connection.c:2493-2497"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_getlimit_impl_L2493_spec
    thm := some ``c_Modules__sqlite_connection_c_getlimit_impl_L2493_thm },
  { id := "c-wp-Modules-sqlite-connection-c-get-sig-L2658"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["get_sig"]
    statement := "get_sig satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/connection.c:2658-2661"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_get_sig_L2658_spec
    thm := some ``c_Modules__sqlite_connection_c_get_sig_L2658_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-connection-setup-types-L2751"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_connection_setup_types"]
    statement := "pysqlite_connection_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2751-2760"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_connection_setup_types_L2751_thm },
  { id := "c-wp-Objects-descrobject-c-descr-name-L34"
    pyFile := "Objects/descrobject.c"
    pyFns := ["descr_name"]
    statement := "descr_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:34-39"
    status := .proven
    prop := ``c_Objects_descrobject_c_descr_name_L34_spec
    thm := some ``c_Objects_descrobject_c_descr_name_L34_thm },
  { id := "c-wp-Objects-descrobject-c-method-repr-L56"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_repr"]
    statement := "method_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:56-59"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_repr_L56_spec
    thm := some ``c_Objects_descrobject_c_method_repr_L56_thm },
  { id := "c-wp-Objects-descrobject-c-member-repr-L62"
    pyFile := "Objects/descrobject.c"
    pyFns := ["member_repr"]
    statement := "member_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:62-65"
    status := .proven
    prop := ``c_Objects_descrobject_c_member_repr_L62_spec
    thm := some ``c_Objects_descrobject_c_member_repr_L62_thm },
  { id := "c-wp-Objects-descrobject-c-getset-repr-L68"
    pyFile := "Objects/descrobject.c"
    pyFns := ["getset_repr"]
    statement := "getset_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:68-71"
    status := .proven
    prop := ``c_Objects_descrobject_c_getset_repr_L68_spec
    thm := some ``c_Objects_descrobject_c_getset_repr_L68_thm },
  { id := "c-wp-Modules-sqlite-connection-c-sqlite3-int64-converter-L126"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["sqlite3_int64_converter"]
    statement := "sqlite3_int64_converter satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:126-137"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_spec
    thm := some ``c_Modules__sqlite_connection_c_sqlite3_int64_converter_L126_thm },
  { id := "c-wp-Modules-sqlite-connection-c-remove-callbacks-L431"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["remove_callbacks"]
    statement := "remove_callbacks satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/connection.c:431-443"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_remove_callbacks_L431_spec
    thm := some ``c_Modules__sqlite_connection_c_remove_callbacks_L431_thm },
  { id := "c-wp-Modules-sqlite-connection-c-connection-close-L446"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_close"]
    statement := "connection_close satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:446-472"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_close_L446_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_close_L446_thm },
  { id := "c-wp-Modules-sqlite-connection-c-connection-get-row-factory-L566"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_get_row_factory"]
    statement := "connection_get_row_factory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/connection.c:566-570"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_get_row_factory_L566_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_get_row_factory_L566_thm },
  { id := "c-wp-Modules-sqlite-connection-c-connection-get-text-factory-L586"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["connection_get_text_factory"]
    statement := "connection_get_text_factory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/connection.c:586-590"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_connection_get_text_factory_L586_spec
    thm := some ``c_Modules__sqlite_connection_c_connection_get_text_factory_L586_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-check-connection-L718"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_check_connection"]
    statement := "pysqlite_check_connection satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:718-734"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_check_connection_L718_thm },
  { id := "c-wp-Modules-sqlite-connection-c-free-callback-context-L1122"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["free_callback_context"]
    statement := "free_callback_context satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/connection.c:1122-1129"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_free_callback_context_L1122_spec
    thm := some ``c_Modules__sqlite_connection_c_free_callback_context_L1122_thm },
  { id := "c-wp-Modules-sqlite-connection-c-incref-callback-context-L1132"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["incref_callback_context"]
    statement := "incref_callback_context satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/connection.c:1132-1138"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_incref_callback_context_L1132_spec
    thm := some ``c_Modules__sqlite_connection_c_incref_callback_context_L1132_thm },
  { id := "c-wp-Modules-sqlite-connection-c-check-num-params-L1176"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["check_num_params"]
    statement := "check_num_params satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1176-1187"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_check_num_params_L1176_spec
    thm := some ``c_Modules__sqlite_connection_c_check_num_params_L1176_thm },
  { id := "c-wp-Modules-sqlite-connection-c-pysqlite-check-thread-L1773"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["pysqlite_check_thread"]
    statement := "pysqlite_check_thread satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:1773-1786"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_spec
    thm := some ``c_Modules__sqlite_connection_c_pysqlite_check_thread_L1773_thm },
  { id := "c-wp-Objects-descrobject-c-PyDescr-NewClassMethod-L973"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDescr_NewClassMethod"]
    statement := "PyDescr_NewClassMethod satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:973-982"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_spec
    thm := some ``c_Objects_descrobject_c_PyDescr_NewClassMethod_L973_thm },
  { id := "c-wp-Objects-descrobject-c-PyDescr-NewMember-L985"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDescr_NewMember"]
    statement := "PyDescr_NewMember satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:985-1000"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDescr_NewMember_L985_spec
    thm := some ``c_Objects_descrobject_c_PyDescr_NewMember_L985_thm },
  { id := "c-wp-Objects-descrobject-c-PyDescr-NewGetSet-L1003"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDescr_NewGetSet"]
    statement := "PyDescr_NewGetSet satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1003-1012"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_spec
    thm := some ``c_Objects_descrobject_c_PyDescr_NewGetSet_L1003_thm },
  { id := "c-wp-Objects-descrobject-c-PyDescr-NewWrapper-L1015"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDescr_NewWrapper"]
    statement := "PyDescr_NewWrapper satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1015-1026"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_spec
    thm := some ``c_Objects_descrobject_c_PyDescr_NewWrapper_L1015_thm },
  { id := "c-wp-Objects-descrobject-c-PyDescr-IsData-L1029"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDescr_IsData"]
    statement := "PyDescr_IsData satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1029-1032"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDescr_IsData_L1029_spec
    thm := some ``c_Objects_descrobject_c_PyDescr_IsData_L1029_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-len-L1045"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_len"]
    statement := "mappingproxy_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1045-1049"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_len_L1045_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_len_L1045_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-getitem-L1052"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_getitem"]
    statement := "mappingproxy_getitem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1052-1056"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_getitem_L1052_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_getitem_L1052_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-ior-L1077"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_ior"]
    statement := "mappingproxy_ior satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1077-1081"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_ior_L1077_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_ior_L1077_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-contains-L1089"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_contains"]
    statement := "mappingproxy_contains satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1089-1096"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_contains_L1089_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_contains_L1089_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-getiter-L1197"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_getiter"]
    statement := "mappingproxy_getiter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1197-1201"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_getiter_L1197_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_getiter_L1197_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-hash-L1204"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_hash"]
    statement := "mappingproxy_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1204-1208"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_hash_L1204_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_hash_L1204_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-str-L1211"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_str"]
    statement := "mappingproxy_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1211-1215"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_str_L1211_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_str_L1211_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-repr-L1218"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_repr"]
    statement := "mappingproxy_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1218-1222"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_repr_L1218_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_repr_L1218_thm }
]

end PyLean.CWP.CWave11a
