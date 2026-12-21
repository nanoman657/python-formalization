import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/descrobject.c:1287-1301` (`mappingproxy_new_impl`). -/
def c_Objects_descrobject_c_mappingproxy_new_impl_L1287_fn : CFunc :=
  { name := "mappingproxy_new_impl"
    pyFile := "Objects/descrobject.c"
    lineStart := 1287
    lineEnd := 1301
    params := ["type", "mapping"]
    body := (.seq (.ifElse (.binop .eq (.call "mappingproxy_check_mapping" [(.var "mapping")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "mappingproxy" "_PyObject_GC_New" [(.unop .addr (.var "PyDictProxy_Type"))]) (.seq (.ifElse (.binop .eq (.var "mappingproxy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "mappingproxy") "mapping" (.call "_Py_NewRef" [(.var "mapping")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/descrobject.c"), (.int 1299), (.var "mappingproxy")])) (.ret (.var "mappingproxy"))))))) }

def c_Objects_descrobject_c_mappingproxy_new_impl_L1287_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_mapping : CVal),
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_new_impl_L1287_fn [a_type, a_mapping] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_new_impl_L1287_fn [a_type, a_mapping] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_new_impl_L1287_fn [a_type, a_mapping] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1))

theorem c_Objects_descrobject_c_mappingproxy_new_impl_L1287_thm : c_Objects_descrobject_c_mappingproxy_new_impl_L1287_spec := by unfold c_Objects_descrobject_c_mappingproxy_new_impl_L1287_spec c_Objects_descrobject_c_mappingproxy_new_impl_L1287_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1304-1317` (`PyDictProxy_New`). -/
def c_Objects_descrobject_c_PyDictProxy_New_L1304_fn : CFunc :=
  { name := "PyDictProxy_New"
    pyFile := "Objects/descrobject.c"
    lineStart := 1304
    lineEnd := 1317
    params := ["mapping"]
    body := (.seq (.ifElse (.binop .eq (.call "mappingproxy_check_mapping" [(.var "mapping")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "pp" "_PyObject_GC_New" [(.unop .addr (.var "PyDictProxy_Type"))]) (.seq (.ifElse (.binop .ne (.var "pp") (.int 0)) (.seq (.assignField (.var "pp") "mapping" (.call "_Py_NewRef" [(.var "mapping")])) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/descrobject.c"), (.int 1314), (.var "pp")]))) .nop) (.ret (.var "pp"))))) }

def c_Objects_descrobject_c_PyDictProxy_New_L1304_spec : Prop :=
  ∀ (h : CHeap) (a_mapping : CVal),
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDictProxy_New_L1304_fn [a_mapping] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyDictProxy_New_L1304_fn [a_mapping] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .ne (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyDictProxy_New_L1304_fn [a_mapping] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] (defaultCEnv "mappingproxy_check_mapping" [a_mapping] h).2).1))

theorem c_Objects_descrobject_c_PyDictProxy_New_L1304_thm : c_Objects_descrobject_c_PyDictProxy_New_L1304_spec := by unfold c_Objects_descrobject_c_PyDictProxy_New_L1304_spec c_Objects_descrobject_c_PyDictProxy_New_L1304_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1442-1446` (`wrapper_qualname`). -/
def c_Objects_descrobject_c_wrapper_qualname_L1442_fn : CFunc :=
  { name := "wrapper_qualname"
    pyFile := "Objects/descrobject.c"
    lineStart := 1442
    lineEnd := 1446
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "wp" (.var "self")) (.ret (.call "descr_get_qualname" [(.field (.var "wp") "descr"), (.int 0)]))) }

def c_Objects_descrobject_c_wrapper_qualname_L1442_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_qualname_L1442_fn [(.ptr o_self), a__unused_ignored] h = (defaultCEnv "descr_get_qualname" [(h.fields o_self "descr"), (.int 0)] h).1

theorem c_Objects_descrobject_c_wrapper_qualname_L1442_thm : c_Objects_descrobject_c_wrapper_qualname_L1442_spec := by unfold c_Objects_descrobject_c_wrapper_qualname_L1442_spec c_Objects_descrobject_c_wrapper_qualname_L1442_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1458-1462` (`wrapper_call`). -/
def c_Objects_descrobject_c_wrapper_call_L1458_fn : CFunc :=
  { name := "wrapper_call"
    pyFile := "Objects/descrobject.c"
    lineStart := 1458
    lineEnd := 1462
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "wp" (.var "self")) (.ret (.call "wrapperdescr_raw_call" [(.field (.var "wp") "descr"), (.field (.var "wp") "self"), (.var "args"), (.var "kwds")]))) }

def c_Objects_descrobject_c_wrapper_call_L1458_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_call_L1458_fn [(.ptr o_self), a_args, a_kwds] h = (defaultCEnv "wrapperdescr_raw_call" [(h.fields o_self "descr"), (h.fields o_self "self"), a_args, a_kwds] h).1

theorem c_Objects_descrobject_c_wrapper_call_L1458_thm : c_Objects_descrobject_c_wrapper_call_L1458_spec := by unfold c_Objects_descrobject_c_wrapper_call_L1458_spec c_Objects_descrobject_c_wrapper_call_L1458_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1597-1600` (`property_getter`). -/
def c_Objects_descrobject_c_property_getter_L1597_fn : CFunc :=
  { name := "property_getter"
    pyFile := "Objects/descrobject.c"
    lineStart := 1597
    lineEnd := 1600
    params := ["self", "getter"]
    body := (.ret (.call "property_copy" [(.var "self"), (.var "getter"), (.int 0), (.int 0)])) }

def c_Objects_descrobject_c_property_getter_L1597_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_getter : CVal),
    callCFuncRet c_Objects_descrobject_c_property_getter_L1597_fn [a_self, a_getter] h = (defaultCEnv "property_copy" [a_self, a_getter, (.int 0), (.int 0)] h).1

theorem c_Objects_descrobject_c_property_getter_L1597_thm : c_Objects_descrobject_c_property_getter_L1597_spec := by unfold c_Objects_descrobject_c_property_getter_L1597_spec c_Objects_descrobject_c_property_getter_L1597_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1607-1610` (`property_setter`). -/
def c_Objects_descrobject_c_property_setter_L1607_fn : CFunc :=
  { name := "property_setter"
    pyFile := "Objects/descrobject.c"
    lineStart := 1607
    lineEnd := 1610
    params := ["self", "setter"]
    body := (.ret (.call "property_copy" [(.var "self"), (.int 0), (.var "setter"), (.int 0)])) }

def c_Objects_descrobject_c_property_setter_L1607_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_setter : CVal),
    callCFuncRet c_Objects_descrobject_c_property_setter_L1607_fn [a_self, a_setter] h = (defaultCEnv "property_copy" [a_self, (.int 0), a_setter, (.int 0)] h).1

theorem c_Objects_descrobject_c_property_setter_L1607_thm : c_Objects_descrobject_c_property_setter_L1607_spec := by unfold c_Objects_descrobject_c_property_setter_L1607_spec c_Objects_descrobject_c_property_setter_L1607_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1617-1620` (`property_deleter`). -/
def c_Objects_descrobject_c_property_deleter_L1617_fn : CFunc :=
  { name := "property_deleter"
    pyFile := "Objects/descrobject.c"
    lineStart := 1617
    lineEnd := 1620
    params := ["self", "deleter"]
    body := (.ret (.call "property_copy" [(.var "self"), (.int 0), (.int 0), (.var "deleter")])) }

def c_Objects_descrobject_c_property_deleter_L1617_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_deleter : CVal),
    callCFuncRet c_Objects_descrobject_c_property_deleter_L1617_fn [a_self, a_deleter] h = (defaultCEnv "property_copy" [a_self, (.int 0), (.int 0), a_deleter] h).1

theorem c_Objects_descrobject_c_property_deleter_L1617_thm : c_Objects_descrobject_c_property_deleter_L1617_spec := by unfold c_Objects_descrobject_c_property_deleter_L1617_spec c_Objects_descrobject_c_property_deleter_L1617_fn; c_wp

/-- Mirror of `Objects/descrobject.c:1939-1951` (`property_get__name__`). -/
def c_Objects_descrobject_c_property_get__name___L1939_fn : CFunc :=
  { name := "property_get__name__"
    pyFile := "Objects/descrobject.c"
    lineStart := 1939
    lineEnd := 1951
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "prop" (.var "op")) (.seq (.ifElse (.binop .lt (.call "property_name" [(.var "prop"), (.unop .addr (.var "name"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "'property' object has no attribute '__name__'")])) .nop) (.ret (.var "name"))))) }

def c_Objects_descrobject_c_property_get__name___L1939_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    (((evalBinOp .lt (defaultCEnv "property_name" [a_op, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_property_get__name___L1939_fn [a_op, a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "property_name" [a_op, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_property_get__name___L1939_fn [a_op, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_property_get__name___L1939_fn [a_op, a__unused_ignored] h = .null)) ∧
    (((evalBinOp .lt (defaultCEnv "property_name" [a_op, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_property_get__name___L1939_fn [a_op, a__unused_ignored] h = .null))

theorem c_Objects_descrobject_c_property_get__name___L1939_thm : c_Objects_descrobject_c_property_get__name___L1939_spec := by unfold c_Objects_descrobject_c_property_get__name___L1939_spec c_Objects_descrobject_c_property_get__name___L1939_fn; c_wp

/-- Mirror of `Python/ceval.c:12-16` (`Py_GetRecursionLimit`). -/
def c_Python_ceval_c_Py_GetRecursionLimit_L12_fn : CFunc :=
  { name := "Py_GetRecursionLimit"
    pyFile := "Python/ceval.c"
    lineStart := 12
    lineEnd := 16
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.field (.field (.var "interp") "ceval") "recursion_limit"))) }

def c_Python_ceval_c_Py_GetRecursionLimit_L12_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_Py_GetRecursionLimit_L12_fn [] h = (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "ceval" | v => CVal.opaque "field:ceval" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "recursion_limit" | v => CVal.opaque "field:recursion_limit" [v])

theorem c_Python_ceval_c_Py_GetRecursionLimit_L12_thm : c_Python_ceval_c_Py_GetRecursionLimit_L12_spec := by unfold c_Python_ceval_c_Py_GetRecursionLimit_L12_spec c_Python_ceval_c_Py_GetRecursionLimit_L12_fn; c_wp

/-- Mirror of `Python/ceval.c:58-69` (`_Py_EnterRecursiveCallUnchecked`). -/
def c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn : CFunc :=
  { name := "_Py_EnterRecursiveCallUnchecked"
    pyFile := "Python/ceval.c"
    lineStart := 58
    lineEnd := 69
    params := ["tstate"]
    body := (.seq (.callAssign "here_addr" "_Py_get_machine_stack_pointer" []) (.seq (.assignLocal "_tstate" (.var "tstate")) (.ifElse (.binop .lt (.var "here_addr") (.field (.var "_tstate") "c_stack_hard_limit")) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Unchecked stack overflow.")])) .nop))) }

def c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .lt (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_hard_limit"))).truthy = true → ((callCFuncHeap c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Unchecked stack overflow.")] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Unchecked stack overflow.")] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_hard_limit"))).truthy = false → ((callCFuncHeap c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).fields ∧ (callCFuncHeap c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).exc))

theorem c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_thm : c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_spec := by unfold c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_spec c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_fn; c_wp

/-- Mirror of `Python/ceval.c:207-244` (`tstate_set_stack`). -/
def c_Python_ceval_c_tstate_set_stack_L207_fn : CFunc :=
  { name := "tstate_set_stack"
    pyFile := "Python/ceval.c"
    lineStart := 207
    lineEnd := 244
    params := ["tstate", "base", "top"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "_tstate" (.var "tstate")) (.seq (.assignField (.var "_tstate") "c_stack_top" (.var "top")) (.seq (.assignField (.var "_tstate") "c_stack_hard_limit" (.binop .add (.var "base") (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])))) (.seq (.assignField (.var "_tstate") "c_stack_soft_limit" (.binop .add (.var "base") (.binop .mul (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 2)))) (.seq (.assignLocal "ts" (.var "tstate")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])))))))))) }

def c_Python_ceval_c_tstate_set_stack_L207_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_base : CVal) (a_top : CVal),
    (callCFuncHeap c_Python_ceval_c_tstate_set_stack_L207_fn [(.ptr o_tstate), a_base, a_top] h).fields o_tstate "c_stack_top" = a_top ∧
    (callCFuncHeap c_Python_ceval_c_tstate_set_stack_L207_fn [(.ptr o_tstate), a_base, a_top] h).fields o_tstate "c_stack_hard_limit" = (evalBinOp .add a_base (evalBinOp .mul (evalBinOp .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" []))) ∧
    (callCFuncHeap c_Python_ceval_c_tstate_set_stack_L207_fn [(.ptr o_tstate), a_base, a_top] h).fields o_tstate "c_stack_soft_limit" = (evalBinOp .add a_base (evalBinOp .mul (evalBinOp .mul (evalBinOp .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 2))) ∧
    (∀ f' : String, f' ≠ "c_stack_hard_limit" → f' ≠ "c_stack_soft_limit" → f' ≠ "c_stack_top" → (callCFuncHeap c_Python_ceval_c_tstate_set_stack_L207_fn [(.ptr o_tstate), a_base, a_top] h).fields o_tstate f' = h.fields o_tstate f')

theorem c_Python_ceval_c_tstate_set_stack_L207_thm : c_Python_ceval_c_tstate_set_stack_L207_spec := by unfold c_Python_ceval_c_tstate_set_stack_L207_spec c_Python_ceval_c_tstate_set_stack_L207_fn; c_wp

/-- Mirror of `Python/ceval.c:248-259` (`_Py_InitializeRecursionLimits`). -/
def c_Python_ceval_c__Py_InitializeRecursionLimits_L248_fn : CFunc :=
  { name := "_Py_InitializeRecursionLimits"
    pyFile := "Python/ceval.c"
    lineStart := 248
    lineEnd := 259
    params := ["tstate"]
    body := (.seq (.callAssign "here_addr" "_Py_get_machine_stack_pointer" []) (.seq (.exprStmt (.call "hardware_stack_limits" [(.unop .addr (.var "base")), (.unop .addr (.var "top")), (.var "here_addr")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "tstate_set_stack" [(.var "tstate"), (.var "base"), (.var "top")])) (.seq (.assignLocal "ts" (.var "tstate")) (.seq (.assignField (.var "ts") "c_stack_init_base" (.var "base")) (.assignField (.var "ts") "c_stack_init_top" (.var "top")))))))) }

def c_Python_ceval_c__Py_InitializeRecursionLimits_L248_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_ceval_c__Py_InitializeRecursionLimits_L248_fn [(.ptr o_tstate)] h).fields = ((((defaultCEnv "tstate_set_stack" [(.ptr o_tstate), .null, .null] (defaultCEnv "hardware_stack_limits" [(evalUnOp .addr .null), (evalUnOp .addr .null), (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2).2.setField o_tstate "c_stack_init_base" .null).setField o_tstate "c_stack_init_top" .null)).fields ∧
    (callCFuncHeap c_Python_ceval_c__Py_InitializeRecursionLimits_L248_fn [(.ptr o_tstate)] h).exc = ((((defaultCEnv "tstate_set_stack" [(.ptr o_tstate), .null, .null] (defaultCEnv "hardware_stack_limits" [(evalUnOp .addr .null), (evalUnOp .addr .null), (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1] (defaultCEnv "_Py_get_machine_stack_pointer" [] h).2).2).2.setField o_tstate "c_stack_init_base" .null).setField o_tstate "c_stack_init_top" .null)).exc

theorem c_Python_ceval_c__Py_InitializeRecursionLimits_L248_thm : c_Python_ceval_c__Py_InitializeRecursionLimits_L248_spec := by unfold c_Python_ceval_c__Py_InitializeRecursionLimits_L248_spec c_Python_ceval_c__Py_InitializeRecursionLimits_L248_fn; c_wp

/-- Mirror of `Python/ceval.c:263-277` (`PyUnstable_ThreadState_SetStackProtection`). -/
def c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_fn : CFunc :=
  { name := "PyUnstable_ThreadState_SetStackProtection"
    pyFile := "Python/ceval.c"
    lineStart := 263
    lineEnd := 277
    params := ["tstate", "stack_start_addr", "stack_size"]
    body := (.seq (.ifElse (.binop .lt (.var "stack_size") (.binop .mul (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 3))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "stack_size must be at least %zu bytes"), (.binop .mul (.binop .mul (.binop .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 3))])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "base" (.var "stack_start_addr")) (.seq (.assignLocal "top" (.binop .add (.var "base") (.var "stack_size"))) (.seq (.exprStmt (.call "tstate_set_stack" [(.var "tstate"), (.var "base"), (.var "top")])) (.ret (.int 0)))))) }

def c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_stack_start_addr : CVal) (a_stack_size : CVal),
    (((evalBinOp .lt a_stack_size (evalBinOp .mul (evalBinOp .mul (evalBinOp .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 3)))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_fn [a_tstate, a_stack_start_addr, a_stack_size] h).exc.isSome = true ∧ callCFuncRet c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_fn [a_tstate, a_stack_start_addr, a_stack_size] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt a_stack_size (evalBinOp .mul (evalBinOp .mul (evalBinOp .shl (.int 1) (.int 11)) (.opaque "sizeof_void__" [])) (.int 3)))).truthy = false → (callCFuncRet c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_fn [a_tstate, a_stack_start_addr, a_stack_size] h = (.int 0)))

theorem c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_thm : c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_spec := by unfold c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_spec c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_fn; c_wp

/-- Mirror of `Python/ceval.c:281-292` (`PyUnstable_ThreadState_ResetStackProtection`). -/
def c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_fn : CFunc :=
  { name := "PyUnstable_ThreadState_ResetStackProtection"
    pyFile := "Python/ceval.c"
    lineStart := 281
    lineEnd := 292
    params := ["tstate"]
    body := (.seq (.assignLocal "ts" (.var "tstate")) (.seq (.ifElse (.binop .ne (.field (.var "ts") "c_stack_init_top") (.int 0)) (.seq (.exprStmt (.call "tstate_set_stack" [(.var "tstate"), (.field (.var "ts") "c_stack_init_base"), (.field (.var "ts") "c_stack_init_top")])) (.ret .void)) .nop) (.exprStmt (.call "_Py_InitializeRecursionLimits" [(.var "tstate")])))) }

def c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (h.fields o_tstate "c_stack_init_top") (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_fn [(.ptr o_tstate)] h = .void)) ∧
    (((evalBinOp .ne (h.fields o_tstate "c_stack_init_top") (.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_InitializeRecursionLimits" [(.ptr o_tstate)] h).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_InitializeRecursionLimits" [(.ptr o_tstate)] h).2).exc))

theorem c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_thm : c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_spec := by unfold c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_spec c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_fn; c_wp

/-- Mirror of `Python/ceval.c:710-715` (`PyEval_EvalFrame`). -/
def c_Python_ceval_c_PyEval_EvalFrame_L710_fn : CFunc :=
  { name := "PyEval_EvalFrame"
    pyFile := "Python/ceval.c"
    lineStart := 710
    lineEnd := 715
    params := ["f"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyEval_EvalFrame" [(.var "tstate"), (.field (.var "f") "f_frame"), (.int 0)]))) }

def c_Python_ceval_c_PyEval_EvalFrame_L710_spec : Prop :=
  ∀ (h : CHeap) (o_f : Nat),
    callCFuncRet c_Python_ceval_c_PyEval_EvalFrame_L710_fn [(.ptr o_f)] h = (defaultCEnv "_PyEval_EvalFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1, ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_f "f_frame"), (.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_ceval_c_PyEval_EvalFrame_L710_thm : c_Python_ceval_c_PyEval_EvalFrame_L710_spec := by unfold c_Python_ceval_c_PyEval_EvalFrame_L710_spec c_Python_ceval_c_PyEval_EvalFrame_L710_fn; c_wp

/-- Mirror of `Python/ceval.c:718-722` (`PyEval_EvalFrameEx`). -/
def c_Python_ceval_c_PyEval_EvalFrameEx_L718_fn : CFunc :=
  { name := "PyEval_EvalFrameEx"
    pyFile := "Python/ceval.c"
    lineStart := 718
    lineEnd := 722
    params := ["f", "throwflag"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyEval_EvalFrame" [(.var "tstate"), (.field (.var "f") "f_frame"), (.var "throwflag")]))) }

def c_Python_ceval_c_PyEval_EvalFrameEx_L718_spec : Prop :=
  ∀ (h : CHeap) (o_f : Nat) (a_throwflag : CVal),
    callCFuncRet c_Python_ceval_c_PyEval_EvalFrameEx_L718_fn [(.ptr o_f), a_throwflag] h = (defaultCEnv "_PyEval_EvalFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1, ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_f "f_frame"), a_throwflag] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_ceval_c_PyEval_EvalFrameEx_L718_thm : c_Python_ceval_c_PyEval_EvalFrameEx_L718_spec := by unfold c_Python_ceval_c_PyEval_EvalFrameEx_L718_spec c_Python_ceval_c_PyEval_EvalFrameEx_L718_fn; c_wp

/-- Mirror of `Python/ceval.c:1026-1045` (`_Py_CheckRecursiveCallPy`). -/
def c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn : CFunc :=
  { name := "_Py_CheckRecursiveCallPy"
    pyFile := "Python/ceval.c"
    lineStart := 1026
    lineEnd := 1045
    params := ["tstate"]
    body := (.seq (.ifElse (.field (.var "tstate") "recursion_headroom") (.ifElse (.binop .lt (.field (.var "tstate") "py_recursion_remaining") (.unop .neg (.int 50))) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Cannot recover from Python stack overflow.")])) .nop) (.ifElse (.binop .le (.field (.var "tstate") "py_recursion_remaining") (.int 0)) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .add (.field (.var "tstate") "recursion_headroom") (.int 1))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_RecursionError"), (.str "maximum recursion depth exceeded")])) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .sub (.field (.var "tstate") "recursion_headroom") (.int 1))) (.ret (.unop .neg (.int 1)))))) .nop)) (.ret (.int 0))) }

def c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((h.fields o_tstate "recursion_headroom")).truthy = true → ((evalBinOp .lt (h.fields o_tstate "py_recursion_remaining") (evalUnOp .neg (.int 50)))).truthy = true → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn [(.ptr o_tstate)] h = (.int 0))) ∧
    (((h.fields o_tstate "recursion_headroom")).truthy = true → ((evalBinOp .lt (h.fields o_tstate "py_recursion_remaining") (evalUnOp .neg (.int 50)))).truthy = false → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn [(.ptr o_tstate)] h = (.int 0))) ∧
    (((h.fields o_tstate "recursion_headroom")).truthy = false → ((evalBinOp .le (h.fields o_tstate "py_recursion_remaining") (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn [(.ptr o_tstate)] h = (evalUnOp .neg (.int 1)))) ∧
    (((h.fields o_tstate "recursion_headroom")).truthy = false → ((evalBinOp .le (h.fields o_tstate "py_recursion_remaining") (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn [(.ptr o_tstate)] h = (.int 0)))

theorem c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_thm : c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_spec := by unfold c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_spec c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_fn; c_wp

/-- Mirror of `Python/ceval.c:1166-1175` (`_Py_ReachedRecursionLimit`). -/
def c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_fn : CFunc :=
  { name := "_Py_ReachedRecursionLimit"
    pyFile := "Python/ceval.c"
    lineStart := 1166
    lineEnd := 1175
    params := ["tstate"]
    body := (.seq (.callAssign "here_addr" "_Py_get_machine_stack_pointer" []) (.seq (.assignLocal "_tstate" (.var "tstate")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .le (.var "here_addr") (.field (.var "_tstate") "c_stack_soft_limit")))))) }

def c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_fn [(.ptr o_tstate)] h = (evalBinOp .le (defaultCEnv "_Py_get_machine_stack_pointer" [] h).1 ((defaultCEnv "_Py_get_machine_stack_pointer" [] h).2.fields o_tstate "c_stack_soft_limit"))

theorem c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_thm : c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_spec := by unfold c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_spec c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_fn; c_wp

/-- Mirror of `Python/ceval.c:2464-2471` (`_PyEval_MonitorRaise`). -/
def c_Python_ceval_c__PyEval_MonitorRaise_L2464_fn : CFunc :=
  { name := "_PyEval_MonitorRaise"
    pyFile := "Python/ceval.c"
    lineStart := 2464
    lineEnd := 2471
    params := ["tstate", "frame", "instr"]
    body := (.seq (.ifElse (.call "no_tools_for_local_event" [(.var "tstate"), (.var "frame"), (.int 11)]) (.ret .void) .nop) (.exprStmt (.call "do_monitor_exc" [(.var "tstate"), (.var "frame"), (.var "instr"), (.int 11)]))) }

def c_Python_ceval_c__PyEval_MonitorRaise_L2464_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_frame : CVal) (a_instr : CVal),
    (((defaultCEnv "no_tools_for_local_event" [a_tstate, a_frame, (.int 11)] h).1).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_MonitorRaise_L2464_fn [a_tstate, a_frame, a_instr] h = .void)) ∧
    (((defaultCEnv "no_tools_for_local_event" [a_tstate, a_frame, (.int 11)] h).1).truthy = false → ((callCFuncHeap c_Python_ceval_c__PyEval_MonitorRaise_L2464_fn [a_tstate, a_frame, a_instr] h).fields = ((defaultCEnv "do_monitor_exc" [a_tstate, a_frame, a_instr, (.int 11)] (defaultCEnv "no_tools_for_local_event" [a_tstate, a_frame, (.int 11)] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c__PyEval_MonitorRaise_L2464_fn [a_tstate, a_frame, a_instr] h).exc = ((defaultCEnv "do_monitor_exc" [a_tstate, a_frame, a_instr, (.int 11)] (defaultCEnv "no_tools_for_local_event" [a_tstate, a_frame, (.int 11)] h).2).2).exc))

theorem c_Python_ceval_c__PyEval_MonitorRaise_L2464_thm : c_Python_ceval_c__PyEval_MonitorRaise_L2464_spec := by unfold c_Python_ceval_c__PyEval_MonitorRaise_L2464_spec c_Python_ceval_c__PyEval_MonitorRaise_L2464_fn; c_wp

/-- Mirror of `Objects/descrobject.c:74-77` (`wrapperdescr_repr`). -/
def c_Objects_descrobject_c_wrapperdescr_repr_L74_fn : CFunc :=
  { name := "wrapperdescr_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 74
    lineEnd := 77
    params := ["descr"]
    body := (.ret (.call "descr_repr" [(.var "descr"), (.str "slot wrapper")])) }

def c_Objects_descrobject_c_wrapperdescr_repr_L74_spec : Prop :=
  ∀ (h : CHeap) (a_descr : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapperdescr_repr_L74_fn [a_descr] h = (defaultCEnv "descr_repr" [a_descr, (.str "slot wrapper")] h).1

theorem c_Objects_descrobject_c_wrapperdescr_repr_L74_thm : c_Objects_descrobject_c_wrapperdescr_repr_L74_spec := by unfold c_Objects_descrobject_c_wrapperdescr_repr_L74_spec c_Objects_descrobject_c_wrapperdescr_repr_L74_fn; c_wp

/-- Mirror of `Objects/descrobject.c:233-240` (`member_set`). -/
def c_Objects_descrobject_c_member_set_L233_fn : CFunc :=
  { name := "member_set"
    pyFile := "Objects/descrobject.c"
    lineStart := 233
    lineEnd := 240
    params := ["self", "obj", "value"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.seq (.ifElse (.binop .lt (.call "descr_setcheck" [(.var "descr"), (.var "obj"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyMember_SetOne" [(.var "obj"), (.field (.var "descr") "d_member"), (.var "value")])))) }

def c_Objects_descrobject_c_member_set_L233_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "descr_setcheck" [(.ptr o_self), a_obj, a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_member_set_L233_fn [(.ptr o_self), a_obj, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "descr_setcheck" [(.ptr o_self), a_obj, a_value] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_member_set_L233_fn [(.ptr o_self), a_obj, a_value] h = (defaultCEnv "PyMember_SetOne" [a_obj, ((defaultCEnv "descr_setcheck" [(.ptr o_self), a_obj, a_value] h).2.fields o_self "d_member"), a_value] (defaultCEnv "descr_setcheck" [(.ptr o_self), a_obj, a_value] h).2).1))

theorem c_Objects_descrobject_c_member_set_L233_thm : c_Objects_descrobject_c_member_set_L233_spec := by unfold c_Objects_descrobject_c_member_set_L233_spec c_Objects_descrobject_c_member_set_L233_fn; c_wp

/-- Mirror of `Python/ceval.c:2474-2477` (`_PyEval_NoToolsForUnwind`). -/
def c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_fn : CFunc :=
  { name := "_PyEval_NoToolsForUnwind"
    pyFile := "Python/ceval.c"
    lineStart := 2474
    lineEnd := 2477
    params := ["tstate", "frame"]
    body := (.ret (.call "no_tools_for_local_event" [(.var "tstate"), (.var "frame"), (.int 13)])) }

def c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_frame : CVal),
    callCFuncRet c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_fn [a_tstate, a_frame] h = (defaultCEnv "no_tools_for_local_event" [a_tstate, a_frame, (.int 13)] h).1

theorem c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_thm : c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_spec := by unfold c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_spec c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_fn; c_wp

/-- Mirror of `Python/ceval.c:2481-2485` (`PyThreadState_EnterTracing`). -/
def c_Python_ceval_c_PyThreadState_EnterTracing_L2481_fn : CFunc :=
  { name := "PyThreadState_EnterTracing"
    pyFile := "Python/ceval.c"
    lineStart := 2481
    lineEnd := 2485
    params := ["tstate"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "tstate") "tracing" (.binop .add (.field (.var "tstate") "tracing") (.int 1)))) }

def c_Python_ceval_c_PyThreadState_EnterTracing_L2481_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_ceval_c_PyThreadState_EnterTracing_L2481_fn [(.ptr o_tstate)] h).fields o_tstate "tracing" = (evalBinOp .add (h.fields o_tstate "tracing") (.int 1)) ∧
    (∀ f' : String, f' ≠ "tracing" → (callCFuncHeap c_Python_ceval_c_PyThreadState_EnterTracing_L2481_fn [(.ptr o_tstate)] h).fields o_tstate f' = h.fields o_tstate f')

theorem c_Python_ceval_c_PyThreadState_EnterTracing_L2481_thm : c_Python_ceval_c_PyThreadState_EnterTracing_L2481_spec := by unfold c_Python_ceval_c_PyThreadState_EnterTracing_L2481_spec c_Python_ceval_c_PyThreadState_EnterTracing_L2481_fn; c_wp

/-- Mirror of `Python/ceval.c:2488-2492` (`PyThreadState_LeaveTracing`). -/
def c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_fn : CFunc :=
  { name := "PyThreadState_LeaveTracing"
    pyFile := "Python/ceval.c"
    lineStart := 2488
    lineEnd := 2492
    params := ["tstate"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "tstate") "tracing" (.binop .sub (.field (.var "tstate") "tracing") (.int 1)))) }

def c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_fn [(.ptr o_tstate)] h).fields o_tstate "tracing" = (evalBinOp .sub (h.fields o_tstate "tracing") (.int 1)) ∧
    (∀ f' : String, f' ≠ "tracing" → (callCFuncHeap c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_fn [(.ptr o_tstate)] h).fields o_tstate f' = h.fields o_tstate f')

theorem c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_thm : c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_spec := by unfold c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_spec c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_fn; c_wp

/-- Mirror of `Python/ceval.c:2496-2509` (`_PyEval_CallTracing`). -/
def c_Python_ceval_c__PyEval_CallTracing_L2496_fn : CFunc :=
  { name := "_PyEval_CallTracing"
    pyFile := "Python/ceval.c"
    lineStart := 2496
    lineEnd := 2509
    params := ["func", "args"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "save_tracing" (.field (.var "tstate") "tracing")) (.seq (.assignField (.var "tstate") "tracing" (.int 0)) (.seq (.callAssign "result" "PyObject_Call" [(.var "func"), (.var "args"), (.int 0)]) (.seq (.assignField (.var "tstate") "tracing" (.var "save_tracing")) (.ret (.var "result"))))))) }

def c_Python_ceval_c__PyEval_CallTracing_L2496_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal),
    callCFuncRet c_Python_ceval_c__PyEval_CallTracing_L2496_fn [a_func, a_args] h = (defaultCEnv "PyObject_Call" [a_func, a_args, (.int 0)] (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.setField o "tracing" (.int 0) | _ => (defaultCEnv "_PyThreadState_GET" [] h).2)).1

theorem c_Python_ceval_c__PyEval_CallTracing_L2496_thm : c_Python_ceval_c__PyEval_CallTracing_L2496_spec := by unfold c_Python_ceval_c__PyEval_CallTracing_L2496_spec c_Python_ceval_c__PyEval_CallTracing_L2496_fn; c_wp

/-- Mirror of `Python/ceval.c:2512-2519` (`PyEval_SetProfile`). -/
def c_Python_ceval_c_PyEval_SetProfile_L2512_fn : CFunc :=
  { name := "PyEval_SetProfile"
    pyFile := "Python/ceval.c"
    lineStart := 2512
    lineEnd := 2519
    params := ["func", "arg"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.binop .lt (.call "_PyEval_SetProfile" [(.var "tstate"), (.var "func"), (.var "arg")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfile")])) .nop)) }

def c_Python_ceval_c_PyEval_SetProfile_L2512_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyEval_SetProfile_L2512_fn [a_func, a_arg] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfile")] (defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetProfile_L2512_fn [a_func, a_arg] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfile")] (defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_PyEval_SetProfile_L2512_fn [a_func, a_arg] h).fields = ((defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetProfile_L2512_fn [a_func, a_arg] h).exc = ((defaultCEnv "_PyEval_SetProfile" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc))

theorem c_Python_ceval_c_PyEval_SetProfile_L2512_thm : c_Python_ceval_c_PyEval_SetProfile_L2512_spec := by unfold c_Python_ceval_c_PyEval_SetProfile_L2512_spec c_Python_ceval_c_PyEval_SetProfile_L2512_fn; c_wp

/-- Mirror of `Python/ceval.c:2522-2529` (`PyEval_SetProfileAllThreads`). -/
def c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn : CFunc :=
  { name := "PyEval_SetProfileAllThreads"
    pyFile := "Python/ceval.c"
    lineStart := 2522
    lineEnd := 2529
    params := ["func", "arg"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ifElse (.binop .lt (.call "_PyEval_SetProfileAllThreads" [(.var "interp"), (.var "func"), (.var "arg")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfileAllThreads")])) .nop)) }

def c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn [a_func, a_arg] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfileAllThreads")] (defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn [a_func, a_arg] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetProfileAllThreads")] (defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn [a_func, a_arg] h).fields = ((defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn [a_func, a_arg] h).exc = ((defaultCEnv "_PyEval_SetProfileAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc))

theorem c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_thm : c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_spec := by unfold c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_spec c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_fn; c_wp

/-- Mirror of `Python/ceval.c:2532-2539` (`PyEval_SetTrace`). -/
def c_Python_ceval_c_PyEval_SetTrace_L2532_fn : CFunc :=
  { name := "PyEval_SetTrace"
    pyFile := "Python/ceval.c"
    lineStart := 2532
    lineEnd := 2539
    params := ["func", "arg"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.binop .lt (.call "_PyEval_SetTrace" [(.var "tstate"), (.var "func"), (.var "arg")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTrace")])) .nop)) }

def c_Python_ceval_c_PyEval_SetTrace_L2532_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyEval_SetTrace_L2532_fn [a_func, a_arg] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTrace")] (defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetTrace_L2532_fn [a_func, a_arg] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTrace")] (defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_PyEval_SetTrace_L2532_fn [a_func, a_arg] h).fields = ((defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetTrace_L2532_fn [a_func, a_arg] h).exc = ((defaultCEnv "_PyEval_SetTrace" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc))

theorem c_Python_ceval_c_PyEval_SetTrace_L2532_thm : c_Python_ceval_c_PyEval_SetTrace_L2532_spec := by unfold c_Python_ceval_c_PyEval_SetTrace_L2532_spec c_Python_ceval_c_PyEval_SetTrace_L2532_fn; c_wp

/-- Mirror of `Python/ceval.c:2542-2549` (`PyEval_SetTraceAllThreads`). -/
def c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn : CFunc :=
  { name := "PyEval_SetTraceAllThreads"
    pyFile := "Python/ceval.c"
    lineStart := 2542
    lineEnd := 2549
    params := ["func", "arg"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ifElse (.binop .lt (.call "_PyEval_SetTraceAllThreads" [(.var "interp"), (.var "func"), (.var "arg")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTraceAllThreads")])) .nop)) }

def c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn [a_func, a_arg] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTraceAllThreads")] (defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn [a_func, a_arg] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(.str "Exception ignored in PyEval_SetTraceAllThreads")] (defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn [a_func, a_arg] h).fields = ((defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn [a_func, a_arg] h).exc = ((defaultCEnv "_PyEval_SetTraceAllThreads" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_func, a_arg] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc))

theorem c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_thm : c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_spec := by unfold c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_spec c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_fn; c_wp

/-- Mirror of `Python/ceval.c:2552-2561` (`_PyEval_SetCoroutineOriginTrackingDepth`). -/
def c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn : CFunc :=
  { name := "_PyEval_SetCoroutineOriginTrackingDepth"
    pyFile := "Python/ceval.c"
    lineStart := 2552
    lineEnd := 2561
    params := ["depth"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.var "depth") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "depth must be >= 0")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "tstate") "coroutine_origin_tracking_depth" (.var "depth")) (.ret (.int 0))))) }

def c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_spec : Prop :=
  ∀ (h : CHeap) (a_depth : CVal),
    (((evalBinOp .lt a_depth (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn [a_depth] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt a_depth (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn [a_depth] h = (.int 0)))

theorem c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_thm : c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_spec := by unfold c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_spec c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_fn; c_wp

/-- Mirror of `Python/ceval.c:2565-2569` (`_PyEval_GetCoroutineOriginTrackingDepth`). -/
def c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_fn : CFunc :=
  { name := "_PyEval_GetCoroutineOriginTrackingDepth"
    pyFile := "Python/ceval.c"
    lineStart := 2565
    lineEnd := 2569
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.field (.var "tstate") "coroutine_origin_tracking_depth"))) }

def c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_fn [] h = (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "coroutine_origin_tracking_depth" | v => CVal.opaque "field:coroutine_origin_tracking_depth" [v])

theorem c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_thm : c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_spec := by unfold c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_spec c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_fn; c_wp

/-- Mirror of `Python/ceval.c:2585-2589` (`_PyEval_GetAsyncGenFirstiter`). -/
def c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_fn : CFunc :=
  { name := "_PyEval_GetAsyncGenFirstiter"
    pyFile := "Python/ceval.c"
    lineStart := 2585
    lineEnd := 2589
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.field (.var "tstate") "async_gen_firstiter"))) }

def c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_fn [] h = (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "async_gen_firstiter" | v => CVal.opaque "field:async_gen_firstiter" [v])

theorem c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_thm : c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_spec := by unfold c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_spec c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_fn; c_wp

/-- Mirror of `Python/ceval.c:2605-2609` (`_PyEval_GetAsyncGenFinalizer`). -/
def c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_fn : CFunc :=
  { name := "_PyEval_GetAsyncGenFinalizer"
    pyFile := "Python/ceval.c"
    lineStart := 2605
    lineEnd := 2609
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.field (.var "tstate") "async_gen_finalizer"))) }

def c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_fn [] h = (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "async_gen_finalizer" | v => CVal.opaque "field:async_gen_finalizer" [v])

theorem c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_thm : c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_spec := by unfold c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_spec c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_fn; c_wp

/-- Mirror of `Python/ceval.c:2949-2955` (`_PyEval_SliceIndex`). -/
def c_Python_ceval_c__PyEval_SliceIndex_L2949_fn : CFunc :=
  { name := "_PyEval_SliceIndex"
    pyFile := "Python/ceval.c"
    lineStart := 2949
    lineEnd := 2955
    params := ["v", "pi"]
    body := (.seq (.ifElse (.binop .eq (.var "v") (.unop .addr (.opaque "Py_None" []))) (.ret (.int 1)) .nop) (.ret (.call "_PyEval_SliceIndexNotNone" [(.var "v"), (.var "pi")]))) }

def c_Python_ceval_c__PyEval_SliceIndex_L2949_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_pi : CVal),
    (((evalBinOp .eq a_v (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndex_L2949_fn [a_v, a_pi] h = (.int 1))) ∧
    (((evalBinOp .eq a_v (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_SliceIndex_L2949_fn [a_v, a_pi] h = (defaultCEnv "_PyEval_SliceIndexNotNone" [a_v, a_pi] h).1))

theorem c_Python_ceval_c__PyEval_SliceIndex_L2949_thm : c_Python_ceval_c__PyEval_SliceIndex_L2949_spec := by unfold c_Python_ceval_c__PyEval_SliceIndex_L2949_spec c_Python_ceval_c__PyEval_SliceIndex_L2949_fn; c_wp

/-- Mirror of `Python/ceval.c:2982-2999` (`_PyEval_UnpackIndices`). -/
def c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn : CFunc :=
  { name := "_PyEval_UnpackIndices"
    pyFile := "Python/ceval.c"
    lineStart := 2982
    lineEnd := 2999
    params := ["start", "stop", "len", "istart", "istop"]
    body := (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 9223372036854775807)) (.seq (.ifElse (.unop .not (.call "_PyEval_SliceIndex" [(.var "start"), (.var "istart")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "_PyEval_SliceIndex" [(.var "stop"), (.var "istop")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PySlice_AdjustIndices" [(.var "len"), (.var "istart"), (.var "istop"), (.int 1)])) (.ret (.int 1)))))))) }

def c_Python_ceval_c__PyEval_UnpackIndices_L2982_spec : Prop :=
  ∀ (h : CHeap) (a_start : CVal) (a_stop : CVal) (a_len : CVal) (a_istart : CVal) (a_istop : CVal),
    (((evalBinOp .lt a_len (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn [a_start, a_stop, a_len, a_istart, a_istop] h = (.int 0))) ∧
    (((evalBinOp .lt a_len (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "_PyEval_SliceIndex" [a_start, a_istart] h).1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn [a_start, a_stop, a_len, a_istart, a_istop] h = (.int 0))) ∧
    (((evalBinOp .lt a_len (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "_PyEval_SliceIndex" [a_start, a_istart] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyEval_SliceIndex" [a_stop, a_istop] (defaultCEnv "_PyEval_SliceIndex" [a_start, a_istart] h).2).1)).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn [a_start, a_stop, a_len, a_istart, a_istop] h = (.int 0))) ∧
    (((evalBinOp .lt a_len (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "_PyEval_SliceIndex" [a_start, a_istart] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyEval_SliceIndex" [a_stop, a_istop] (defaultCEnv "_PyEval_SliceIndex" [a_start, a_istart] h).2).1)).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn [a_start, a_stop, a_len, a_istart, a_istop] h = (.int 1)))

theorem c_Python_ceval_c__PyEval_UnpackIndices_L2982_thm : c_Python_ceval_c__PyEval_UnpackIndices_L2982_spec := by unfold c_Python_ceval_c__PyEval_UnpackIndices_L2982_spec c_Python_ceval_c__PyEval_UnpackIndices_L2982_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-descrobject-c-mappingproxy-new-impl-L1287"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_new_impl"]
    statement := "mappingproxy_new_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:1287-1301"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_new_impl_L1287_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_new_impl_L1287_thm },
  { id := "c-wp-Objects-descrobject-c-PyDictProxy-New-L1304"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyDictProxy_New"]
    statement := "PyDictProxy_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:1304-1317"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyDictProxy_New_L1304_spec
    thm := some ``c_Objects_descrobject_c_PyDictProxy_New_L1304_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-qualname-L1442"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_qualname"]
    statement := "wrapper_qualname satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1442-1446"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_qualname_L1442_spec
    thm := some ``c_Objects_descrobject_c_wrapper_qualname_L1442_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-call-L1458"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_call"]
    statement := "wrapper_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1458-1462"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_call_L1458_spec
    thm := some ``c_Objects_descrobject_c_wrapper_call_L1458_thm },
  { id := "c-wp-Objects-descrobject-c-property-getter-L1597"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_getter"]
    statement := "property_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1597-1600"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_getter_L1597_spec
    thm := some ``c_Objects_descrobject_c_property_getter_L1597_thm },
  { id := "c-wp-Objects-descrobject-c-property-setter-L1607"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_setter"]
    statement := "property_setter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1607-1610"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_setter_L1607_spec
    thm := some ``c_Objects_descrobject_c_property_setter_L1607_thm },
  { id := "c-wp-Objects-descrobject-c-property-deleter-L1617"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_deleter"]
    statement := "property_deleter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1617-1620"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_deleter_L1617_spec
    thm := some ``c_Objects_descrobject_c_property_deleter_L1617_thm },
  { id := "c-wp-Objects-descrobject-c-property-get-name-L1939"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_get__name__"]
    statement := "property_get__name__ satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:1939-1951"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_get__name___L1939_spec
    thm := some ``c_Objects_descrobject_c_property_get__name___L1939_thm },
  { id := "c-wp-Python-ceval-c-Py-GetRecursionLimit-L12"
    pyFile := "Python/ceval.c"
    pyFns := ["Py_GetRecursionLimit"]
    statement := "Py_GetRecursionLimit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:12-16"
    status := .proven
    prop := ``c_Python_ceval_c_Py_GetRecursionLimit_L12_spec
    thm := some ``c_Python_ceval_c_Py_GetRecursionLimit_L12_thm },
  { id := "c-wp-Python-ceval-c-Py-EnterRecursiveCallUnchecked-L58"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_EnterRecursiveCallUnchecked"]
    statement := "_Py_EnterRecursiveCallUnchecked satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:58-69"
    status := .proven
    prop := ``c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_spec
    thm := some ``c_Python_ceval_c__Py_EnterRecursiveCallUnchecked_L58_thm },
  { id := "c-wp-Python-ceval-c-tstate-set-stack-L207"
    pyFile := "Python/ceval.c"
    pyFns := ["tstate_set_stack"]
    statement := "tstate_set_stack satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Python/ceval.c:207-244"
    status := .proven
    prop := ``c_Python_ceval_c_tstate_set_stack_L207_spec
    thm := some ``c_Python_ceval_c_tstate_set_stack_L207_thm },
  { id := "c-wp-Python-ceval-c-Py-InitializeRecursionLimits-L248"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_InitializeRecursionLimits"]
    statement := "_Py_InitializeRecursionLimits satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval.c:248-259"
    status := .proven
    prop := ``c_Python_ceval_c__Py_InitializeRecursionLimits_L248_spec
    thm := some ``c_Python_ceval_c__Py_InitializeRecursionLimits_L248_thm },
  { id := "c-wp-Python-ceval-c-PyUnstable-ThreadState-SetStackProtection-L263"
    pyFile := "Python/ceval.c"
    pyFns := ["PyUnstable_ThreadState_SetStackProtection"]
    statement := "PyUnstable_ThreadState_SetStackProtection satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:263-277"
    status := .proven
    prop := ``c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_spec
    thm := some ``c_Python_ceval_c_PyUnstable_ThreadState_SetStackProtection_L263_thm },
  { id := "c-wp-Python-ceval-c-PyUnstable-ThreadState-ResetStackProtection-L281"
    pyFile := "Python/ceval.c"
    pyFns := ["PyUnstable_ThreadState_ResetStackProtection"]
    statement := "PyUnstable_ThreadState_ResetStackProtection satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:281-292"
    status := .proven
    prop := ``c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_spec
    thm := some ``c_Python_ceval_c_PyUnstable_ThreadState_ResetStackProtection_L281_thm },
  { id := "c-wp-Python-ceval-c-PyEval-EvalFrame-L710"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_EvalFrame"]
    statement := "PyEval_EvalFrame satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:710-715"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_EvalFrame_L710_spec
    thm := some ``c_Python_ceval_c_PyEval_EvalFrame_L710_thm },
  { id := "c-wp-Python-ceval-c-PyEval-EvalFrameEx-L718"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_EvalFrameEx"]
    statement := "PyEval_EvalFrameEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:718-722"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_EvalFrameEx_L718_spec
    thm := some ``c_Python_ceval_c_PyEval_EvalFrameEx_L718_thm },
  { id := "c-wp-Python-ceval-c-Py-CheckRecursiveCallPy-L1026"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_CheckRecursiveCallPy"]
    statement := "_Py_CheckRecursiveCallPy satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:1026-1045"
    status := .proven
    prop := ``c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_spec
    thm := some ``c_Python_ceval_c__Py_CheckRecursiveCallPy_L1026_thm },
  { id := "c-wp-Python-ceval-c-Py-ReachedRecursionLimit-L1166"
    pyFile := "Python/ceval.c"
    pyFns := ["_Py_ReachedRecursionLimit"]
    statement := "_Py_ReachedRecursionLimit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:1166-1175"
    status := .proven
    prop := ``c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_spec
    thm := some ``c_Python_ceval_c__Py_ReachedRecursionLimit_L1166_thm },
  { id := "c-wp-Python-ceval-c-PyEval-MonitorRaise-L2464"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_MonitorRaise"]
    statement := "_PyEval_MonitorRaise satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2464-2471"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_MonitorRaise_L2464_spec
    thm := some ``c_Python_ceval_c__PyEval_MonitorRaise_L2464_thm },
  { id := "c-wp-Objects-descrobject-c-wrapperdescr-repr-L74"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapperdescr_repr"]
    statement := "wrapperdescr_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:74-77"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapperdescr_repr_L74_spec
    thm := some ``c_Objects_descrobject_c_wrapperdescr_repr_L74_thm },
  { id := "c-wp-Objects-descrobject-c-member-set-L233"
    pyFile := "Objects/descrobject.c"
    pyFns := ["member_set"]
    statement := "member_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:233-240"
    status := .proven
    prop := ``c_Objects_descrobject_c_member_set_L233_spec
    thm := some ``c_Objects_descrobject_c_member_set_L233_thm },
  { id := "c-wp-Python-ceval-c-PyEval-NoToolsForUnwind-L2474"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_NoToolsForUnwind"]
    statement := "_PyEval_NoToolsForUnwind satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2474-2477"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_spec
    thm := some ``c_Python_ceval_c__PyEval_NoToolsForUnwind_L2474_thm },
  { id := "c-wp-Python-ceval-c-PyThreadState-EnterTracing-L2481"
    pyFile := "Python/ceval.c"
    pyFns := ["PyThreadState_EnterTracing"]
    statement := "PyThreadState_EnterTracing satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval.c:2481-2485"
    status := .proven
    prop := ``c_Python_ceval_c_PyThreadState_EnterTracing_L2481_spec
    thm := some ``c_Python_ceval_c_PyThreadState_EnterTracing_L2481_thm },
  { id := "c-wp-Python-ceval-c-PyThreadState-LeaveTracing-L2488"
    pyFile := "Python/ceval.c"
    pyFns := ["PyThreadState_LeaveTracing"]
    statement := "PyThreadState_LeaveTracing satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval.c:2488-2492"
    status := .proven
    prop := ``c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_spec
    thm := some ``c_Python_ceval_c_PyThreadState_LeaveTracing_L2488_thm },
  { id := "c-wp-Python-ceval-c-PyEval-CallTracing-L2496"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_CallTracing"]
    statement := "_PyEval_CallTracing satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2496-2509"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_CallTracing_L2496_spec
    thm := some ``c_Python_ceval_c__PyEval_CallTracing_L2496_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SetProfile-L2512"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_SetProfile"]
    statement := "PyEval_SetProfile satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2512-2519"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_SetProfile_L2512_spec
    thm := some ``c_Python_ceval_c_PyEval_SetProfile_L2512_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SetProfileAllThreads-L2522"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_SetProfileAllThreads"]
    statement := "PyEval_SetProfileAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2522-2529"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_spec
    thm := some ``c_Python_ceval_c_PyEval_SetProfileAllThreads_L2522_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SetTrace-L2532"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_SetTrace"]
    statement := "PyEval_SetTrace satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2532-2539"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_SetTrace_L2532_spec
    thm := some ``c_Python_ceval_c_PyEval_SetTrace_L2532_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SetTraceAllThreads-L2542"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_SetTraceAllThreads"]
    statement := "PyEval_SetTraceAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2542-2549"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_spec
    thm := some ``c_Python_ceval_c_PyEval_SetTraceAllThreads_L2542_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SetCoroutineOriginTrackingDepth-L2552"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_SetCoroutineOriginTrackingDepth"]
    statement := "_PyEval_SetCoroutineOriginTrackingDepth satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2552-2561"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_spec
    thm := some ``c_Python_ceval_c__PyEval_SetCoroutineOriginTrackingDepth_L2552_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetCoroutineOriginTrackingDepth-L2565"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetCoroutineOriginTrackingDepth"]
    statement := "_PyEval_GetCoroutineOriginTrackingDepth satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2565-2569"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_spec
    thm := some ``c_Python_ceval_c__PyEval_GetCoroutineOriginTrackingDepth_L2565_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetAsyncGenFirstiter-L2585"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetAsyncGenFirstiter"]
    statement := "_PyEval_GetAsyncGenFirstiter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2585-2589"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_spec
    thm := some ``c_Python_ceval_c__PyEval_GetAsyncGenFirstiter_L2585_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetAsyncGenFinalizer-L2605"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetAsyncGenFinalizer"]
    statement := "_PyEval_GetAsyncGenFinalizer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2605-2609"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_spec
    thm := some ``c_Python_ceval_c__PyEval_GetAsyncGenFinalizer_L2605_thm },
  { id := "c-wp-Python-ceval-c-PyEval-SliceIndex-L2949"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_SliceIndex"]
    statement := "_PyEval_SliceIndex satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2949-2955"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_SliceIndex_L2949_spec
    thm := some ``c_Python_ceval_c__PyEval_SliceIndex_L2949_thm },
  { id := "c-wp-Python-ceval-c-PyEval-UnpackIndices-L2982"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_UnpackIndices"]
    statement := "_PyEval_UnpackIndices satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:2982-2999"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_UnpackIndices_L2982_spec
    thm := some ``c_Python_ceval_c__PyEval_UnpackIndices_L2982_thm }
]

end PyLean.CWP.CWave11b
