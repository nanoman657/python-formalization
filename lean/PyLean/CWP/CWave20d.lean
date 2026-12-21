import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pystate.c:2469-2474` (`interp_for_stop_the_world`). -/
def c_Python_pystate_c_interp_for_stop_the_world_L2469_fn : CFunc :=
  { name := "interp_for_stop_the_world"
    pyFile := "Python/pystate.c"
    lineStart := 2469
    lineEnd := 2474
    params := ["stw"]
    body := (.ret (.ite (.field (.var "stw") "is_global") (.call "PyInterpreterState_Head" []) (.binop .sub (.var "stw") (.opaque "OffsetOfExpr" [])))) }

def c_Python_pystate_c_interp_for_stop_the_world_L2469_spec : Prop :=
  ∀ (h : CHeap) (o_stw : Nat),
    callCFuncRet c_Python_pystate_c_interp_for_stop_the_world_L2469_fn [(CVal.ptr o_stw)] h = (if ((h.fields o_stw "is_global")).truthy then ((defaultCEnv "PyInterpreterState_Head" [] h).1, (defaultCEnv "PyInterpreterState_Head" [] h).2) else ((evalBinOp .sub (CVal.ptr o_stw) (CVal.opaque "OffsetOfExpr" [])), h)).1

theorem c_Python_pystate_c_interp_for_stop_the_world_L2469_thm : c_Python_pystate_c_interp_for_stop_the_world_L2469_spec := by unfold c_Python_pystate_c_interp_for_stop_the_world_L2469_spec c_Python_pystate_c_interp_for_stop_the_world_L2469_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2739-2745` (`_Py_GetThreadLocal_Addr`). -/
def c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_fn : CFunc :=
  { name := "_Py_GetThreadLocal_Addr"
    pyFile := "Python/pystate.c"
    lineStart := 2739
    lineEnd := 2745
    params := []
    body := (.ret (.unop .addr (.var "_Py_tss_tstate"))) }

def c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_fn [] h = (evalUnOp .addr CVal.null)

theorem c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_thm : c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_spec := by unfold c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_spec c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2944-2963` (`_PyGILState_SetTstate`). -/
def c_Python_pystate_c__PyGILState_SetTstate_L2944_fn : CFunc :=
  { name := "_PyGILState_SetTstate"
    pyFile := "Python/pystate.c"
    lineStart := 2944
    lineEnd := 2963
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "tstate") "interp") (.int 0))])) (.seq (.ifElse (.unop .not (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")])) (.ret .void) .nop) (.seq (.assignLocal "runtime" (.field (.field (.var "tstate") "interp") "runtime")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "runtime") "gilstate") "autoInterpreterState") (.field (.var "tstate") "interp"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "gilstate_get" []) (.var "tstate"))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "gilstate_counter") (.int 1))])))))))) }

def c_Python_pystate_c__PyGILState_SetTstate_L2944_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).1)).truthy = true → (callCFuncRet c_Python_pystate_c__PyGILState_SetTstate_L2944_fn [(CVal.ptr o_tstate)] h = CVal.void)) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).1)).truthy = false → ((callCFuncHeap c_Python_pystate_c__PyGILState_SetTstate_L2944_fn [(CVal.ptr o_tstate)] h).fields = ((defaultCEnv "gilstate_get" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).2).fields ∧ (callCFuncHeap c_Python_pystate_c__PyGILState_SetTstate_L2944_fn [(CVal.ptr o_tstate)] h).exc = ((defaultCEnv "gilstate_get" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).2).exc))

theorem c_Python_pystate_c__PyGILState_SetTstate_L2944_thm : c_Python_pystate_c__PyGILState_SetTstate_L2944_spec := by unfold c_Python_pystate_c__PyGILState_SetTstate_L2944_spec c_Python_pystate_c__PyGILState_SetTstate_L2944_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2980-2994` (`PyGILState_Check`). -/
def c_Python_pystate_c_PyGILState_Check_L2980_fn : CFunc :=
  { name := "PyGILState_Check"
    pyFile := "Python/pystate.c"
    lineStart := 2980
    lineEnd := 2994
    params := []
    body := (.seq (.assignLocal "runtime" (.unop .addr (.var "_PyRuntime"))) (.seq (.ifElse (.unop .not (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.field (.var "runtime") "gilstate") "check_enabled"))])) (.ret (.int 1)) .nop) (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tcur" "gilstate_get" []) (.ret (.binop .eq (.var "tstate") (.var "tcur")))))))) }

def c_Python_pystate_c_PyGILState_Check_L2980_spec : Prop :=
  ∀ (h : CHeap),
    (((evalUnOp .not (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).1)).truthy = true → (callCFuncRet c_Python_pystate_c_PyGILState_Check_L2980_fn [] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "current_fast_get" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyGILState_Check_L2980_fn [] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "current_fast_get" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyGILState_Check_L2980_fn [] h = (evalBinOp .eq (defaultCEnv "current_fast_get" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).2).1 (defaultCEnv "gilstate_get" [] (defaultCEnv "current_fast_get" [] (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "gilstate") "check_enabled"))] h).2).2).1)))

theorem c_Python_pystate_c_PyGILState_Check_L2980_thm : c_Python_pystate_c_PyGILState_Check_L2980_spec := by unfold c_Python_pystate_c_PyGILState_Check_L2980_spec c_Python_pystate_c_PyGILState_Check_L2980_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:3229-3238` (`_PyThreadState_PushFrame`). -/
def c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn : CFunc :=
  { name := "_PyThreadState_PushFrame"
    pyFile := "Python/pystate.c"
    lineStart := 3229
    lineEnd := 3238
    params := ["tstate", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "size") (.binop .div (.int 2147483647) (.opaque "sizeof_PyObject__" [])))])) (.seq (.ifElse (.call "_PyThreadState_HasStackSpace" [(.var "tstate"), (.var "size")]) (.seq (.assignLocal "res" (.field (.var "tstate") "datastack_top")) (.seq (.assignField (.var "tstate") "datastack_top" (.binop .add (.field (.var "tstate") "datastack_top") (.var "size"))) (.ret (.var "res")))) .nop) (.ret (.call "push_chunk" [(.var "tstate"), (.var "size")])))) }

def c_Python_pystate_c__PyThreadState_PushFrame_L3229_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_size : CVal),
    (((defaultCEnv "_PyThreadState_HasStackSpace" [(CVal.ptr o_tstate), a_size] h).1).truthy = true → ((callCFuncHeap c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn [(CVal.ptr o_tstate), a_size] h).fields o_tstate "datastack_top" = (evalBinOp .add ((defaultCEnv "_PyThreadState_HasStackSpace" [(CVal.ptr o_tstate), a_size] h).2.fields o_tstate "datastack_top") a_size) ∧ (∀ f' : String, f' ≠ "datastack_top" → (callCFuncHeap c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn [(CVal.ptr o_tstate), a_size] h).fields o_tstate f' = h.fields o_tstate f') ∧ callCFuncRet c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn [(CVal.ptr o_tstate), a_size] h = ((defaultCEnv "_PyThreadState_HasStackSpace" [(CVal.ptr o_tstate), a_size] h).2.fields o_tstate "datastack_top"))) ∧
    (((defaultCEnv "_PyThreadState_HasStackSpace" [(CVal.ptr o_tstate), a_size] h).1).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn [(CVal.ptr o_tstate), a_size] h = (defaultCEnv "push_chunk" [(CVal.ptr o_tstate), a_size] (defaultCEnv "_PyThreadState_HasStackSpace" [(CVal.ptr o_tstate), a_size] h).2).1))

theorem c_Python_pystate_c__PyThreadState_PushFrame_L3229_thm : c_Python_pystate_c__PyThreadState_PushFrame_L3229_spec := by unfold c_Python_pystate_c__PyThreadState_PushFrame_L3229_spec c_Python_pystate_c__PyThreadState_PushFrame_L3229_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:102-115` (`PySys_GetAttrString`). -/
def c_Python_sysmodule_c_PySys_GetAttrString_L102_fn : CFunc :=
  { name := "PySys_GetAttrString"
    pyFile := "Python/sysmodule.c"
    lineStart := 102
    lineEnd := 115
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sysdict" (.field (.field (.var "tstate") "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no sys module")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemStringRef" [(.var "sysdict"), (.var "name"), (.unop .addr (.var "value"))]) (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "lost sys.%s"), (.var "name")])) .nop) (.ret (.var "value")))))) }

def c_Python_sysmodule_c_PySys_GetAttrString_L102_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetAttrString_L102_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetAttrString_L102_fn [a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_GetItemStringRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_GetAttrString_L102_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_PySys_GetAttrString_L102_fn [a_name] h = CVal.null)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_GetItemStringRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_GetAttrString_L102_fn [a_name] h = CVal.null))

theorem c_Python_sysmodule_c_PySys_GetAttrString_L102_thm : c_Python_sysmodule_c_PySys_GetAttrString_L102_spec := by unfold c_Python_sysmodule_c_PySys_GetAttrString_L102_spec c_Python_sysmodule_c_PySys_GetAttrString_L102_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:195-214` (`unbind_tstate`). -/
def c_Python_pystate_c_unbind_tstate_L195_fn : CFunc :=
  { name := "unbind_tstate"
    pyFile := "Python/pystate.c"
    lineStart := 195
    lineEnd := 214
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "tstate_is_bound" [(.var "tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "tstate") "thread_id") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "tstate") "native_thread_id") (.int 0))])) (.assignField (.field (.var "tstate") "_status") "unbound" (.int 1)))))) }

def c_Python_pystate_c_unbind_tstate_L195_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_pystate_c_unbind_tstate_L195_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2 ((defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2.fields o_tstate "_status") "unbound" (CVal.int 1))).fields ∧
    (callCFuncHeap c_Python_pystate_c_unbind_tstate_L195_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2 ((defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2.fields o_tstate "_status") "unbound" (CVal.int 1))).exc

theorem c_Python_pystate_c_unbind_tstate_L195_thm : c_Python_pystate_c_unbind_tstate_L195_spec := by unfold c_Python_pystate_c_unbind_tstate_L195_spec c_Python_pystate_c_unbind_tstate_L195_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:255-265` (`unbind_gilstate_tstate`). -/
def c_Python_pystate_c_unbind_gilstate_tstate_L255_fn : CFunc :=
  { name := "unbind_gilstate_tstate"
    pyFile := "Python/pystate.c"
    lineStart := 255
    lineEnd := 265
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "tstate_is_bound" [(.var "tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "tstate") "_status") "bound_gilstate")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "tstate") (.call "gilstate_get" []))])) (.seq (.exprStmt (.call "gilstate_clear" [])) (.assignField (.field (.var "tstate") "_status") "bound_gilstate" (.int 0))))))) }

def c_Python_pystate_c_unbind_gilstate_tstate_L255_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_pystate_c_unbind_gilstate_tstate_L255_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal (defaultCEnv "gilstate_clear" [] (defaultCEnv "gilstate_get" [] (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2).2).2 ((defaultCEnv "gilstate_clear" [] (defaultCEnv "gilstate_get" [] (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2).2).2.fields o_tstate "_status") "bound_gilstate" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_pystate_c_unbind_gilstate_tstate_L255_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal (defaultCEnv "gilstate_clear" [] (defaultCEnv "gilstate_get" [] (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2).2).2 ((defaultCEnv "gilstate_clear" [] (defaultCEnv "gilstate_get" [] (defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] h).2).2).2.fields o_tstate "_status") "bound_gilstate" (CVal.int 0))).exc

theorem c_Python_pystate_c_unbind_gilstate_tstate_L255_thm : c_Python_pystate_c_unbind_gilstate_tstate_L255_spec := by unfold c_Python_pystate_c_unbind_gilstate_tstate_L255_spec c_Python_pystate_c_unbind_gilstate_tstate_L255_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:450-465` (`alloc_interpreter`). -/
def c_Python_pystate_c_alloc_interpreter_L450_fn : CFunc :=
  { name := "alloc_interpreter"
    pyFile := "Python/pystate.c"
    lineStart := 450
    lineEnd := 465
    params := []
    body := (.seq (.assignLocal "alignment" (.opaque "sizeof_PyInterpreterState" [])) (.seq (.assignLocal "allocsize" (.binop .sub (.binop .add (.binop .add (.opaque "sizeof_PyInterpreterState" []) (.opaque "sizeof_void__" [])) (.var "alignment")) (.int 1))) (.seq (.callAssign "mem" "PyMem_RawCalloc" [(.int 1), (.var "allocsize")]) (.seq (.ifElse (.binop .eq (.var "mem") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "ptr" (.binop .band (.binop .add (.binop .add (.var "mem") (.opaque "sizeof_void__" [])) (.binop .sub (.var "alignment") (.int 1))) (.unop .bnot (.binop .sub (.var "alignment") (.int 1))))) (.seq (.assignIndex (.var "ptr") (.unop .neg (.int 1)) (.var "mem")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.var "ptr") (.binop .sub (.var "alignment") (.int 1))))])) (.ret (.var "ptr"))))))))) }

def c_Python_pystate_c_alloc_interpreter_L450_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .add (CVal.opaque "sizeof_PyInterpreterState" []) (CVal.opaque "sizeof_void__" [])) (CVal.opaque "sizeof_PyInterpreterState" [])) (CVal.int 1))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_alloc_interpreter_L450_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .add (CVal.opaque "sizeof_PyInterpreterState" []) (CVal.opaque "sizeof_void__" [])) (CVal.opaque "sizeof_PyInterpreterState" [])) (CVal.int 1))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_alloc_interpreter_L450_fn [] h = (evalBinOp .band (evalBinOp .add (evalBinOp .add (defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .add (CVal.opaque "sizeof_PyInterpreterState" []) (CVal.opaque "sizeof_void__" [])) (CVal.opaque "sizeof_PyInterpreterState" [])) (CVal.int 1))] h).1 (CVal.opaque "sizeof_void__" [])) (evalBinOp .sub (CVal.opaque "sizeof_PyInterpreterState" []) (CVal.int 1))) (evalUnOp .bnot (evalBinOp .sub (CVal.opaque "sizeof_PyInterpreterState" []) (CVal.int 1))))))

theorem c_Python_pystate_c_alloc_interpreter_L450_thm : c_Python_pystate_c_alloc_interpreter_L450_spec := by unfold c_Python_pystate_c_alloc_interpreter_L450_spec c_Python_pystate_c_alloc_interpreter_L450_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:468-497` (`free_interpreter`). -/
def c_Python_pystate_c_free_interpreter_L468_fn : CFunc :=
  { name := "free_interpreter"
    pyFile := "Python/pystate.c"
    lineStart := 468
    lineEnd := 497
    params := ["interp"]
    body := (.ifElse (.binop .ne (.var "interp") (.unop .addr (.field (.var "_PyRuntime") "_main_interpreter"))) (.seq (.ifElse (.call "_PyMem_obmalloc_state_on_heap" [(.var "interp")]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.field (.var "interp") "obmalloc")])) (.assignField (.var "interp") "obmalloc" (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.var "interp") (.binop .sub (.opaque "sizeof_PyInterpreterState" []) (.int 1))))])) (.exprStmt (.call "PyMem_RawFree" [(.index (.var "interp") (.unop .neg (.int 1)))])))) .nop) }

def c_Python_pystate_c_free_interpreter_L468_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .ne (CVal.ptr o_interp) (evalUnOp .addr (fieldVal h CVal.null "_main_interpreter")))).truthy = true → ((defaultCEnv "_PyMem_obmalloc_state_on_heap" [(CVal.ptr o_interp)] h).1).truthy = true → ((callCFuncHeap c_Python_pystate_c_free_interpreter_L468_fn [(CVal.ptr o_interp)] h).fields o_interp "obmalloc" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "obmalloc" → (callCFuncHeap c_Python_pystate_c_free_interpreter_L468_fn [(CVal.ptr o_interp)] h).fields o_interp f' = h.fields o_interp f'))) ∧
    (((evalBinOp .ne (CVal.ptr o_interp) (evalUnOp .addr (fieldVal h CVal.null "_main_interpreter")))).truthy = true → ((defaultCEnv "_PyMem_obmalloc_state_on_heap" [(CVal.ptr o_interp)] h).1).truthy = false → ((callCFuncHeap c_Python_pystate_c_free_interpreter_L468_fn [(CVal.ptr o_interp)] h).fields = ((defaultCEnv "_PyMem_obmalloc_state_on_heap" [(CVal.ptr o_interp)] h).2).fields ∧ (callCFuncHeap c_Python_pystate_c_free_interpreter_L468_fn [(CVal.ptr o_interp)] h).exc = ((defaultCEnv "_PyMem_obmalloc_state_on_heap" [(CVal.ptr o_interp)] h).2).exc)) ∧
    (((evalBinOp .ne (CVal.ptr o_interp) (evalUnOp .addr (fieldVal h CVal.null "_main_interpreter")))).truthy = false → ((callCFuncHeap c_Python_pystate_c_free_interpreter_L468_fn [(CVal.ptr o_interp)] h) = h))

theorem c_Python_pystate_c_free_interpreter_L468_thm : c_Python_pystate_c_free_interpreter_L468_spec := by unfold c_Python_pystate_c_free_interpreter_L468_spec c_Python_pystate_c_free_interpreter_L468_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:1503-1520` (`free_threadstate`). -/
def c_Python_pystate_c_free_threadstate_L1503_fn : CFunc :=
  { name := "free_threadstate"
    pyFile := "Python/pystate.c"
    lineStart := 1503
    lineEnd := 1520
    params := ["tstate"]
    body := (.seq (.assignLocal "interp" (.field (.field (.var "tstate") "base") "interp")) (.ifElse (.binop .eq (.var "tstate") (.unop .addr (.field (.var "interp") "_initial_thread"))) (.seq (.exprStmt (.call "reset_threadstate" [(.var "tstate")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "interp") "threads") "preallocated") (.int 0))])) (.exprStmt (.call "_Py_atomic_store_ptr" [(.unop .addr (.field (.field (.var "interp") "threads") "preallocated")), (.var "tstate")])))) (.exprStmt (.call "PyMem_RawFree" [(.var "tstate")])))) }

def c_Python_pystate_c_free_threadstate_L1503_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .eq (CVal.ptr o_tstate) (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "base") "interp") "_initial_thread")))).truthy = true → ((callCFuncHeap c_Python_pystate_c_free_threadstate_L1503_fn [(CVal.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_atomic_store_ptr" [(evalUnOp .addr (fieldVal (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2 (fieldVal (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2 (fieldVal h (h.fields o_tstate "base") "interp") "threads") "preallocated")), (CVal.ptr o_tstate)] (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2).2).fields ∧ (callCFuncHeap c_Python_pystate_c_free_threadstate_L1503_fn [(CVal.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_atomic_store_ptr" [(evalUnOp .addr (fieldVal (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2 (fieldVal (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2 (fieldVal h (h.fields o_tstate "base") "interp") "threads") "preallocated")), (CVal.ptr o_tstate)] (defaultCEnv "reset_threadstate" [(CVal.ptr o_tstate)] h).2).2).exc)) ∧
    (((evalBinOp .eq (CVal.ptr o_tstate) (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "base") "interp") "_initial_thread")))).truthy = false → ((callCFuncHeap c_Python_pystate_c_free_threadstate_L1503_fn [(CVal.ptr o_tstate)] h) = h))

theorem c_Python_pystate_c_free_threadstate_L1503_thm : c_Python_pystate_c_free_threadstate_L1503_spec := by unfold c_Python_pystate_c_free_threadstate_L1503_spec c_Python_pystate_c_free_threadstate_L1503_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:1637-1648` (`add_threadstate`). -/
def c_Python_pystate_c_add_threadstate_L1637_fn : CFunc :=
  { name := "add_threadstate"
    pyFile := "Python/pystate.c"
    lineStart := 1637
    lineEnd := 1648
    params := ["interp", "tstate", "next"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "interp") "threads") "head") (.var "tstate"))])) (.seq (.ifElse (.binop .ne (.var "next") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "next") "prev") (.int 0)) (.binop .eq (.field (.var "next") "prev") (.var "tstate")))])) (.assignField (.var "next") "prev" (.var "tstate"))) .nop) (.seq (.assignField (.var "tstate") "next" (.var "next")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "prev") (.int 0))])) (.assignField (.field (.var "interp") "threads") "head" (.var "tstate")))))) }

def c_Python_pystate_c_add_threadstate_L1637_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (o_tstate : Nat) (o_next : Nat),
    (((evalBinOp .ne (CVal.ptr o_next) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_add_threadstate_L1637_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), (CVal.ptr o_next)] h).fields = ((setFieldVal ((h.setField o_next "prev" (CVal.ptr o_tstate)).setField o_tstate "next" (CVal.ptr o_next)) (((h.setField o_next "prev" (CVal.ptr o_tstate)).setField o_tstate "next" (CVal.ptr o_next)).fields o_interp "threads") "head" (CVal.ptr o_tstate))).fields ∧ (callCFuncHeap c_Python_pystate_c_add_threadstate_L1637_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), (CVal.ptr o_next)] h).exc = ((setFieldVal ((h.setField o_next "prev" (CVal.ptr o_tstate)).setField o_tstate "next" (CVal.ptr o_next)) (((h.setField o_next "prev" (CVal.ptr o_tstate)).setField o_tstate "next" (CVal.ptr o_next)).fields o_interp "threads") "head" (CVal.ptr o_tstate))).exc)) ∧
    (((evalBinOp .ne (CVal.ptr o_next) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c_add_threadstate_L1637_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), (CVal.ptr o_next)] h).fields = ((setFieldVal (h.setField o_tstate "next" (CVal.ptr o_next)) ((h.setField o_tstate "next" (CVal.ptr o_next)).fields o_interp "threads") "head" (CVal.ptr o_tstate))).fields ∧ (callCFuncHeap c_Python_pystate_c_add_threadstate_L1637_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), (CVal.ptr o_next)] h).exc = ((setFieldVal (h.setField o_tstate "next" (CVal.ptr o_next)) ((h.setField o_tstate "next" (CVal.ptr o_next)).fields o_interp "threads") "head" (CVal.ptr o_tstate))).exc))

theorem c_Python_pystate_c_add_threadstate_L1637_thm : c_Python_pystate_c_add_threadstate_L1637_spec := by unfold c_Python_pystate_c_add_threadstate_L1637_spec c_Python_pystate_c_add_threadstate_L1637_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2158-2170` (`PyThreadState_GetFrame`). -/
def c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn : CFunc :=
  { name := "PyThreadState_GetFrame"
    pyFile := "Python/pystate.c"
    lineStart := 2158
    lineEnd := 2170
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.callAssign "f" "_PyThreadState_GetFrame" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "frame" "_PyFrame_GetFrameObject" [(.var "f")]) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ret (.call "__cwp_Py_XNewRef" [(.var "frame")]))))))) }

def c_Python_pystate_c_PyThreadState_GetFrame_L2158_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn [a_tstate] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn [a_tstate] h).exc = none ∧ callCFuncRet c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn [a_tstate] h = (defaultCEnv "__cwp_Py_XNewRef" [(defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).1] ((defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).2.setExc none)).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn [a_tstate] h = (defaultCEnv "__cwp_Py_XNewRef" [(defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).1] (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1] (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2).2).1))

theorem c_Python_pystate_c_PyThreadState_GetFrame_L2158_thm : c_Python_pystate_c_PyThreadState_GetFrame_L2158_spec := by unfold c_Python_pystate_c_PyThreadState_GetFrame_L2158_spec c_Python_pystate_c_PyThreadState_GetFrame_L2158_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:2286-2293` (`sys__stats_on_impl`). -/
def c_Python_sysmodule_c_sys__stats_on_impl_L2286_fn : CFunc :=
  { name := "sys__stats_on_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2286
    lineEnd := 2293
    params := ["module"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_StatsOn" []) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys__stats_on_impl_L2286_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_StatsOn" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys__stats_on_impl_L2286_fn [a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_StatsOn" [] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys__stats_on_impl_L2286_fn [a_module] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys__stats_on_impl_L2286_thm : c_Python_sysmodule_c_sys__stats_on_impl_L2286_spec := by unfold c_Python_sysmodule_c_sys__stats_on_impl_L2286_spec c_Python_sysmodule_c_sys__stats_on_impl_L2286_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:2302-2307` (`sys__stats_off_impl`). -/
def c_Python_sysmodule_c_sys__stats_off_impl_L2302_fn : CFunc :=
  { name := "sys__stats_off_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2302
    lineEnd := 2307
    params := ["module"]
    body := (.seq (.exprStmt (.call "_Py_StatsOff" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys__stats_off_impl_L2302_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__stats_off_impl_L2302_fn [a_module] h = (evalUnOp .addr (CVal.opaque "Py_None" []))

theorem c_Python_sysmodule_c_sys__stats_off_impl_L2302_thm : c_Python_sysmodule_c_sys__stats_off_impl_L2302_spec := by unfold c_Python_sysmodule_c_sys__stats_off_impl_L2302_spec c_Python_sysmodule_c_sys__stats_off_impl_L2302_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:2316-2321` (`sys__stats_clear_impl`). -/
def c_Python_sysmodule_c_sys__stats_clear_impl_L2316_fn : CFunc :=
  { name := "sys__stats_clear_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2316
    lineEnd := 2321
    params := ["module"]
    body := (.seq (.exprStmt (.call "_Py_StatsClear" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys__stats_clear_impl_L2316_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__stats_clear_impl_L2316_fn [a_module] h = (evalUnOp .addr (CVal.opaque "Py_None" []))

theorem c_Python_sysmodule_c_sys__stats_clear_impl_L2316_thm : c_Python_sysmodule_c_sys__stats_clear_impl_L2316_spec := by unfold c_Python_sysmodule_c_sys__stats_clear_impl_L2316_spec c_Python_sysmodule_c_sys__stats_clear_impl_L2316_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:2333-2339` (`sys__stats_dump_impl`). -/
def c_Python_sysmodule_c_sys__stats_dump_impl_L2333_fn : CFunc :=
  { name := "sys__stats_dump_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2333
    lineEnd := 2339
    params := ["module"]
    body := (.seq (.callAssign "res" "_Py_PrintSpecializationStats" [(.int 1)]) (.seq (.exprStmt (.call "_Py_StatsClear" [])) (.ret (.var "res")))) }

def c_Python_sysmodule_c_sys__stats_dump_impl_L2333_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__stats_dump_impl_L2333_fn [a_module] h = (defaultCEnv "_Py_PrintSpecializationStats" [(CVal.int 1)] h).1

theorem c_Python_sysmodule_c_sys__stats_dump_impl_L2333_thm : c_Python_sysmodule_c_sys__stats_dump_impl_L2333_spec := by unfold c_Python_sysmodule_c_sys__stats_dump_impl_L2333_spec c_Python_sysmodule_c_sys__stats_dump_impl_L2333_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:2898-2910` (`sys_get_lazy_imports_impl`). -/
def c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn : CFunc :=
  { name := "sys_get_lazy_imports_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2898
    lineEnd := 2910
    params := ["module"]
    body := (.switch (.call "PyImport_GetLazyImportsMode" []) [(0, (.ret (.call "PyUnicode_FromString" [(.str "normal")]))), (1, (.ret (.call "PyUnicode_FromString" [(.str "all")])))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "unknown lazy imports mode")])) (.ret (.int 0)))) }

def c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    ((defaultCEnv "PyImport_GetLazyImportsMode" [] h).1 = CVal.int 0 → (callCFuncRet c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn [a_module] h = (defaultCEnv "PyUnicode_FromString" [(CVal.str "normal")] (defaultCEnv "PyImport_GetLazyImportsMode" [] h).2).1)) ∧
    ((defaultCEnv "PyImport_GetLazyImportsMode" [] h).1 = CVal.int 1 → (callCFuncRet c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn [a_module] h = (defaultCEnv "PyUnicode_FromString" [(CVal.str "all")] (defaultCEnv "PyImport_GetLazyImportsMode" [] h).2).1)) ∧
    ((∀ k ∈ [0, 1], (defaultCEnv "PyImport_GetLazyImportsMode" [] h).1 ≠ CVal.int k) → ((callCFuncHeap c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn [a_module] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn [a_module] h = (CVal.int 0)))

theorem c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_thm : c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_spec := by unfold c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_spec c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:4583-4594` (`sys_pyfile_write_unicode`). -/
def c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_fn : CFunc :=
  { name := "sys_pyfile_write_unicode"
    pyFile := "Python/sysmodule.c"
    lineStart := 4583
    lineEnd := 4594
    params := ["unicode", "file"]
    body := (.seq (.ifElse (.binop .eq (.var "file") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "PyObject_CallMethodOneArg" [(.var "file"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (.var "unicode")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))))))) }

def c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_file : CVal),
    (((evalBinOp .eq a_file (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_fn [a_unicode, a_file] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_file (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), a_unicode] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_fn [a_unicode, a_file] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_file (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), a_unicode] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_fn [a_unicode, a_file] h = (CVal.int 0)))

theorem c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_thm : c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_spec := by unfold c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_spec c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:4667-4674` (`PySys_WriteStdout`). -/
def c_Python_sysmodule_c_PySys_WriteStdout_L4667_fn : CFunc :=
  { name := "PySys_WriteStdout"
    pyFile := "Python/sysmodule.c"
    lineStart := 4667
    lineEnd := 4674
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "sys_write" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), (.var "stdout"), (.var "format"), (.var "va")])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_sysmodule_c_PySys_WriteStdout_L4667_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (callCFuncHeap c_Python_sysmodule_c_PySys_WriteStdout_L4667_fn [a_format] h).fields = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_write" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_PySys_WriteStdout_L4667_fn [a_format] h).exc = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_write" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).exc

theorem c_Python_sysmodule_c_PySys_WriteStdout_L4667_thm : c_Python_sysmodule_c_PySys_WriteStdout_L4667_spec := by unfold c_Python_sysmodule_c_PySys_WriteStdout_L4667_spec c_Python_sysmodule_c_PySys_WriteStdout_L4667_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:4677-4684` (`PySys_WriteStderr`). -/
def c_Python_sysmodule_c_PySys_WriteStderr_L4677_fn : CFunc :=
  { name := "PySys_WriteStderr"
    pyFile := "Python/sysmodule.c"
    lineStart := 4677
    lineEnd := 4684
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "sys_write" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), (.var "stderr"), (.var "format"), (.var "va")])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_sysmodule_c_PySys_WriteStderr_L4677_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (callCFuncHeap c_Python_sysmodule_c_PySys_WriteStderr_L4677_fn [a_format] h).fields = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_write" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_PySys_WriteStderr_L4677_fn [a_format] h).exc = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_write" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).exc

theorem c_Python_sysmodule_c_PySys_WriteStderr_L4677_thm : c_Python_sysmodule_c_PySys_WriteStderr_L4677_spec := by unfold c_Python_sysmodule_c_PySys_WriteStderr_L4677_spec c_Python_sysmodule_c_PySys_WriteStderr_L4677_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:4710-4717` (`PySys_FormatStdout`). -/
def c_Python_sysmodule_c_PySys_FormatStdout_L4710_fn : CFunc :=
  { name := "PySys_FormatStdout"
    pyFile := "Python/sysmodule.c"
    lineStart := 4710
    lineEnd := 4717
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "sys_format" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), (.var "stdout"), (.var "format"), (.var "va")])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_sysmodule_c_PySys_FormatStdout_L4710_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (callCFuncHeap c_Python_sysmodule_c_PySys_FormatStdout_L4710_fn [a_format] h).fields = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_format" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_PySys_FormatStdout_L4710_fn [a_format] h).exc = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_format" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stdout") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).exc

theorem c_Python_sysmodule_c_PySys_FormatStdout_L4710_thm : c_Python_sysmodule_c_PySys_FormatStdout_L4710_spec := by unfold c_Python_sysmodule_c_PySys_FormatStdout_L4710_spec c_Python_sysmodule_c_PySys_FormatStdout_L4710_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:4720-4727` (`PySys_FormatStderr`). -/
def c_Python_sysmodule_c_PySys_FormatStderr_L4720_fn : CFunc :=
  { name := "PySys_FormatStderr"
    pyFile := "Python/sysmodule.c"
    lineStart := 4720
    lineEnd := 4727
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.exprStmt (.call "sys_format" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), (.var "stderr"), (.var "format"), (.var "va")])) (.exprStmt (.call "__builtin_va_end" [(.var "va")])))) }

def c_Python_sysmodule_c_PySys_FormatStderr_L4720_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (callCFuncHeap c_Python_sysmodule_c_PySys_FormatStderr_L4720_fn [a_format] h).fields = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_format" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_PySys_FormatStderr_L4720_fn [a_format] h).exc = ((defaultCEnv "__builtin_va_end" [CVal.null] (defaultCEnv "sys_format" [(evalUnOp .addr (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 (fieldVal (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_stderr") "_ascii") "ob_base")), CVal.null, a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).2).2).exc

theorem c_Python_sysmodule_c_PySys_FormatStderr_L4720_thm : c_Python_sysmodule_c_PySys_FormatStderr_L4720_spec := by unfold c_Python_sysmodule_c_PySys_FormatStderr_L4720_spec c_Python_sysmodule_c_PySys_FormatStderr_L4720_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:137-146` (`PySys_GetOptionalAttrString`). -/
def c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_fn : CFunc :=
  { name := "PySys_GetOptionalAttrString"
    pyFile := "Python/sysmodule.c"
    lineStart := 137
    lineEnd := 146
    params := ["name", "value"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sysdict" (.field (.field (.var "tstate") "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.ret (.call "PyDict_GetItemStringRef" [(.var "sysdict"), (.var "name"), (.var "value")]))))) }

def c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_value : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_fn [a_name, a_value] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_fn [a_name, a_value] h = (defaultCEnv "PyDict_GetItemStringRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "sysdict"), a_name, a_value] (defaultCEnv "_PyThreadState_GET" [] h).2).1))

theorem c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_thm : c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_spec := by unfold c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_spec c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:170-189` (`sys_set_object`). -/
def c_Python_sysmodule_c_sys_set_object_L170_fn : CFunc :=
  { name := "sys_set_object"
    pyFile := "Python/sysmodule.c"
    lineStart := 170
    lineEnd := 189
    params := ["interp", "key", "v"]
    body := (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "sd" (.field (.var "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sd") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no sys module")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_Pop" [(.var "sd"), (.var "key"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) (.ret (.call "PyDict_SetItem" [(.var "sd"), (.var "key"), (.var "v")])))))) }

def c_Python_sysmodule_c_sys_set_object_L170_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_key : CVal) (a_v : CVal),
    (((evalBinOp .eq a_key (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_key (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_interp "sysdict") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_key (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_interp "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq a_v (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PyDict_Pop" [(h.fields o_interp "sysdict"), a_key, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_key (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_interp "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq a_v (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PyDict_Pop" [(h.fields o_interp "sysdict"), a_key, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_key (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_interp "sysdict") (CVal.int 0))).truthy = false → ((evalBinOp .eq a_v (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_set_object_L170_fn [(CVal.ptr o_interp), a_key, a_v] h = (defaultCEnv "PyDict_SetItem" [(h.fields o_interp "sysdict"), a_key, a_v] h).1))

theorem c_Python_sysmodule_c_sys_set_object_L170_thm : c_Python_sysmodule_c_sys_set_object_L170_spec := by unfold c_Python_sysmodule_c_sys_set_object_L170_spec c_Python_sysmodule_c_sys_set_object_L170_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:847-855` (`sys_exception_impl`). -/
def c_Python_sysmodule_c_sys_exception_impl_L847_fn : CFunc :=
  { name := "sys_exception_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 847
    lineEnd := 855
    params := ["module"]
    body := (.seq (.callAssign "err_info" "_PyErr_GetTopmostException" [(.call "_PyThreadState_GET" [])]) (.seq (.ifElse (.binop .ne (.field (.var "err_info") "exc_value") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "err_info") "exc_value")])) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys_exception_impl_L847_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "exc_value") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_exception_impl_L847_fn [a_module] h = (defaultCEnv "_Py_NewRef" [(fieldVal (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "exc_value")] (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "exc_value") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_exception_impl_L847_fn [a_module] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_exception_impl_L847_thm : c_Python_sysmodule_c_sys_exception_impl_L847_spec := by unfold c_Python_sysmodule_c_sys_exception_impl_L847_spec c_Python_sysmodule_c_sys_exception_impl_L847_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:926-931` (`get_utf8_unicode`). -/
def c_Python_sysmodule_c_get_utf8_unicode_L926_fn : CFunc :=
  { name := "get_utf8_unicode"
    pyFile := "Python/sysmodule.c"
    lineStart := 926
    lineEnd := 931
    params := []
    body := (.seq (.assignLocal "ret" (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_utf_8") "_ascii") "ob_base"))) (.ret (.call "_Py_NewRef" [(.var "ret")]))) }

def c_Python_sysmodule_c_get_utf8_unicode_L926_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_sysmodule_c_get_utf8_unicode_L926_fn [] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_utf_8") "_ascii") "ob_base"))] h).1

theorem c_Python_sysmodule_c_get_utf8_unicode_L926_thm : c_Python_sysmodule_c_get_utf8_unicode_L926_spec := by unfold c_Python_sysmodule_c_get_utf8_unicode_L926_spec c_Python_sysmodule_c_get_utf8_unicode_L926_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:978-989` (`sys_getfilesystemencodeerrors_impl`). -/
def c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_fn : CFunc :=
  { name := "sys_getfilesystemencodeerrors_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 978
    lineEnd := 989
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.field (.var "config") "filesystem_errors"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "u") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "u"))])) (.ret (.var "u"))))))) }

def c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [(fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 "filesystem_errors"), (evalUnOp .neg (CVal.int 1))] (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_fn [a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [(fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 "filesystem_errors"), (evalUnOp .neg (CVal.int 1))] (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_fn [a_module] h = (defaultCEnv "PyUnicode_FromWideChar" [(fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 "filesystem_errors"), (evalUnOp .neg (CVal.int 1))] (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1))

theorem c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_thm : c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_spec := by unfold c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_spec c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:1355-1379` (`sys_setrecursionlimit_impl`). -/
def c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn : CFunc :=
  { name := "sys_setrecursionlimit_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1355
    lineEnd := 1379
    params := ["module", "new_limit"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.var "new_limit") (.int 1)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "recursion limit must be greater or equal than 1")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "depth" (.binop .sub (.field (.var "tstate") "py_recursion_limit") (.field (.var "tstate") "py_recursion_remaining"))) (.seq (.ifElse (.binop .ge (.var "depth") (.var "new_limit")) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_RecursionError"), (.str "cannot set the recursion limit to %i at the recursion depth %i: the limit is too"), (.var "new_limit"), (.var "depth")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_SetRecursionLimit" [(.var "new_limit")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_new_limit : CVal),
    (((evalBinOp .lt a_new_limit (CVal.int 1))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn [a_module, a_new_limit] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_new_limit (CVal.int 1))).truthy = false → ((evalBinOp .ge (evalBinOp .sub (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "py_recursion_limit") (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "py_recursion_remaining")) a_new_limit)).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn [a_module, a_new_limit] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_new_limit (CVal.int 1))).truthy = false → ((evalBinOp .ge (evalBinOp .sub (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "py_recursion_limit") (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "py_recursion_remaining")) a_new_limit)).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn [a_module, a_new_limit] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_thm : c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_spec := by unfold c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_spec c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_fn; c_wp_ext

/-- Mirror of `Python/sysmodule.c:1903-1909` (`sys_get_int_max_str_digits_impl`). -/
def c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_fn : CFunc :=
  { name := "sys_get_int_max_str_digits_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1903
    lineEnd := 1909
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "maxdigits" "_Py_atomic_load_int" [(.unop .addr (.field (.field (.var "interp") "long_state") "max_str_digits"))]) (.ret (.call "PyLong_FromLong" [(.var "maxdigits")])))) }

def c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_fn [a_module] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "_Py_atomic_load_int" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "long_state") "max_str_digits"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_Py_atomic_load_int" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "long_state") "max_str_digits"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1

theorem c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_thm : c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_spec := by unfold c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_spec c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:226-271` (`resolve_module_errcode`). -/
def c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_fn : CFunc :=
  { name := "resolve_module_errcode"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 226
    lineEnd := 271
    params := ["state", "errcode", "qid", "p_exctype", "p_msgobj"]
    body := (.seq (.assignLocal "exctype" (.int 0)) (.seq (.assignLocal "msg" (.int 0)) (.seq (.switch (.var "errcode") [] (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unsupported error code %d"), (.var "errcode")])) (.ret (.unop .neg (.int 1))))) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "exctype")) (.seq (.exprStmt (.var "msg")) (.ret (.int 0)))))))) }

def c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (i_errcode : Int) (a_qid : CVal) (a_p_exctype : CVal) (a_p_msgobj : CVal),
    ((callCFuncHeap c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_fn [a_state, (CVal.int i_errcode), a_qid, a_p_exctype, a_p_msgobj] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_fn [a_state, (CVal.int i_errcode), a_qid, a_p_exctype, a_p_msgobj] h = (evalUnOp .neg (CVal.int 1)))

theorem c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_thm : c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_spec := by unfold c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_spec c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:323-339` (`set_external_exc_types`). -/
def c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn : CFunc :=
  { name := "set_external_exc_types"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 323
    lineEnd := 339
    params := ["state", "emptyerror", "fullerror"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "state") "QueueEmpty") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "QueueFull") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueEmpty"))])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueFull"))])))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "QueueFull") (.int 0))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyObject_IsSubclass" [(.var "emptyerror"), (.field (.var "state") "QueueError")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyObject_IsSubclass" [(.var "fullerror"), (.field (.var "state") "QueueError")])])) (.seq (.assignField (.var "state") "QueueEmpty" (.call "__cwp_Py_NewRef" [(.var "emptyerror")])) (.seq (.assignField (.var "state") "QueueFull" (.call "__cwp_Py_NewRef" [(.var "fullerror")])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_emptyerror : Nat) (o_fullerror : Nat),
    (((evalBinOp .ne (h.fields o_state "QueueEmpty") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state "QueueEmpty" = (CVal.ptr o_emptyerror) ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state "QueueFull" = (CVal.ptr o_fullerror) ∧ (∀ f' : String, f' ≠ "QueueEmpty" → f' ≠ "QueueFull" → (callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_state "QueueEmpty") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state "QueueEmpty" = (CVal.ptr o_emptyerror) ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state "QueueFull" = (CVal.ptr o_fullerror) ∧ (∀ f' : String, f' ≠ "QueueEmpty" → f' ≠ "QueueFull" → (callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn [(CVal.ptr o_state), (CVal.ptr o_emptyerror), (CVal.ptr o_fullerror)] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_thm : c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_spec := by unfold c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_spec c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:360-394` (`handle_queue_error`). -/
def c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn : CFunc :=
  { name := "handle_queue_error"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 360
    lineEnd := 394
    params := ["err", "mod", "qid"]
    body := (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "err") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .eq (.var "err") (.unop .neg (.int 1))) (.binop .ne (.call "PyErr_Occurred" []) (.int 0)))])) (.seq (.switch (.var "err") [] (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "QueueError") (.int 0))])) (.seq (.assignLocal "exctype" (.int 0)) (.seq (.assignLocal "msg" (.int 0)) (.seq (.ifElse (.binop .lt (.call "resolve_module_errcode" [(.var "state"), (.var "err"), (.var "qid"), (.unop .addr (.var "exctype")), (.unop .addr (.var "msg"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "exc" "PyObject_CallOneArg" [(.var "exctype"), (.var "msg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")])) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "exctype"), (.var "exc")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])))))))))))) (.ret (.int 1)))))) }

def c_Modules__interpqueuesmodule_c_handle_queue_error_L360_spec : Prop :=
  ∀ (h : CHeap) (i_err : Int) (a_mod : CVal) (a_qid : CVal),
    (((evalBinOp .eq (CVal.int i_err) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn [(CVal.int i_err), a_mod, a_qid] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.int i_err) (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "resolve_module_errcode" [(defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).1, (CVal.int i_err), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn [(CVal.int i_err), a_mod, a_qid] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_err) (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "resolve_module_errcode" [(defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).1, (CVal.int i_err), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [(CVal.int 0), (CVal.int 0)] (defaultCEnv "resolve_module_errcode" [(defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).1, (CVal.int i_err), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn [(CVal.int i_err), a_mod, a_qid] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_err) (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "resolve_module_errcode" [(defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).1, (CVal.int i_err), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [(CVal.int 0), (CVal.int 0)] (defaultCEnv "resolve_module_errcode" [(defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).1, (CVal.int i_err), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "get_module_state" [a_mod] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn [(CVal.int i_err), a_mod, a_qid] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn [(CVal.int i_err), a_mod, a_qid] h = (CVal.int 1)))

theorem c_Modules__interpqueuesmodule_c_handle_queue_error_L360_thm : c_Modules__interpqueuesmodule_c_handle_queue_error_L360_spec := by unfold c_Modules__interpqueuesmodule_c_handle_queue_error_L360_spec c_Modules__interpqueuesmodule_c_handle_queue_error_L360_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:413-430` (`_queueitem_init`). -/
def c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn : CFunc :=
  { name := "_queueitem_init"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 413
    lineEnd := 430
    params := ["item", "interpid", "data", "unboundop"]
    body := (.seq (.ifElse (.binop .lt (.var "interpid") (.int 0)) (.callAssign "interpid" "_get_interpid" [(.var "data")]) (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "data") (.int 0)) (.binop .lt (.field (.var "data") "interpid") (.int 0))) (.binop .eq (.var "interpid") (.field (.var "data") "interpid")))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "check_unbound" [(.var "unboundop")])])) (.exprStmt (.opaque "compound_lit" [])))) }

def c_Modules__interpqueuesmodule_c__queueitem_init_L413_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal) (a_interpid : CVal) (o_data : Nat) (a_unboundop : CVal),
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn [a_item, a_interpid, (CVal.ptr o_data), a_unboundop] h).fields = ((defaultCEnv "check_unbound" [a_unboundop] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn [a_item, a_interpid, (CVal.ptr o_data), a_unboundop] h).exc = ((defaultCEnv "check_unbound" [a_unboundop] (defaultCEnv "_get_interpid" [(CVal.ptr o_data)] h).2).2).exc)) ∧
    (((evalBinOp .lt a_interpid (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn [a_item, a_interpid, (CVal.ptr o_data), a_unboundop] h).fields = ((defaultCEnv "check_unbound" [a_unboundop] h).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn [a_item, a_interpid, (CVal.ptr o_data), a_unboundop] h).exc = ((defaultCEnv "check_unbound" [a_unboundop] h).2).exc))

theorem c_Modules__interpqueuesmodule_c__queueitem_init_L413_thm : c_Modules__interpqueuesmodule_c__queueitem_init_L413_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_init_L413_spec c_Modules__interpqueuesmodule_c__queueitem_init_L413_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:586-597` (`_queue_mark_waiter`). -/
def c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn : CFunc :=
  { name := "_queue_mark_waiter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 586
    lineEnd := 597
    params := ["queue", "parent_mutex"]
    body := (.ifElse (.binop .ne (.var "parent_mutex") (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "parent_mutex"), (.int 1)])) (.seq (.assignField (.var "queue") "num_waiters" (.binop .add (.field (.var "queue") "num_waiters") (.int 1))) (.exprStmt (.call "PyThread_release_lock" [(.var "parent_mutex")])))) (.assignField (.var "queue") "num_waiters" (.binop .add (.field (.var "queue") "num_waiters") (.int 1)))) }

def c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_parent_mutex : CVal),
    (((evalBinOp .ne a_parent_mutex (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields = ((defaultCEnv "PyThread_release_lock" [a_parent_mutex] ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.setField o_queue "num_waiters" (evalBinOp .add ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.fields o_queue "num_waiters") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn [(CVal.ptr o_queue), a_parent_mutex] h).exc = ((defaultCEnv "PyThread_release_lock" [a_parent_mutex] ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.setField o_queue "num_waiters" (evalBinOp .add ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.fields o_queue "num_waiters") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .ne a_parent_mutex (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields o_queue "num_waiters" = (evalBinOp .add (h.fields o_queue "num_waiters") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "num_waiters" → (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields o_queue f' = h.fields o_queue f')))

theorem c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_thm : c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_spec := by unfold c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_spec c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-pystate-c-interp-for-stop-the-world-L2469"
    pyFile := "Python/pystate.c"
    pyFns := ["interp_for_stop_the_world"]
    statement := "interp_for_stop_the_world satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2469-2474"
    status := .proven
    prop := ``c_Python_pystate_c_interp_for_stop_the_world_L2469_spec
    thm := some ``c_Python_pystate_c_interp_for_stop_the_world_L2469_thm },
  { id := "c-wp-Python-pystate-c-Py-GetThreadLocal-Addr-L2739"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_GetThreadLocal_Addr"]
    statement := "_Py_GetThreadLocal_Addr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2739-2745"
    status := .proven
    prop := ``c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_spec
    thm := some ``c_Python_pystate_c__Py_GetThreadLocal_Addr_L2739_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-SetTstate-L2944"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyGILState_SetTstate"]
    statement := "_PyGILState_SetTstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2944-2963"
    status := .proven
    prop := ``c_Python_pystate_c__PyGILState_SetTstate_L2944_spec
    thm := some ``c_Python_pystate_c__PyGILState_SetTstate_L2944_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-Check-L2980"
    pyFile := "Python/pystate.c"
    pyFns := ["PyGILState_Check"]
    statement := "PyGILState_Check satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:2980-2994"
    status := .proven
    prop := ``c_Python_pystate_c_PyGILState_Check_L2980_spec
    thm := some ``c_Python_pystate_c_PyGILState_Check_L2980_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-PushFrame-L3229"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_PushFrame"]
    statement := "_PyThreadState_PushFrame satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:3229-3238"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_PushFrame_L3229_spec
    thm := some ``c_Python_pystate_c__PyThreadState_PushFrame_L3229_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-GetAttrString-L102"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetAttrString"]
    statement := "PySys_GetAttrString satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:102-115"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetAttrString_L102_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetAttrString_L102_thm },
  { id := "c-wp-Python-pystate-c-unbind-tstate-L195"
    pyFile := "Python/pystate.c"
    pyFns := ["unbind_tstate"]
    statement := "unbind_tstate satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:195-214"
    status := .proven
    prop := ``c_Python_pystate_c_unbind_tstate_L195_spec
    thm := some ``c_Python_pystate_c_unbind_tstate_L195_thm },
  { id := "c-wp-Python-pystate-c-unbind-gilstate-tstate-L255"
    pyFile := "Python/pystate.c"
    pyFns := ["unbind_gilstate_tstate"]
    statement := "unbind_gilstate_tstate satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:255-265"
    status := .proven
    prop := ``c_Python_pystate_c_unbind_gilstate_tstate_L255_spec
    thm := some ``c_Python_pystate_c_unbind_gilstate_tstate_L255_thm },
  { id := "c-wp-Python-pystate-c-alloc-interpreter-L450"
    pyFile := "Python/pystate.c"
    pyFns := ["alloc_interpreter"]
    statement := "alloc_interpreter satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:450-465"
    status := .proven
    prop := ``c_Python_pystate_c_alloc_interpreter_L450_spec
    thm := some ``c_Python_pystate_c_alloc_interpreter_L450_thm },
  { id := "c-wp-Python-pystate-c-free-interpreter-L468"
    pyFile := "Python/pystate.c"
    pyFns := ["free_interpreter"]
    statement := "free_interpreter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:468-497"
    status := .proven
    prop := ``c_Python_pystate_c_free_interpreter_L468_spec
    thm := some ``c_Python_pystate_c_free_interpreter_L468_thm },
  { id := "c-wp-Python-pystate-c-free-threadstate-L1503"
    pyFile := "Python/pystate.c"
    pyFns := ["free_threadstate"]
    statement := "free_threadstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:1503-1520"
    status := .proven
    prop := ``c_Python_pystate_c_free_threadstate_L1503_spec
    thm := some ``c_Python_pystate_c_free_threadstate_L1503_thm },
  { id := "c-wp-Python-pystate-c-add-threadstate-L1637"
    pyFile := "Python/pystate.c"
    pyFns := ["add_threadstate"]
    statement := "add_threadstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:1637-1648"
    status := .proven
    prop := ``c_Python_pystate_c_add_threadstate_L1637_spec
    thm := some ``c_Python_pystate_c_add_threadstate_L1637_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetFrame-L2158"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_GetFrame"]
    statement := "PyThreadState_GetFrame satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:2158-2170"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_GetFrame_L2158_spec
    thm := some ``c_Python_pystate_c_PyThreadState_GetFrame_L2158_thm },
  { id := "c-wp-Python-sysmodule-c-sys-stats-on-impl-L2286"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__stats_on_impl"]
    statement := "sys__stats_on_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2286-2293"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__stats_on_impl_L2286_spec
    thm := some ``c_Python_sysmodule_c_sys__stats_on_impl_L2286_thm },
  { id := "c-wp-Python-sysmodule-c-sys-stats-off-impl-L2302"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__stats_off_impl"]
    statement := "sys__stats_off_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2302-2307"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__stats_off_impl_L2302_spec
    thm := some ``c_Python_sysmodule_c_sys__stats_off_impl_L2302_thm },
  { id := "c-wp-Python-sysmodule-c-sys-stats-clear-impl-L2316"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__stats_clear_impl"]
    statement := "sys__stats_clear_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2316-2321"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__stats_clear_impl_L2316_spec
    thm := some ``c_Python_sysmodule_c_sys__stats_clear_impl_L2316_thm },
  { id := "c-wp-Python-sysmodule-c-sys-stats-dump-impl-L2333"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__stats_dump_impl"]
    statement := "sys__stats_dump_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2333-2339"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__stats_dump_impl_L2333_spec
    thm := some ``c_Python_sysmodule_c_sys__stats_dump_impl_L2333_thm },
  { id := "c-wp-Python-sysmodule-c-sys-get-lazy-imports-impl-L2898"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_get_lazy_imports_impl"]
    statement := "sys_get_lazy_imports_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:2898-2910"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_spec
    thm := some ``c_Python_sysmodule_c_sys_get_lazy_imports_impl_L2898_thm },
  { id := "c-wp-Python-sysmodule-c-sys-pyfile-write-unicode-L4583"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_pyfile_write_unicode"]
    statement := "sys_pyfile_write_unicode satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:4583-4594"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_spec
    thm := some ``c_Python_sysmodule_c_sys_pyfile_write_unicode_L4583_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-WriteStdout-L4667"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_WriteStdout"]
    statement := "PySys_WriteStdout satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:4667-4674"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_WriteStdout_L4667_spec
    thm := some ``c_Python_sysmodule_c_PySys_WriteStdout_L4667_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-WriteStderr-L4677"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_WriteStderr"]
    statement := "PySys_WriteStderr satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:4677-4684"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_WriteStderr_L4677_spec
    thm := some ``c_Python_sysmodule_c_PySys_WriteStderr_L4677_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-FormatStdout-L4710"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_FormatStdout"]
    statement := "PySys_FormatStdout satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:4710-4717"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_FormatStdout_L4710_spec
    thm := some ``c_Python_sysmodule_c_PySys_FormatStdout_L4710_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-FormatStderr-L4720"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_FormatStderr"]
    statement := "PySys_FormatStderr satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:4720-4727"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_FormatStderr_L4720_spec
    thm := some ``c_Python_sysmodule_c_PySys_FormatStderr_L4720_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-GetOptionalAttrString-L137"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetOptionalAttrString"]
    statement := "PySys_GetOptionalAttrString satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:137-146"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetOptionalAttrString_L137_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-object-L170"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_object"]
    statement := "sys_set_object satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/sysmodule.c:170-189"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_object_L170_spec
    thm := some ``c_Python_sysmodule_c_sys_set_object_L170_thm },
  { id := "c-wp-Python-sysmodule-c-sys-exception-impl-L847"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_exception_impl"]
    statement := "sys_exception_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:847-855"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_exception_impl_L847_spec
    thm := some ``c_Python_sysmodule_c_sys_exception_impl_L847_thm },
  { id := "c-wp-Python-sysmodule-c-get-utf8-unicode-L926"
    pyFile := "Python/sysmodule.c"
    pyFns := ["get_utf8_unicode"]
    statement := "get_utf8_unicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:926-931"
    status := .proven
    prop := ``c_Python_sysmodule_c_get_utf8_unicode_L926_spec
    thm := some ``c_Python_sysmodule_c_get_utf8_unicode_L926_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getfilesystemencodeerrors-impl-L978"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getfilesystemencodeerrors_impl"]
    statement := "sys_getfilesystemencodeerrors_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:978-989"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_spec
    thm := some ``c_Python_sysmodule_c_sys_getfilesystemencodeerrors_impl_L978_thm },
  { id := "c-wp-Python-sysmodule-c-sys-setrecursionlimit-impl-L1355"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_setrecursionlimit_impl"]
    statement := "sys_setrecursionlimit_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:1355-1379"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_spec
    thm := some ``c_Python_sysmodule_c_sys_setrecursionlimit_impl_L1355_thm },
  { id := "c-wp-Python-sysmodule-c-sys-get-int-max-str-digits-impl-L1903"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_get_int_max_str_digits_impl"]
    statement := "sys_get_int_max_str_digits_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1903-1909"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_spec
    thm := some ``c_Python_sysmodule_c_sys_get_int_max_str_digits_impl_L1903_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-resolve-module-errcode-L226"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["resolve_module_errcode"]
    statement := "resolve_module_errcode satisfies exact postconditions on all 1 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:226-271"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_spec
    thm := some ``c_Modules__interpqueuesmodule_c_resolve_module_errcode_L226_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-set-external-exc-types-L323"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["set_external_exc_types"]
    statement := "set_external_exc_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:323-339"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_spec
    thm := some ``c_Modules__interpqueuesmodule_c_set_external_exc_types_L323_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-handle-queue-error-L360"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["handle_queue_error"]
    statement := "handle_queue_error satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:360-394"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_handle_queue_error_L360_spec
    thm := some ``c_Modules__interpqueuesmodule_c_handle_queue_error_L360_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-init-L413"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_init"]
    statement := "_queueitem_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:413-430"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_init_L413_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_init_L413_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-mark-waiter-L586"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_mark_waiter"]
    statement := "_queue_mark_waiter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:586-597"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_mark_waiter_L586_thm }
]

end PyLean.CWP.CWave20d
