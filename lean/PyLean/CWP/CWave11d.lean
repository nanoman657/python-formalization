import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpqueuesmodule.c:1247-1257` (`queue_is_full`). -/
def c_Modules__interpqueuesmodule_c_queue_is_full_L1247_fn : CFunc :=
  { name := "queue_is_full"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1247
    lineEnd := 1257
    params := ["queues", "qid", "p_is_full"]
    body := (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.callAssign "err" "_queue_is_full" [(.var "queue"), (.var "p_is_full")]) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.ret (.var "err"))))))) }

def c_Modules__interpqueuesmodule_c_queue_is_full_L1247_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_p_is_full : CVal),
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_is_full_L1247_fn [(.ptr o_queues), a_qid, a_p_is_full] h = (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_is_full_L1247_fn [(.ptr o_queues), a_qid, a_p_is_full] h = (defaultCEnv "_queue_is_full" [(.int 0), a_p_is_full] (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Modules__interpqueuesmodule_c_queue_is_full_L1247_thm : c_Modules__interpqueuesmodule_c_queue_is_full_L1247_spec := by unfold c_Modules__interpqueuesmodule_c_queue_is_full_L1247_spec c_Modules__interpqueuesmodule_c_queue_is_full_L1247_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1260-1270` (`queue_get_count`). -/
def c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn : CFunc :=
  { name := "queue_get_count"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1260
    lineEnd := 1270
    params := ["queues", "qid", "p_count"]
    body := (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.callAssign "err" "_queue_get_count" [(.var "queue"), (.var "p_count")]) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.ret (.var "err"))))))) }

def c_Modules__interpqueuesmodule_c_queue_get_count_L1260_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_p_count : CVal),
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn [(.ptr o_queues), a_qid, a_p_count] h = (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn [(.ptr o_queues), a_qid, a_p_count] h = (defaultCEnv "_queue_get_count" [(.int 0), a_p_count] (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Modules__interpqueuesmodule_c_queue_get_count_L1260_thm : c_Modules__interpqueuesmodule_c_queue_get_count_L1260_spec := by unfold c_Modules__interpqueuesmodule_c_queue_get_count_L1260_spec c_Modules__interpqueuesmodule_c_queue_get_count_L1260_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1322-1336` (`_queueid_xid_new`). -/
def c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn : CFunc :=
  { name := "_queueid_xid_new"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1322
    lineEnd := 1336
    params := ["qid"]
    body := (.seq (.callAssign "queues" "_get_global_queues" []) (.seq (.ifElse (.binop .lt (.call "_queues_incref" [(.var "queues"), (.var "qid")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "data" "PyMem_RawMalloc" [(.opaque "sizeof_struct__queueid_xid" [])]) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.exprStmt (.call "_queues_decref" [(.var "queues"), (.var "qid")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "data") "qid" (.var "qid")) (.ret (.var "data"))))))) }

def c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_spec : Prop :=
  ∀ (h : CHeap) (a_qid : CVal),
    (((evalBinOp .lt (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn [a_qid] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct__queueid_xid" [])] (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn [a_qid] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct__queueid_xid" [])] (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn [a_qid] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct__queueid_xid" [])] (defaultCEnv "_queues_incref" [(defaultCEnv "_get_global_queues" [] h).1, a_qid] (defaultCEnv "_get_global_queues" [] h).2).2).1))

theorem c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_thm : c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_spec := by unfold c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_spec c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1339-1352` (`_queueid_xid_free`). -/
def c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn : CFunc :=
  { name := "_queueid_xid_free"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1339
    lineEnd := 1352
    params := ["data"]
    body := (.seq (.assignLocal "qid" (.field (.var "data") "qid")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "data")])) (.seq (.callAssign "queues" "_get_global_queues" []) (.seq (.callAssign "res" "_queues_decref" [(.var "queues"), (.var "qid")]) (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 14))) .nop (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "res") (.int 0))]))))))) }

def c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_spec : Prop :=
  ∀ (h : CHeap) (o_data : Nat),
    (((evalBinOp .eq (defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).1 (evalUnOp .neg (.int 14)))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn [(.ptr o_data)] h).fields = ((defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn [(.ptr o_data)] h).exc = ((defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).1 (evalUnOp .neg (.int 14)))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn [(.ptr o_data)] h).fields = ((defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn [(.ptr o_data)] h).exc = ((defaultCEnv "_queues_decref" [(defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).1, (h.fields o_data "qid")] (defaultCEnv "_get_global_queues" [] (defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).2).2).exc))

theorem c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_thm : c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_spec := by unfold c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_spec c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1457-1460` (`_get_global_queues`). -/
def c_Modules__interpqueuesmodule_c__get_global_queues_L1457_fn : CFunc :=
  { name := "_get_global_queues"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1457
    lineEnd := 1460
    params := []
    body := (.ret (.unop .addr (.field (.var "_globals") "queues"))) }

def c_Modules__interpqueuesmodule_c__get_global_queues_L1457_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__interpqueuesmodule_c__get_global_queues_L1457_fn [] h = (evalUnOp .addr (match .null with | CVal.ptr o => h.fields o "queues" | v => CVal.opaque "field:queues" [v]))

theorem c_Modules__interpqueuesmodule_c__get_global_queues_L1457_thm : c_Modules__interpqueuesmodule_c__get_global_queues_L1457_spec := by unfold c_Modules__interpqueuesmodule_c__get_global_queues_L1457_spec c_Modules__interpqueuesmodule_c__get_global_queues_L1457_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1486-1495` (`qidarg_converter`). -/
def c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_fn : CFunc :=
  { name := "qidarg_converter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1486
    lineEnd := 1495
    params := ["arg", "ptr"]
    body := (.seq (.assignLocal "qid_ptr" (.var "ptr")) (.seq (.assignLocal "data" (.opaque "init_list" [(.str "queue ID"), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "res" "idarg_int64_converter" [(.var "arg"), (.unop .addr (.var "data"))]) (.seq (.exprStmt (.field (.var "data") "id")) (.ret (.var "res")))))) }

def c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_ptr : CVal),
    callCFuncRet c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_fn [a_arg, a_ptr] h = (defaultCEnv "idarg_int64_converter" [a_arg, (evalUnOp .addr (.opaque "init_list" [(.str "queue ID"), (.opaque "ImplicitValueInitExpr" [])]))] h).1

theorem c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_thm : c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_spec := by unfold c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_spec c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1912-1916` (`module_traverse`). -/
def c_Modules__interpqueuesmodule_c_module_traverse_L1912_fn : CFunc :=
  { name := "module_traverse"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1912
    lineEnd := 1916
    params := ["mod", "visit", "arg"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.ret (.call "traverse_module_state" [(.var "state"), (.var "visit"), (.var "arg")]))) }

def c_Modules__interpqueuesmodule_c_module_traverse_L1912_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_visit : CVal) (a_arg : CVal),
    callCFuncRet c_Modules__interpqueuesmodule_c_module_traverse_L1912_fn [a_mod, a_visit, a_arg] h = (defaultCEnv "traverse_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1, a_visit, a_arg] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpqueuesmodule_c_module_traverse_L1912_thm : c_Modules__interpqueuesmodule_c_module_traverse_L1912_spec := by unfold c_Modules__interpqueuesmodule_c_module_traverse_L1912_spec c_Modules__interpqueuesmodule_c_module_traverse_L1912_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1919-1925` (`module_clear`). -/
def c_Modules__interpqueuesmodule_c_module_clear_L1919_fn : CFunc :=
  { name := "module_clear"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1919
    lineEnd := 1925
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.ret (.call "clear_module_state" [(.var "state")]))) }

def c_Modules__interpqueuesmodule_c_module_clear_L1919_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpqueuesmodule_c_module_clear_L1919_fn [a_mod] h = (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpqueuesmodule_c_module_clear_L1919_thm : c_Modules__interpqueuesmodule_c_module_clear_L1919_spec := by unfold c_Modules__interpqueuesmodule_c_module_clear_L1919_spec c_Modules__interpqueuesmodule_c_module_clear_L1919_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1928-1936` (`module_free`). -/
def c_Modules__interpqueuesmodule_c_module_free_L1928_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1928
    lineEnd := 1936
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "clear_module_state" [(.var "state")])) (.exprStmt (.call "_globals_fini" [])))) }

def c_Modules__interpqueuesmodule_c_module_free_L1928_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__interpqueuesmodule_c_module_free_L1928_fn [a_mod] h).fields = ((defaultCEnv "_globals_fini" [] (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c_module_free_L1928_fn [a_mod] h).exc = ((defaultCEnv "_globals_fini" [] (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).2).exc

theorem c_Modules__interpqueuesmodule_c_module_free_L1928_thm : c_Modules__interpqueuesmodule_c_module_free_L1928_spec := by unfold c_Modules__interpqueuesmodule_c_module_free_L1928_spec c_Modules__interpqueuesmodule_c_module_free_L1928_fn; c_wp

/-- Mirror of `Objects/funcobject.c:376-379` (`PyFunction_New`). -/
def c_Objects_funcobject_c_PyFunction_New_L376_fn : CFunc :=
  { name := "PyFunction_New"
    pyFile := "Objects/funcobject.c"
    lineStart := 376
    lineEnd := 379
    params := ["code", "globals"]
    body := (.ret (.call "PyFunction_NewWithQualName" [(.var "code"), (.var "globals"), (.int 0)])) }

def c_Objects_funcobject_c_PyFunction_New_L376_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_globals : CVal),
    callCFuncRet c_Objects_funcobject_c_PyFunction_New_L376_fn [a_code, a_globals] h = (defaultCEnv "PyFunction_NewWithQualName" [a_code, a_globals, (.int 0)] h).1

theorem c_Objects_funcobject_c_PyFunction_New_L376_thm : c_Objects_funcobject_c_PyFunction_New_L376_spec := by unfold c_Objects_funcobject_c_PyFunction_New_L376_spec c_Objects_funcobject_c_PyFunction_New_L376_fn; c_wp

/-- Mirror of `Objects/funcobject.c:382-389` (`PyFunction_GetCode`). -/
def c_Objects_funcobject_c_PyFunction_GetCode_L382_fn : CFunc :=
  { name := "PyFunction_GetCode"
    pyFile := "Objects/funcobject.c"
    lineStart := 382
    lineEnd := 389
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 385)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_code"))) }

def c_Objects_funcobject_c_PyFunction_GetCode_L382_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetCode_L382_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetCode_L382_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_code")))

theorem c_Objects_funcobject_c_PyFunction_GetCode_L382_thm : c_Objects_funcobject_c_PyFunction_GetCode_L382_spec := by unfold c_Objects_funcobject_c_PyFunction_GetCode_L382_spec c_Objects_funcobject_c_PyFunction_GetCode_L382_fn; c_wp

/-- Mirror of `Objects/funcobject.c:392-399` (`PyFunction_GetGlobals`). -/
def c_Objects_funcobject_c_PyFunction_GetGlobals_L392_fn : CFunc :=
  { name := "PyFunction_GetGlobals"
    pyFile := "Objects/funcobject.c"
    lineStart := 392
    lineEnd := 399
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 395)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_globals"))) }

def c_Objects_funcobject_c_PyFunction_GetGlobals_L392_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetGlobals_L392_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetGlobals_L392_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_globals")))

theorem c_Objects_funcobject_c_PyFunction_GetGlobals_L392_thm : c_Objects_funcobject_c_PyFunction_GetGlobals_L392_spec := by unfold c_Objects_funcobject_c_PyFunction_GetGlobals_L392_spec c_Objects_funcobject_c_PyFunction_GetGlobals_L392_fn; c_wp

/-- Mirror of `Objects/funcobject.c:402-409` (`PyFunction_GetModule`). -/
def c_Objects_funcobject_c_PyFunction_GetModule_L402_fn : CFunc :=
  { name := "PyFunction_GetModule"
    pyFile := "Objects/funcobject.c"
    lineStart := 402
    lineEnd := 409
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 405)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_module"))) }

def c_Objects_funcobject_c_PyFunction_GetModule_L402_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetModule_L402_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetModule_L402_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_module")))

theorem c_Objects_funcobject_c_PyFunction_GetModule_L402_thm : c_Objects_funcobject_c_PyFunction_GetModule_L402_spec := by unfold c_Objects_funcobject_c_PyFunction_GetModule_L402_spec c_Objects_funcobject_c_PyFunction_GetModule_L402_fn; c_wp

/-- Mirror of `Objects/funcobject.c:412-419` (`PyFunction_GetDefaults`). -/
def c_Objects_funcobject_c_PyFunction_GetDefaults_L412_fn : CFunc :=
  { name := "PyFunction_GetDefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 412
    lineEnd := 419
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 415)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_defaults"))) }

def c_Objects_funcobject_c_PyFunction_GetDefaults_L412_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetDefaults_L412_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetDefaults_L412_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_defaults")))

theorem c_Objects_funcobject_c_PyFunction_GetDefaults_L412_thm : c_Objects_funcobject_c_PyFunction_GetDefaults_L412_spec := by unfold c_Objects_funcobject_c_PyFunction_GetDefaults_L412_spec c_Objects_funcobject_c_PyFunction_GetDefaults_L412_fn; c_wp

/-- Mirror of `Objects/funcobject.c:450-458` (`PyFunction_SetVectorcall`). -/
def c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_fn : CFunc :=
  { name := "PyFunction_SetVectorcall"
    pyFile := "Objects/funcobject.c"
    lineStart := 450
    lineEnd := 458
    params := ["func", "vectorcall"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "func")])) (.seq (.assignField (.var "func") "vectorcall" (.var "vectorcall")) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")]))))))) }

def c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (a_vectorcall : CVal),
    (callCFuncHeap c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_fn [(.ptr o_func), a_vectorcall] h).fields = ((defaultCEnv "_PyEval_StartTheWorld" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] ((defaultCEnv "func_clear_version" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (.ptr o_func)] (defaultCEnv "_PyEval_StopTheWorld" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2.setField o_func "vectorcall" a_vectorcall)).2).fields ∧
    (callCFuncHeap c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_fn [(.ptr o_func), a_vectorcall] h).exc = ((defaultCEnv "_PyEval_StartTheWorld" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] ((defaultCEnv "func_clear_version" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (.ptr o_func)] (defaultCEnv "_PyEval_StopTheWorld" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2.setField o_func "vectorcall" a_vectorcall)).2).exc

theorem c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_thm : c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_spec := by unfold c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_spec c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_fn; c_wp

/-- Mirror of `Objects/funcobject.c:461-468` (`PyFunction_GetKwDefaults`). -/
def c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_fn : CFunc :=
  { name := "PyFunction_GetKwDefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 461
    lineEnd := 468
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 464)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_kwdefaults"))) }

def c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_kwdefaults")))

theorem c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_thm : c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_spec := by unfold c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_spec c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_fn; c_wp

/-- Mirror of `Objects/funcobject.c:500-507` (`PyFunction_GetClosure`). -/
def c_Objects_funcobject_c_PyFunction_GetClosure_L500_fn : CFunc :=
  { name := "PyFunction_GetClosure"
    pyFile := "Objects/funcobject.c"
    lineStart := 500
    lineEnd := 507
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 503)])) (.ret (.int 0))) .nop) (.ret (.field (.var "op") "func_closure"))) }

def c_Objects_funcobject_c_PyFunction_GetClosure_L500_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetClosure_L500_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetClosure_L500_fn [(.ptr o_op)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "func_closure")))

theorem c_Objects_funcobject_c_PyFunction_GetClosure_L500_thm : c_Objects_funcobject_c_PyFunction_GetClosure_L500_spec := by unfold c_Objects_funcobject_c_PyFunction_GetClosure_L500_spec c_Objects_funcobject_c_PyFunction_GetClosure_L500_fn; c_wp

/-- Mirror of `Objects/funcobject.c:586-593` (`PyFunction_GetAnnotations`). -/
def c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_fn : CFunc :=
  { name := "PyFunction_GetAnnotations"
    pyFile := "Objects/funcobject.c"
    lineStart := 586
    lineEnd := 593
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 589)])) (.ret (.int 0))) .nop) (.ret (.call "func_get_annotation_dict" [(.var "op")]))) }

def c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_fn [a_op] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_fn [a_op] h = (defaultCEnv "func_get_annotation_dict" [a_op] (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_thm : c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_spec := by unfold c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_spec c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_fn; c_wp

/-- Mirror of `Objects/funcobject.c:644-652` (`func_get_code`). -/
def c_Objects_funcobject_c_func_get_code_L644_fn : CFunc :=
  { name := "func_get_code"
    pyFile := "Objects/funcobject.c"
    lineStart := 644
    lineEnd := 652
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "op"), (.str "__code__")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "op") "func_code")])))) }

def c_Objects_funcobject_c_func_get_code_L644_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__code__")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_code_L644_fn [(.ptr o_self), a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__code__")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_get_code_L644_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__code__")] h).2.fields o_self "func_code")] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__code__")] h).2).1))

theorem c_Objects_funcobject_c_func_get_code_L644_thm : c_Objects_funcobject_c_func_get_code_L644_spec := by unfold c_Objects_funcobject_c_func_get_code_L644_spec c_Objects_funcobject_c_func_get_code_L644_fn; c_wp

/-- Mirror of `Objects/funcobject.c:709-713` (`func_get_name`). -/
def c_Objects_funcobject_c_func_get_name_L709_fn : CFunc :=
  { name := "func_get_name"
    pyFile := "Objects/funcobject.c"
    lineStart := 709
    lineEnd := 713
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.ret (.call "_Py_NewRef" [(.field (.var "op") "func_name")]))) }

def c_Objects_funcobject_c_func_get_name_L709_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_funcobject_c_func_get_name_L709_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_name")] h).1

theorem c_Objects_funcobject_c_func_get_name_L709_thm : c_Objects_funcobject_c_func_get_name_L709_spec := by unfold c_Objects_funcobject_c_func_get_name_L709_spec c_Objects_funcobject_c_func_get_name_L709_fn; c_wp

/-- Mirror of `Objects/funcobject.c:736-740` (`func_get_qualname`). -/
def c_Objects_funcobject_c_func_get_qualname_L736_fn : CFunc :=
  { name := "func_get_qualname"
    pyFile := "Objects/funcobject.c"
    lineStart := 736
    lineEnd := 740
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.ret (.call "_Py_NewRef" [(.field (.var "op") "func_qualname")]))) }

def c_Objects_funcobject_c_func_get_qualname_L736_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_funcobject_c_func_get_qualname_L736_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_qualname")] h).1

theorem c_Objects_funcobject_c_func_get_qualname_L736_thm : c_Objects_funcobject_c_func_get_qualname_L736_spec := by unfold c_Objects_funcobject_c_func_get_qualname_L736_spec c_Objects_funcobject_c_func_get_qualname_L736_fn; c_wp

/-- Mirror of `Objects/funcobject.c:764-772` (`func_get_doc`). -/
def c_Objects_funcobject_c_func_get_doc_L764_fn : CFunc :=
  { name := "func_get_doc"
    pyFile := "Objects/funcobject.c"
    lineStart := 764
    lineEnd := 772
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.assignLocal "doc" (.field (.var "op") "func_doc")) (.seq (.ifElse (.binop .eq (.var "doc") (.int 0)) (.assignLocal "doc" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "doc")]))))) }

def c_Objects_funcobject_c_func_get_doc_L764_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_self "func_doc") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_doc_L764_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "func_doc") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_get_doc_L764_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_doc")] h).1))

theorem c_Objects_funcobject_c_func_get_doc_L764_thm : c_Objects_funcobject_c_func_get_doc_L764_spec := by unfold c_Objects_funcobject_c_func_get_doc_L764_spec c_Objects_funcobject_c_func_get_doc_L764_fn; c_wp

/-- Mirror of `Objects/funcobject.c:775-786` (`func_set_doc`). -/
def c_Objects_funcobject_c_func_set_doc_L775_fn : CFunc :=
  { name := "func_set_doc"
    pyFile := "Objects/funcobject.c"
    lineStart := 775
    lineEnd := 786
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_doc" (.field (.var "op") "func_doc")) (.seq (.assignField (.var "op") "func_doc" (.call "_Py_XNewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_doc")])) (.ret (.int 0))))))))) }

def c_Objects_funcobject_c_func_set_doc_L775_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_funcobject_c_func_set_doc_L775_fn [(.ptr o_self), a_value, a__unused_ignored] h = (.int 0)

theorem c_Objects_funcobject_c_func_set_doc_L775_thm : c_Objects_funcobject_c_func_set_doc_L775_spec := by unfold c_Objects_funcobject_c_func_set_doc_L775_spec c_Objects_funcobject_c_func_set_doc_L775_fn; c_wp

/-- Mirror of `Objects/funcobject.c:789-797` (`func_get_module`). -/
def c_Objects_funcobject_c_func_get_module_L789_fn : CFunc :=
  { name := "func_get_module"
    pyFile := "Objects/funcobject.c"
    lineStart := 789
    lineEnd := 797
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.assignLocal "module" (.field (.var "op") "func_module")) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.assignLocal "module" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "module")]))))) }

def c_Objects_funcobject_c_func_get_module_L789_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_self "func_module") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_module_L789_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "func_module") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_get_module_L789_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_module")] h).1))

theorem c_Objects_funcobject_c_func_get_module_L789_thm : c_Objects_funcobject_c_func_get_module_L789_spec := by unfold c_Objects_funcobject_c_func_get_module_L789_spec c_Objects_funcobject_c_func_get_module_L789_fn; c_wp

/-- Mirror of `Objects/funcobject.c:800-811` (`func_set_module`). -/
def c_Objects_funcobject_c_func_set_module_L800_fn : CFunc :=
  { name := "func_set_module"
    pyFile := "Objects/funcobject.c"
    lineStart := 800
    lineEnd := 811
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_module" (.field (.var "op") "func_module")) (.seq (.assignField (.var "op") "func_module" (.call "_Py_XNewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_module")])) (.ret (.int 0))))))))) }

def c_Objects_funcobject_c_func_set_module_L800_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_funcobject_c_func_set_module_L800_fn [(.ptr o_self), a_value, a__unused_ignored] h = (.int 0)

theorem c_Objects_funcobject_c_func_set_module_L800_thm : c_Objects_funcobject_c_func_set_module_L800_spec := by unfold c_Objects_funcobject_c_func_set_module_L800_spec c_Objects_funcobject_c_func_set_module_L800_fn; c_wp

/-- Mirror of `Objects/funcobject.c:814-824` (`func_get_defaults`). -/
def c_Objects_funcobject_c_func_get_defaults_L814_fn : CFunc :=
  { name := "func_get_defaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 814
    lineEnd := 824
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "op"), (.str "__defaults__")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "op") "func_defaults") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "op") "func_defaults")]))))) }

def c_Objects_funcobject_c_func_get_defaults_L814_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_defaults_L814_fn [(.ptr o_self), a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).2.fields o_self "func_defaults") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_defaults_L814_fn [(.ptr o_self), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).2.fields o_self "func_defaults") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_get_defaults_L814_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).2.fields o_self "func_defaults")] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__defaults__")] h).2).1))

theorem c_Objects_funcobject_c_func_get_defaults_L814_thm : c_Objects_funcobject_c_func_get_defaults_L814_spec := by unfold c_Objects_funcobject_c_func_get_defaults_L814_spec c_Objects_funcobject_c_func_get_defaults_L814_fn; c_wp

/-- Mirror of `Objects/funcobject.c:861-872` (`func_get_kwdefaults`). -/
def c_Objects_funcobject_c_func_get_kwdefaults_L861_fn : CFunc :=
  { name := "func_get_kwdefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 861
    lineEnd := 872
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.var "op"), (.str "__kwdefaults__")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "op") "func_kwdefaults") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "op") "func_kwdefaults")]))))) }

def c_Objects_funcobject_c_func_get_kwdefaults_L861_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_kwdefaults_L861_fn [(.ptr o_self), a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).2.fields o_self "func_kwdefaults") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_func_get_kwdefaults_L861_fn [(.ptr o_self), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).2.fields o_self "func_kwdefaults") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_get_kwdefaults_L861_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).2.fields o_self "func_kwdefaults")] (defaultCEnv "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ptr o_self), (.str "__kwdefaults__")] h).2).1))

theorem c_Objects_funcobject_c_func_get_kwdefaults_L861_thm : c_Objects_funcobject_c_func_get_kwdefaults_L861_spec := by unfold c_Objects_funcobject_c_func_get_kwdefaults_L861_spec c_Objects_funcobject_c_func_get_kwdefaults_L861_fn; c_wp

/-- Mirror of `Objects/funcobject.c:917-924` (`function___annotate___get_impl`). -/
def c_Objects_funcobject_c_function___annotate___get_impl_L917_fn : CFunc :=
  { name := "function___annotate___get_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 917
    lineEnd := 924
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "func_annotate") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "self") "func_annotate")]))) }

def c_Objects_funcobject_c_function___annotate___get_impl_L917_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "func_annotate") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___annotate___get_impl_L917_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_self "func_annotate") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotate___get_impl_L917_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_annotate")] h).1))

theorem c_Objects_funcobject_c_function___annotate___get_impl_L917_thm : c_Objects_funcobject_c_function___annotate___get_impl_L917_spec := by unfold c_Objects_funcobject_c_function___annotate___get_impl_L917_spec c_Objects_funcobject_c_function___annotate___get_impl_L917_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1016-1025` (`function___type_params___get_impl`). -/
def c_Objects_funcobject_c_function___type_params___get_impl_L1016_fn : CFunc :=
  { name := "function___type_params___get_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 1016
    lineEnd := 1025
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "func_typeparams") (.int 0)) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_Py_NewRef" [(.field (.var "self") "func_typeparams")])))) }

def c_Objects_funcobject_c_function___type_params___get_impl_L1016_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "func_typeparams") (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___type_params___get_impl_L1016_fn [(.ptr o_self)] h = (defaultCEnv "PyTuple_New" [(.int 0)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "func_typeparams") (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___type_params___get_impl_L1016_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "func_typeparams")] h).1))

theorem c_Objects_funcobject_c_function___type_params___get_impl_L1016_thm : c_Objects_funcobject_c_function___type_params___get_impl_L1016_spec := by unfold c_Objects_funcobject_c_function___type_params___get_impl_L1016_spec c_Objects_funcobject_c_function___type_params___get_impl_L1016_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1237-1242` (`func_repr`). -/
def c_Objects_funcobject_c_func_repr_L1237_fn : CFunc :=
  { name := "func_repr"
    pyFile := "Objects/funcobject.c"
    lineStart := 1237
    lineEnd := 1242
    params := ["self"]
    body := (.seq (.assignLocal "op" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<function %U at %p>"), (.field (.var "op") "func_qualname"), (.var "op")]))) }

def c_Objects_funcobject_c_func_repr_L1237_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_funcobject_c_func_repr_L1237_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<function %U at %p>"), (h.fields o_self "func_qualname"), (.ptr o_self)] h).1

theorem c_Objects_funcobject_c_func_repr_L1237_thm : c_Objects_funcobject_c_func_repr_L1237_spec := by unfold c_Objects_funcobject_c_func_repr_L1237_spec c_Objects_funcobject_c_func_repr_L1237_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1378-1387` (`functools_copy_attr`). -/
def c_Objects_funcobject_c_functools_copy_attr_L1378_fn : CFunc :=
  { name := "functools_copy_attr"
    pyFile := "Objects/funcobject.c"
    lineStart := 1378
    lineEnd := 1387
    params := ["wrapper", "wrapped", "name"]
    body := (.seq (.callAssign "res" "PyObject_GetOptionalAttr" [(.var "wrapped"), (.var "name"), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.callAssign "res" "PyObject_SetAttr" [(.var "wrapper"), (.var "name"), (.var "value")]) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop) (.ret (.var "res")))) }

def c_Objects_funcobject_c_functools_copy_attr_L1378_spec : Prop :=
  ∀ (h : CHeap) (a_wrapper : CVal) (a_wrapped : CVal) (a_name : CVal),
    (((evalBinOp .ne .null (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_functools_copy_attr_L1378_fn [a_wrapper, a_wrapped, a_name] h = (defaultCEnv "PyObject_SetAttr" [a_wrapper, a_name, .null] (defaultCEnv "PyObject_GetOptionalAttr" [a_wrapped, a_name, (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .ne .null (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_functools_copy_attr_L1378_fn [a_wrapper, a_wrapped, a_name] h = (defaultCEnv "PyObject_GetOptionalAttr" [a_wrapped, a_name, (evalUnOp .addr .null)] h).1))

theorem c_Objects_funcobject_c_functools_copy_attr_L1378_thm : c_Objects_funcobject_c_functools_copy_attr_L1378_spec := by unfold c_Objects_funcobject_c_functools_copy_attr_L1378_spec c_Objects_funcobject_c_functools_copy_attr_L1378_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1580-1592` (`cm_init`). -/
def c_Objects_funcobject_c_cm_init_L1580_fn : CFunc :=
  { name := "cm_init"
    pyFile := "Objects/funcobject.c"
    lineStart := 1580
    lineEnd := 1592
    params := ["self", "args", "kwds"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "classmethod"), (.var "kwds")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "classmethod"), (.int 1), (.int 1), (.unop .addr (.var "callable"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "cm" (.var "self")) (.ret (.call "cm_set_callable" [(.var "cm"), (.var "callable")]))))) }

def c_Objects_funcobject_c_cm_init_L1580_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).1))).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_init_L1580_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "classmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).2).1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_init_L1580_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "classmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).2).1)).truthy = false → (callCFuncRet c_Objects_funcobject_c_cm_init_L1580_fn [a_self, a_args, a_kwds] h = (defaultCEnv "cm_set_callable" [a_self, .null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "classmethod"), (.int 1), (.int 1), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "classmethod"), a_kwds] h).2).2).1))

theorem c_Objects_funcobject_c_cm_init_L1580_thm : c_Objects_funcobject_c_cm_init_L1580_spec := by unfold c_Objects_funcobject_c_cm_init_L1580_spec c_Objects_funcobject_c_cm_init_L1580_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1601-1612` (`cm_get___isabstractmethod__`). -/
def c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_fn : CFunc :=
  { name := "cm_get___isabstractmethod__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1601
    lineEnd := 1612
    params := ["self", "closure"]
    body := (.seq (.assignLocal "cm" (.var "self")) (.seq (.callAssign "res" "_PyObject_IsAbstract" [(.field (.var "cm") "cm_callable")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.int 0)) (.ifElse (.var "res") (.ret (.unop .addr (.bool true))) .nop)) (.ret (.unop .addr (.bool false)))))) }

def c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "cm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_fn [(.ptr o_self), a_closure] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "cm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "cm_callable")] h).1).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_fn [(.ptr o_self), a_closure] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "cm_callable")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "_PyObject_IsAbstract" [(h.fields o_self "cm_callable")] h).1).truthy = false → (callCFuncRet c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_fn [(.ptr o_self), a_closure] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_thm : c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_spec := by unfold c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_spec c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1655-1659` (`cm_repr`). -/
def c_Objects_funcobject_c_cm_repr_L1655_fn : CFunc :=
  { name := "cm_repr"
    pyFile := "Objects/funcobject.c"
    lineStart := 1655
    lineEnd := 1659
    params := ["self"]
    body := (.seq (.assignLocal "cm" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<classmethod(%R)>"), (.field (.var "cm") "cm_callable")]))) }

def c_Objects_funcobject_c_cm_repr_L1655_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_funcobject_c_cm_repr_L1655_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<classmethod(%R)>"), (h.fields o_self "cm_callable")] h).1

theorem c_Objects_funcobject_c_cm_repr_L1655_thm : c_Objects_funcobject_c_cm_repr_L1655_spec := by unfold c_Objects_funcobject_c_cm_repr_L1655_spec c_Objects_funcobject_c_cm_repr_L1655_fn; c_wp

/-- Mirror of `Objects/funcobject.c:1727-1739` (`PyClassMethod_New`). -/
def c_Objects_funcobject_c_PyClassMethod_New_L1727_fn : CFunc :=
  { name := "PyClassMethod_New"
    pyFile := "Objects/funcobject.c"
    lineStart := 1727
    lineEnd := 1739
    params := ["callable"]
    body := (.seq (.callAssign "cm" "PyType_GenericAlloc" [(.unop .addr (.var "PyClassMethod_Type")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cm") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "cm_set_callable" [(.var "cm"), (.var "callable")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cm")])) (.ret (.int 0))) .nop) (.ret (.var "cm"))))) }

def c_Objects_funcobject_c_PyClassMethod_New_L1727_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyClassMethod_New_L1727_fn [a_callable] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "cm_set_callable" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_callable] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyClassMethod_New_L1727_fn [a_callable] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "cm_set_callable" [(defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1, a_callable] (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyClassMethod_New_L1727_fn [a_callable] h = (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1))

theorem c_Objects_funcobject_c_PyClassMethod_New_L1727_thm : c_Objects_funcobject_c_PyClassMethod_New_L1727_spec := by unfold c_Objects_funcobject_c_PyClassMethod_New_L1727_spec c_Objects_funcobject_c_PyClassMethod_New_L1727_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-is-full-L1247"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_is_full"]
    statement := "queue_is_full satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1247-1257"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_is_full_L1247_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_is_full_L1247_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-count-L1260"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_get_count"]
    statement := "queue_get_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1260-1270"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_get_count_L1260_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_get_count_L1260_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueid-xid-new-L1322"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueid_xid_new"]
    statement := "_queueid_xid_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1322-1336"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueid_xid_new_L1322_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueid-xid-free-L1339"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueid_xid_free"]
    statement := "_queueid_xid_free satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1339-1352"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueid_xid_free_L1339_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-get-global-queues-L1457"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_get_global_queues"]
    statement := "_get_global_queues satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1457-1460"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__get_global_queues_L1457_spec
    thm := some ``c_Modules__interpqueuesmodule_c__get_global_queues_L1457_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-qidarg-converter-L1486"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["qidarg_converter"]
    statement := "qidarg_converter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1486-1495"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_spec
    thm := some ``c_Modules__interpqueuesmodule_c_qidarg_converter_L1486_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-module-traverse-L1912"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["module_traverse"]
    statement := "module_traverse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1912-1916"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_module_traverse_L1912_spec
    thm := some ``c_Modules__interpqueuesmodule_c_module_traverse_L1912_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-module-clear-L1919"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["module_clear"]
    statement := "module_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1919-1925"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_module_clear_L1919_spec
    thm := some ``c_Modules__interpqueuesmodule_c_module_clear_L1919_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-module-free-L1928"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1928-1936"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_module_free_L1928_spec
    thm := some ``c_Modules__interpqueuesmodule_c_module_free_L1928_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-New-L376"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_New"]
    statement := "PyFunction_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:376-379"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_New_L376_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_New_L376_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetCode-L382"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetCode"]
    statement := "PyFunction_GetCode satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:382-389"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetCode_L382_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetCode_L382_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetGlobals-L392"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetGlobals"]
    statement := "PyFunction_GetGlobals satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:392-399"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetGlobals_L392_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetGlobals_L392_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetModule-L402"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetModule"]
    statement := "PyFunction_GetModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:402-409"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetModule_L402_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetModule_L402_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetDefaults-L412"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetDefaults"]
    statement := "PyFunction_GetDefaults satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:412-419"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetDefaults_L412_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetDefaults_L412_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-SetVectorcall-L450"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_SetVectorcall"]
    statement := "PyFunction_SetVectorcall satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/funcobject.c:450-458"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_SetVectorcall_L450_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetKwDefaults-L461"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetKwDefaults"]
    statement := "PyFunction_GetKwDefaults satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:461-468"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetKwDefaults_L461_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetClosure-L500"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetClosure"]
    statement := "PyFunction_GetClosure satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:500-507"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetClosure_L500_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetClosure_L500_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-GetAnnotations-L586"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_GetAnnotations"]
    statement := "PyFunction_GetAnnotations satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:586-593"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_GetAnnotations_L586_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-code-L644"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_code"]
    statement := "func_get_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:644-652"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_code_L644_spec
    thm := some ``c_Objects_funcobject_c_func_get_code_L644_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-name-L709"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_name"]
    statement := "func_get_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:709-713"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_name_L709_spec
    thm := some ``c_Objects_funcobject_c_func_get_name_L709_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-qualname-L736"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_qualname"]
    statement := "func_get_qualname satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:736-740"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_qualname_L736_spec
    thm := some ``c_Objects_funcobject_c_func_get_qualname_L736_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-doc-L764"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_doc"]
    statement := "func_get_doc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:764-772"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_doc_L764_spec
    thm := some ``c_Objects_funcobject_c_func_get_doc_L764_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-doc-L775"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_doc"]
    statement := "func_set_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:775-786"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_doc_L775_spec
    thm := some ``c_Objects_funcobject_c_func_set_doc_L775_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-module-L789"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_module"]
    statement := "func_get_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:789-797"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_module_L789_spec
    thm := some ``c_Objects_funcobject_c_func_get_module_L789_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-module-L800"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_module"]
    statement := "func_set_module satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:800-811"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_module_L800_spec
    thm := some ``c_Objects_funcobject_c_func_set_module_L800_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-defaults-L814"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_defaults"]
    statement := "func_get_defaults satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:814-824"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_defaults_L814_spec
    thm := some ``c_Objects_funcobject_c_func_get_defaults_L814_thm },
  { id := "c-wp-Objects-funcobject-c-func-get-kwdefaults-L861"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_get_kwdefaults"]
    statement := "func_get_kwdefaults satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:861-872"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_get_kwdefaults_L861_spec
    thm := some ``c_Objects_funcobject_c_func_get_kwdefaults_L861_thm },
  { id := "c-wp-Objects-funcobject-c-function-annotate-get-impl-L917"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___annotate___get_impl"]
    statement := "function___annotate___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:917-924"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___annotate___get_impl_L917_spec
    thm := some ``c_Objects_funcobject_c_function___annotate___get_impl_L917_thm },
  { id := "c-wp-Objects-funcobject-c-function-type-params-get-impl-L1016"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___type_params___get_impl"]
    statement := "function___type_params___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:1016-1025"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___type_params___get_impl_L1016_spec
    thm := some ``c_Objects_funcobject_c_function___type_params___get_impl_L1016_thm },
  { id := "c-wp-Objects-funcobject-c-func-repr-L1237"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_repr"]
    statement := "func_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1237-1242"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_repr_L1237_spec
    thm := some ``c_Objects_funcobject_c_func_repr_L1237_thm },
  { id := "c-wp-Objects-funcobject-c-functools-copy-attr-L1378"
    pyFile := "Objects/funcobject.c"
    pyFns := ["functools_copy_attr"]
    statement := "functools_copy_attr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:1378-1387"
    status := .proven
    prop := ``c_Objects_funcobject_c_functools_copy_attr_L1378_spec
    thm := some ``c_Objects_funcobject_c_functools_copy_attr_L1378_thm },
  { id := "c-wp-Objects-funcobject-c-cm-init-L1580"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_init"]
    statement := "cm_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1580-1592"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_init_L1580_spec
    thm := some ``c_Objects_funcobject_c_cm_init_L1580_thm },
  { id := "c-wp-Objects-funcobject-c-cm-get-isabstractmethod-L1601"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_get___isabstractmethod__"]
    statement := "cm_get___isabstractmethod__ satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1601-1612"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_spec
    thm := some ``c_Objects_funcobject_c_cm_get___isabstractmethod___L1601_thm },
  { id := "c-wp-Objects-funcobject-c-cm-repr-L1655"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_repr"]
    statement := "cm_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1655-1659"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_repr_L1655_spec
    thm := some ``c_Objects_funcobject_c_cm_repr_L1655_thm },
  { id := "c-wp-Objects-funcobject-c-PyClassMethod-New-L1727"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyClassMethod_New"]
    statement := "PyClassMethod_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1727-1739"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyClassMethod_New_L1727_spec
    thm := some ``c_Objects_funcobject_c_PyClassMethod_New_L1727_thm }
]

end PyLean.CWP.CWave11d
