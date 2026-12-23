import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave30a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_abc.c:223-257` (`_add_to_weak_set`). -/
def c_Modules__abc_c__add_to_weak_set_L223_fn : CFunc :=
  { name := "_add_to_weak_set"
    pyFile := "Modules/_abc.c"
    lineStart := 223
    lineEnd := 257
    params := ["impl", "pset", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "set" (.unop .deref (.var "pset"))) (.seq (.ifElse (.binop .eq (.var "set") (.int 0)) (.assignLocal "set" (.call "PySet_New" [(.int 0)])) .nop) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .eq (.var "set") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "wr" "PyWeakref_NewRef" [(.var "set"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "wr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "destroy_cb" "PyCMethod_New" [(.unop .addr (.var "_destroy_def")), (.var "wr"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "destroy_cb") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "wr")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "ref" "PyWeakref_NewRef" [(.var "obj"), (.var "destroy_cb")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "destroy_cb")])) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "wr")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "ret" "PySet_Add" [(.var "set"), (.var "ref")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "wr")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ref")])) (.ret (.var "ret"))))))))))))))))) }

def c_Modules__abc_c__add_to_weak_set_L223_spec : Prop :=
  ∀ (h : CHeap) (a_impl : CVal) (a_pset : CVal) (a_obj : CVal),
    (let s_1 := defaultCEnv "PySet_New" [(CVal.int 0)] h; (((evalBinOp .eq (evalUnOp .deref a_pset) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__add_to_weak_set_L223_fn [a_impl, a_pset, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyWeakref_NewRef" [(evalUnOp .deref a_pset), (CVal.int 0)] h; (((evalBinOp .eq (evalUnOp .deref a_pset) (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_pset) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__add_to_weak_set_L223_fn [a_impl, a_pset, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .eq (evalUnOp .deref a_pset) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__add_to_weak_set_L223_fn [a_impl, a_pset, a_obj] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__abc_c__add_to_weak_set_L223_thm : c_Modules__abc_c__add_to_weak_set_L223_spec := by unfold c_Modules__abc_c__add_to_weak_set_L223_spec c_Modules__abc_c__add_to_weak_set_L223_fn; c_wp_v3

/-- Mirror of `Modules/_abc.c:622-696` (`_abc__abc_instancecheck_impl`). -/
def c_Modules__abc_c__abc__abc_instancecheck_impl_L622_fn : CFunc :=
  { name := "_abc__abc_instancecheck_impl"
    pyFile := "Modules/_abc.c"
    lineStart := 622
    lineEnd := 696
    params := ["module", "self", "instance"]
    body := (.seq (.seq (.assignLocal "result" (.int 0)) (.assignLocal "subclass" (.int 0))) (.seq (.callAssign "impl" "_get_impl" [(.var "module"), (.var "self")]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "instance"), (.unop .addr (.opaque "_Py_ID:__class__" [])), (.unop .addr (.var "subclass"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "subclass") (.int 0)) (.callAssign "subclass" "__cwp_Py_NewRef" [(.call "__cwp_Py_TYPE" [(.var "instance")])]) .nop) (.seq (.callAssign "incache" "_in_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_cache")), (.var "subclass")]) (.seq (.ifElse (.binop .lt (.var "incache") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.var "incache") (.int 0)) (.callAssign "result" "__cwp_Py_NewRef" [(.unop .addr (.bool true))]) .nop) (.seq (.callAssign "subtype" "__cwp_Py_TYPE" [(.var "instance")]) (.seq (.ifElse (.binop .eq (.var "subtype") (.var "subclass")) (.seq (.ifElse (.binop .eq (.call "get_cache_version" [(.var "impl")]) (.call "get_invalidation_counter" [(.call "get_abc_state" [(.var "module")])])) (.seq (.callAssign "incache" "_in_weak_set" [(.var "impl"), (.unop .addr (.field (.var "impl") "_abc_negative_cache")), (.var "subclass")]) (.seq (.ifElse (.binop .lt (.var "incache") (.int 0)) .nop .nop) (.ifElse (.binop .gt (.var "incache") (.int 0)) (.callAssign "result" "__cwp_Py_NewRef" [(.unop .addr (.bool false))]) .nop))) .nop) (.callAssign "result" "PyObject_CallMethodOneArg" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__subclasscheck__" [])), (.var "subclass")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "subtype")])) (.seq (.callAssign "result" "PyObject_CallMethodOneArg" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__subclasscheck__" [])), (.var "subclass")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "subtype")])) .nop) (.seq (.switch (.call "PyObject_IsTrue" [(.var "result")]) [(0, (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.callAssign "result" "PyObject_CallMethodOneArg" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__subclasscheck__" [])), (.var "subtype")]))), (1, .nop)] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "subtype")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "impl")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "subclass")])) (.ret (.var "result"))))))))))))))))))) }

def c_Modules__abc_c__abc__abc_instancecheck_impl_L622_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal) (o_instance : Nat),
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_instancecheck_impl_L622_fn [a_module, a_self, (CVal.ptr o_instance)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_impl" [a_module, a_self] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_instance), (evalUnOp .addr (CVal.opaque "_Py_ID:__class__" [])), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__abc__abc_instancecheck_impl_L622_fn [a_module, a_self, (CVal.ptr o_instance)] h = (CVal.int 0))))

theorem c_Modules__abc_c__abc__abc_instancecheck_impl_L622_thm : c_Modules__abc_c__abc__abc_instancecheck_impl_L622_spec := by unfold c_Modules__abc_c__abc__abc_instancecheck_impl_L622_spec c_Modules__abc_c__abc__abc_instancecheck_impl_L622_fn; c_wp_v3

/-- Mirror of `Modules/_asynciomodule.c:2313-2408` (`_asyncio_Task___init___impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_fn : CFunc :=
  { name := "_asyncio_Task___init___impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2313
    lineEnd := 2408
    params := ["self", "coro", "loop", "name", "context", "eager_start"]
    body := (.seq (.ifElse (.call "future_init" [(.var "self"), (.var "loop")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "task_is_task" (.int 1)) (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.seq (.callAssign "is_coro" "is_coroutine" [(.var "state"), (.var "coro")]) (.seq (.ifElse (.binop .eq (.var "is_coro") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "is_coro") (.int 0)) (.seq (.assignField (.var "self") "task_log_destroy_pending" (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a coroutine was expected, got %R"), (.var "coro")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "task_context")), (.call "PyContext_CopyCurrent" [])])) (.ifElse (.binop .eq (.field (.var "self") "task_context") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "context"), (.unop .addr (.var "PyContext_Type"))])) (.seq (.assignField (.var "self") "task_log_destroy_pending" (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a contextvars.Context was expected, got %T"), (.var "context")])) (.ret (.unop .neg (.int 1))))) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "task_context")), (.call "__cwp_Py_NewRef" [(.var "context")])])))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "task_fut_waiter"))])) (.seq (.assignField (.var "self") "task_must_cancel" (.int 0)) (.seq (.assignField (.var "self") "task_log_destroy_pending" (.int 1)) (.seq (.assignField (.var "self") "task_num_cancels_requested" (.int 0)) (.seq (.exprStmt (.call "set_task_coro" [(.var "self"), (.var "coro")])) (.seq (.ifElse (.binop .eq (.var "name") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "counter" (.binop .add (.field (.var "state") "task_name_counter") (.int 1))) (.callAssign "name" "PyLong_FromUnsignedLongLong" [(.var "counter")])) (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "name"), (.unop .addr (.var "PyUnicode_Type"))])) (.callAssign "name" "PyObject_Str" [(.var "name")]) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "name")])))) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "task_name")), (.var "name")])) (.seq (.ifElse (.binop .eq (.field (.var "self") "task_name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.var "eager_start") (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.field (.var "self") "task_loop"), (.unop .addr (.opaque "_Py_ID:is_running" []))]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "is_loop_running" "__cwp_Py_IsTrue" [(.var "res")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ifElse (.var "is_loop_running") (.seq (.ifElse (.call "task_eager_start" [(.var "ts"), (.var "state"), (.var "self")]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop))))) .nop) (.seq (.ifElse (.call "task_call_step_soon" [(.var "state"), (.var "self"), (.int 0)]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "register_task" [(.var "ts"), (.var "self")])) (.ret (.int 0))))))))))))))))))))) }

def c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_coro : CVal) (a_loop : CVal) (o_name : Nat) (o_context : Nat) (a_eager_start : CVal),
    (let s_1 := defaultCEnv "future_init" [(CVal.ptr o_self), a_loop] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_fn [(CVal.ptr o_self), a_coro, a_loop, (CVal.ptr o_name), (CVal.ptr o_context), a_eager_start] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "future_init" [(CVal.ptr o_self), a_loop] h; let s_2 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] (s_1.2.setField o_self "task_is_task" (CVal.int 1)); let s_3 := defaultCEnv "is_coroutine" [s_2.1, a_coro] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_fn [(CVal.ptr o_self), a_coro, a_loop, (CVal.ptr o_name), (CVal.ptr o_context), a_eager_start] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_thm : c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_spec c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:1000-1064` (`CDataType_in_dll_impl`). -/
def c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn : CFunc :=
  { name := "CDataType_in_dll_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1000
    lineEnd := 1064
    params := ["type", "cls", "dll", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.dlsym"), (.str "Os"), (.var "dll"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "PyObject_GetAttrString" [(.var "dll"), (.str "_handle")]) (.seq (.ifElse (.unop .not (.var "obj")) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "the _handle attribute of the second argument must be an integer")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "handle" "PyLong_AsVoidPtr" [(.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "could not convert the _handle attribute to a pointer")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "dlerror" [])) (.seq (.callAssign "address" "dlsym" [(.var "handle"), (.var "name")]) (.seq (.ifElse (.var "address") (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "type")])]) (.ret (.call "PyCData_AtAddress" [(.var "st"), (.var "type"), (.var "address")]))) .nop) (.seq (.callAssign "dlerr" "dlerror" []) (.seq (.ifElse (.var "dlerr") (.seq (.exprStmt (.call "_PyErr_SetLocaleString" [(.var "PyExc_ValueError"), (.var "dlerr")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "symbol '%s' not found"), (.var "name")])) (.ret (.int 0))))))))))))))) }

def c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_dll : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.dlsym"), (CVal.str "Os"), a_dll, a_name] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn [a_type, a_cls, a_dll, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.dlsym"), (CVal.str "Os"), a_dll, a_name] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_dll, (CVal.str "_handle")] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn [a_type, a_cls, a_dll, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.dlsym"), (CVal.str "Os"), a_dll, a_name] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_dll, (CVal.str "_handle")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn [a_type, a_cls, a_dll, a_name] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn [a_type, a_cls, a_dll, a_name] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_thm : c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_spec := by unfold c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_spec c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:1555-1589` (`_ctypes_PyCArrayType_Type_value_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn : CFunc :=
  { name := "_ctypes_PyCArrayType_Type_value_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1555
    lineEnd := 1589
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "can't delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 27))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "bytes expected instead of %s instance"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) (.exprStmt (.call "Py_INCREF" [(.var "value")]))) (.seq (.callAssign "size" "PyBytes_GET_SIZE" [(.var "value")]) (.seq (.ifElse (.binop .gt (.var "size") (.field (.var "self") "b_size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "byte string too long")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "ptr" "PyBytes_AS_STRING" [(.var "value")]) (.seq (.exprStmt (.call "memcpy" [(.field (.var "self") "b_ptr"), (.var "ptr"), (.var "size")])) (.seq (.ifElse (.binop .lt (.var "size") (.field (.var "self") "b_size")) (.assignIndex (.field (.var "self") "b_ptr") (.var "size") (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ret (.int 0)))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_spec c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:2749-2824` (`make_funcptrtype_dict`). -/
def c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_fn : CFunc :=
  { name := "make_funcptrtype_dict"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2749
    lineEnd := 2824
    params := ["st", "attrdict", "stginfo"]
    body := (.seq (.assignLocal "converters" (.int 0)) (.seq (.assignField (.var "stginfo") "align" (.field (.field (.call "_ctypes_get_fielddesc" [(.str "P")]) "pffi_type") "alignment")) (.seq (.assignField (.var "stginfo") "length" (.int 1)) (.seq (.assignField (.var "stginfo") "size" (.opaque "sizeof_void__" [])) (.seq (.assignField (.var "stginfo") "setfunc" (.int 0)) (.seq (.assignField (.var "stginfo") "getfunc" (.int 0)) (.seq (.assignField (.var "stginfo") "ffi_type_pointer" (.var "ffi_type_pointer")) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "attrdict"), (.unop .addr (.opaque "_Py_ID:_flags_" [])), (.unop .addr (.var "ob"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .or (.unop .not (.var "ob")) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "ob")]), (.binop .shl (.int 1) (.int 24))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "class must define _flags_ which must be an integer")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ob")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.var "stginfo") "flags" (.binop .bor (.call "PyLong_AsUnsignedLongMask" [(.var "ob")]) (.int 256))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ob")])) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "attrdict"), (.unop .addr (.opaque "_Py_ID:_argtypes_" [])), (.unop .addr (.var "ob"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "ob") (.seq (.callAssign "converters" "converters_from_argtypes" [(.var "st"), (.var "ob")]) (.seq (.ifElse (.unop .not (.var "converters")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ob")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "stginfo") "argtypes" (.var "ob")) (.assignField (.var "stginfo") "converters" (.var "converters"))))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "attrdict"), (.unop .addr (.opaque "_Py_ID:_restype_" [])), (.unop .addr (.var "ob"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "ob") (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "ob"), (.unop .addr (.var "info"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ob")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "ob") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.var "info"))) (.unop .not (.call "PyCallable_Check" [(.var "ob")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "_restype_ must be a type, a callable, or None")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ob")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.var "stginfo") "restype" (.var "ob")) (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "ob"), (.unop .addr (.opaque "_Py_ID:_check_retval_" [])), (.unop .addr (.field (.var "stginfo") "checker"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))) .nop) (.ret (.int 0))))))))))))))))) }

def c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_attrdict : CVal) (o_stginfo : Nat),
    (let s_1 := defaultCEnv "_ctypes_get_fielddesc" [(CVal.str "P")] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [a_attrdict, (evalUnOp .addr (CVal.opaque "_Py_ID:_flags_" [])), (evalUnOp .addr CVal.null)] ((((((s_1.2.setField o_stginfo "align" (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "pffi_type") "alignment")).setField o_stginfo "length" (CVal.int 1)).setField o_stginfo "size" (CVal.opaque "sizeof_void__" [])).setField o_stginfo "setfunc" (CVal.int 0)).setField o_stginfo "getfunc" (CVal.int 0)).setField o_stginfo "ffi_type_pointer" CVal.null); (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_fn [a_st, a_attrdict, (CVal.ptr o_stginfo)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_ctypes_get_fielddesc" [(CVal.str "P")] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [a_attrdict, (evalUnOp .addr (CVal.opaque "_Py_ID:_flags_" [])), (evalUnOp .addr CVal.null)] ((((((s_1.2.setField o_stginfo "align" (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "pffi_type") "alignment")).setField o_stginfo "length" (CVal.int 1)).setField o_stginfo "size" (CVal.opaque "sizeof_void__" [])).setField o_stginfo "setfunc" (CVal.int 0)).setField o_stginfo "getfunc" (CVal.int 0)).setField o_stginfo "ffi_type_pointer" CVal.null); let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not CVal.null) (evalUnOp .not s_4.1))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_fn [a_st, a_attrdict, (CVal.ptr o_stginfo)] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_fn [a_st, a_attrdict, (CVal.ptr o_stginfo)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_thm : c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_spec := by unfold c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_spec c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:2902-2925` (`PyCData_GetContainer`). -/
def c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_fn (fuel : Nat) : CFunc :=
  { name := "PyCData_GetContainer"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2902
    lineEnd := 2925
    params := ["self"]
    body := (.seq (.whileLoop fuel (.field (.var "self") "b_base") (.assignLocal "self" (.field (.var "self") "b_base"))) (.seq (.assignLocal "res" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "self") "b_objects") (.int 0)) (.ifElse (.field (.var "self") "b_length") (.seq (.assignField (.var "self") "b_objects" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "self") "b_objects") (.int 0)) (.assignLocal "res" (.int 0)) .nop)) (.assignField (.var "self") "b_objects" (.call "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]))) .nop) (.ret (.var "res"))))) }

def c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (((h.fields o_self "b_base")).truthy = false → ((evalBinOp .eq (h.fields o_self "b_objects") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.ptr o_self))) ∧
    (((h.fields o_self "b_base")).truthy = false → ((evalBinOp .eq (h.fields o_self "b_objects") (CVal.int 0))).truthy = true → ((h.fields o_self "b_length")).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.ptr o_self))) ∧
    (((h.fields o_self "b_base")).truthy = true → ((fieldVal h (h.fields o_self "b_base") "b_base")).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "b_base") "b_objects") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_fn (fuel + 2)) [(CVal.ptr o_self)] h = (h.fields o_self "b_base")))

theorem c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_thm : c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_spec c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:4599-4749` (`PyCFuncPtr_call`). -/
def c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_fn : CFunc :=
  { name := "PyCFuncPtr_call"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4599
    lineEnd := 4749
    params := ["op", "inargs", "kwds"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "callargs" (.int 0)) (.seq (.assignLocal "ret" (.int 0)) (.seq (.assignLocal "pProc" (.int 0)) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "op"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "restype" "atomic_xgetref" [(.var "op"), (.unop .addr (.field (.var "self") "restype"))]) (.seq (.ifElse (.binop .eq (.var "restype") (.int 0)) (.callAssign "restype" "_Py_XNewRef" [(.field (.var "info") "restype")]) .nop) (.seq (.callAssign "converters" "atomic_xgetref" [(.var "op"), (.unop .addr (.field (.var "self") "converters"))]) (.seq (.ifElse (.binop .eq (.var "converters") (.int 0)) (.callAssign "converters" "_Py_XNewRef" [(.field (.var "info") "converters")]) .nop) (.seq (.callAssign "checker" "atomic_xgetref" [(.var "op"), (.unop .addr (.field (.var "self") "checker"))]) (.seq (.ifElse (.binop .eq (.var "checker") (.int 0)) (.callAssign "checker" "_Py_XNewRef" [(.field (.var "info") "checker")]) .nop) (.seq (.callAssign "argtypes" "atomic_xgetref" [(.var "op"), (.unop .addr (.field (.var "self") "argtypes"))]) (.seq (.ifElse (.binop .eq (.var "argtypes") (.int 0)) (.callAssign "argtypes" "_Py_XNewRef" [(.field (.var "info") "argtypes")]) .nop) (.seq (.callAssign "errcheck" "atomic_xgetref" [(.var "op"), (.unop .addr (.field (.var "self") "errcheck"))]) (.seq (.assignLocal "pProc" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.callAssign "callargs" "_build_callargs" [(.var "st"), (.var "self"), (.var "argtypes"), (.var "inargs"), (.var "kwds"), (.unop .addr (.var "outmask")), (.unop .addr (.var "inoutmask"))]) (.seq (.ifElse (.binop .eq (.var "callargs") (.int 0)) .nop .nop) (.seq (.ifElse (.var "converters") (.seq (.callAssign "required" "PyTuple_GET_SIZE" [(.var "converters")]) (.seq (.callAssign "actual" "PyTuple_GET_SIZE" [(.var "callargs")]) (.ifElse (.binop .eq (.binop .band (.field (.var "info") "flags") (.int 1)) (.int 1)) (.ifElse (.binop .gt (.var "required") (.var "actual")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callargs")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "this function takes at least %d argument%s (%d given)"), (.var "required"), (.ite (.binop .eq (.var "required") (.int 1)) (.str "") (.str "s")), (.var "actual")]))) .nop) (.ifElse (.binop .ne (.var "required") (.var "actual")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callargs")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "this function takes %d argument%s (%d given)"), (.var "required"), (.ite (.binop .eq (.var "required") (.int 1)) (.str "") (.str "s")), (.var "actual")]))) .nop)))) .nop) (.seq (.callAssign "result" "_ctypes_callproc" [(.var "st"), (.var "pProc"), (.var "callargs"), (.field (.var "info") "flags"), (.var "converters"), (.var "restype"), (.var "checker")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "result") (.int 0)) (.var "errcheck")) (.seq (.callAssign "v" "PyObject_CallFunctionObjArgs" [(.var "errcheck"), (.var "result"), (.var "self"), (.var "callargs"), (.int 0)]) (.seq (.ifElse (.binop .or (.binop .eq (.var "v") (.int 0)) (.binop .ne (.var "v") (.var "callargs"))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callargs")])) (.assignLocal "ret" (.var "v")))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "v")])))) .nop) (.seq (.callAssign "ret" "_build_result" [(.var "result"), (.var "callargs"), (.var "outmask"), (.var "inoutmask"), (.var "numretvals")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "restype")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "converters")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "checker")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "argtypes")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "errcheck")])) (.ret (.var "ret"))))))))))))))))))))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_inargs : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_op), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_fn [(CVal.ptr o_op), a_inargs, a_kwds] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_thm : c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_spec := by unfold c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_spec c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:5828-5982` (`Pointer_subscript`). -/
def c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_fn (fuel : Nat) : CFunc :=
  { name := "Pointer_subscript"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5828
    lineEnd := 5982
    params := ["myself", "item"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.ifElse (.call "PyIndex_Check" [(.var "item")]) (.seq (.callAssign "i" "PyNumber_AsSsize_t" [(.var "item"), (.var "PyExc_IndexError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "Pointer_item" [(.var "myself"), (.var "i")])))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.assignLocal "slice" (.var "item")) (.seq (.ifElse (.binop .eq (.field (.var "slice") "step") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "step" (.int 1)) (.seq (.callAssign "step" "PyNumber_AsSsize_t" [(.field (.var "slice") "step"), (.var "PyExc_ValueError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "step") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "step") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "slice step cannot be zero")])) (.ret (.int 0))) .nop)))) (.seq (.ifElse (.binop .eq (.field (.var "slice") "start") (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.binop .lt (.var "step") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "slice start is required for step < 0")])) (.ret (.int 0))) .nop) (.assignLocal "start" (.int 0))) (.seq (.callAssign "start" "PyNumber_AsSsize_t" [(.field (.var "slice") "start"), (.var "PyExc_ValueError")]) (.ifElse (.binop .and (.binop .eq (.var "start") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop))) (.seq (.ifElse (.binop .eq (.field (.var "slice") "stop") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "slice stop is required")])) (.ret (.int 0))) .nop) (.seq (.callAssign "stop" "PyNumber_AsSsize_t" [(.field (.var "slice") "stop"), (.var "PyExc_ValueError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "stop") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .and (.binop .gt (.var "step") (.int 0)) (.binop .gt (.var "start") (.var "stop"))) (.binop .and (.binop .lt (.var "step") (.int 0)) (.binop .lt (.var "start") (.var "stop")))) (.assignLocal "len" (.int 0)) (.ifElse (.binop .gt (.var "step") (.int 0)) (.assignLocal "len" (.binop .add (.binop .div (.binop .sub (.binop .sub (.var "stop") (.var "start")) (.int 1)) (.var "step")) (.int 1))) (.assignLocal "len" (.binop .add (.binop .div (.binop .add (.binop .sub (.var "stop") (.var "start")) (.int 1)) (.var "step")) (.int 1))))) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "myself")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "proto" (.field (.var "stginfo") "proto")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "iteminfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "iteminfo") "getfunc") (.field (.call "_ctypes_get_fielddesc" [(.str "c")]) "getfunc")) (.seq (.ifElse (.binop .le (.var "len") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.ifElse (.binop .eq (.var "step") (.int 1)) (.seq (.seq (.assignLocal "ptr" (.unop .deref (.field (.var "self") "b_ptr"))) (.callAssign "res" "PyBytes_FromStringAndSize" [(.binop .add (.var "ptr") (.var "start")), (.var "len")])) (.ret (.var "res"))) .nop) (.seq (.callAssign "dest" "PyMem_Malloc" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "dest") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.seq (.assignLocal "ptr" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.assignIndex (.var "dest") (.var "i") (.index (.var "ptr") (.var "cur"))) (.exprStmt (.binop .add (.var "i") (.int 1))))))) (.seq (.callAssign "np" "PyBytes_FromStringAndSize" [(.var "dest"), (.var "len")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "dest")])) (.ret (.var "np"))))))))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "iteminfo") "getfunc") (.field (.call "_ctypes_get_fielddesc" [(.str "u")]) "getfunc")) (.seq (.ifElse (.binop .le (.var "len") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 7)])) .nop) (.seq (.ifElse (.binop .eq (.var "step") (.int 1)) (.seq (.seq (.assignLocal "ptr" (.unop .deref (.field (.var "self") "b_ptr"))) (.callAssign "res" "PyUnicode_FromWideChar" [(.binop .add (.var "ptr") (.var "start")), (.var "len")])) (.ret (.var "res"))) .nop) (.seq (.assignLocal "dest" (.ite (.binop .gt (.var "len") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "len") (.opaque "sizeof_wchar_t" []))]))) (.seq (.ifElse (.binop .eq (.var "dest") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.seq (.assignLocal "ptr" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.assignIndex (.var "dest") (.var "i") (.index (.var "ptr") (.var "cur"))) (.exprStmt (.binop .add (.var "i") (.int 1))))))) (.seq (.callAssign "np" "PyUnicode_FromWideChar" [(.var "dest"), (.var "len")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "dest")])) (.ret (.var "np"))))))))) .nop) (.seq (.callAssign "np" "PyList_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "np") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "copy_pointer_to_list_lock_held" [(.var "myself"), (.var "np"), (.var "len"), (.var "start"), (.var "step")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "np")])) (.ret (.int 0))) .nop) (.ret (.var "np")))))))))))))))))))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Pointer indices must be integer")])) (.ret (.int 0)))))) }

def c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_myself : Nat) (o_item : Nat),
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_item), (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq (s_2.2.fields o_item "step") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq (s_2.2.fields o_item "start") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt (CVal.int 1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_item "stop") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap (c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_fn (fuel + 2)) [(CVal.ptr o_myself), (CVal.ptr o_item)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_fn (fuel + 2)) [(CVal.ptr o_myself), (CVal.ptr o_item)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_item), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_fn (fuel + 2)) [(CVal.ptr o_myself), (CVal.ptr o_item)] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_thm : c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_spec c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/_ctypes.c:6128-6153` (`cast_check_pointertype`). -/
def c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_fn : CFunc :=
  { name := "cast_check_pointertype"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6128
    lineEnd := 6153
    params := ["st", "arg"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "arg"), (.field (.var "st") "PyCPointerType_Type")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "arg"), (.field (.var "st") "PyCFuncPtrType_Type")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "arg"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "info") (.int 0)) (.binop .ne (.field (.var "info") "proto") (.int 0))) (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "info") "proto")]), (.binop .shl (.int 1) (.int 28))]) (.call "strchr" [(.str "sPzUZXO"), (.index (.call "PyUnicode_AsUTF8" [(.field (.var "info") "proto")]) (.int 0))])) (.ret (.int 1)) .nop) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cast() argument 2 must be a pointer type, not %s"), (.ite (.call "PyType_Check" [(.var "arg")]) (.field (.var "arg") "tp_name") (.field (.call "_Py_TYPE_impl" [(.var "arg")]) "tp_name"))])) (.ret (.int 0))))))) }

def c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_arg : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_fn [(CVal.ptr o_st), (CVal.ptr o_arg)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCFuncPtrType_Type")] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_fn [(CVal.ptr o_st), (CVal.ptr o_arg)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCFuncPtrType_Type")] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), (CVal.ptr o_arg), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_fn [(CVal.ptr o_st), (CVal.ptr o_arg)] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_thm : c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_spec := by unfold c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_spec c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_fn; c_wp_v3

/-- Mirror of `Modules/_ctypes/cfield.c:67-234` (`PyCField_new_impl`). -/
def c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_fn : CFunc :=
  { name := "PyCField_new_impl"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 67
    lineEnd := 234
    params := ["type", "name", "proto", "byte_size", "byte_offset", "index", "_internal_use", "bit_size_obj", "bit_offset_obj"]
    body := (.seq (.assignLocal "self" (.int 0)) (.seq (.ifElse (.unop .not (.var "_internal_use")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot create %T object"), (.var "type")])) .nop) (.seq (.ifElse (.binop .lt (.var "byte_size") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "byte size of field %R must not be negative, got %zd"), (.var "name"), (.var "byte_size")])) .nop) (.seq (.callAssign "st" "get_module_state_by_class" [(.var "type")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "info"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "type of field %R must be a C type"), (.var "name")])) .nop) (.seq (.ifElse (.binop .ne (.var "byte_size") (.field (.var "info") "size")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "byte size of field %R (%zd) does not match type size (%zd)"), (.var "name"), (.var "byte_size"), (.field (.var "info") "size")])) .nop) (.seq (.assignLocal "bitfield_size" (.int 0)) (.seq (.assignLocal "bit_offset" (.int 0)) (.seq (.ifElse (.binop .ne (.var "bit_size_obj") (.unop .addr (.opaque "Py_None" []))) (.seq (.switch (.field (.field (.var "info") "ffi_type_pointer") "type") [(5, .nop), (6, .nop)] (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "bit fields not allowed for type %s"), (.field (.var "proto") "tp_name")]))) (.seq (.ifElse (.binop .gt (.var "byte_size") (.int 100)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "bit field %R size too large, got %zd"), (.var "name"), (.var "byte_size")])) .nop) (.seq (.callAssign "bitfield_size" "PyLong_AsSsize_t" [(.var "bit_size_obj")]) (.seq (.ifElse (.binop .or (.binop .le (.var "bitfield_size") (.int 0)) (.binop .gt (.var "bitfield_size") (.int 255))) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "bit size of field %R out of range, got %zd"), (.var "name"), (.var "bitfield_size")])) .nop) .nop) (.seq (.callAssign "bit_offset" "PyLong_AsSsize_t" [(.var "bit_offset_obj")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "bit_offset") (.int 0)) (.binop .gt (.var "bit_offset") (.int 255))) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "bit offset of field %R out of range, got %zd"), (.var "name"), (.var "bit_offset")])) .nop) .nop) (.ifElse (.binop .gt (.binop .add (.var "bitfield_size") (.var "bit_offset")) (.binop .mul (.var "byte_size") (.int 8))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "bit field %R overflows its type (%zd + %zd > %zd)"), (.var "name"), (.var "bit_offset"), (.var "bitfield_size"), (.binop .mul (.var "byte_size") (.int 8))])) .nop))))))) (.ifElse (.binop .ne (.var "bit_offset_obj") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "field %R: bit_offset must be specified if bit_size is"), (.var "name")])) .nop)) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "self")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "name" (.call "PyUnicode_FromObject" [(.var "name")])) (.seq (.ifElse (.unop .not (.field (.var "self") "name")) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "name"), (.unop .addr (.var "PyUnicode_Type"))])])) (.seq (.assignField (.var "self") "proto" (.call "__cwp_Py_NewRef" [(.var "proto")])) (.seq (.assignField (.var "self") "byte_size" (.var "byte_size")) (.seq (.assignField (.var "self") "byte_offset" (.var "byte_offset")) (.seq (.assignField (.var "self") "bitfield_size" (.var "bitfield_size")) (.seq (.assignField (.var "self") "bit_offset" (.var "bit_offset")) (.seq (.assignField (.var "self") "index" (.var "index")) (.seq (.assignField (.var "self") "setfunc" (.int 0)) (.seq (.assignField (.var "self") "getfunc" (.int 0)) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "proto"), (.field (.var "st") "PyCArrayType_Type")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "ainfo"))]) (.int 0)) .nop .nop) (.ifElse (.binop .and (.var "ainfo") (.field (.var "ainfo") "proto")) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.field (.var "ainfo") "proto"), (.unop .addr (.var "iinfo"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.var "iinfo")) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "has no _stginfo_")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "iinfo") "getfunc") (.field (.call "_ctypes_get_fielddesc" [(.str "c")]) "getfunc")) (.seq (.callAssign "fd" "_ctypes_get_fielddesc" [(.str "s")]) (.seq (.assignField (.var "self") "getfunc" (.field (.var "fd") "getfunc")) (.assignField (.var "self") "setfunc" (.field (.var "fd") "setfunc")))) .nop) (.ifElse (.binop .eq (.field (.var "iinfo") "getfunc") (.field (.call "_ctypes_get_fielddesc" [(.str "u")]) "getfunc")) (.seq (.callAssign "fd" "_ctypes_get_fielddesc" [(.str "U")]) (.seq (.assignField (.var "self") "getfunc" (.field (.var "fd") "getfunc")) (.assignField (.var "self") "setfunc" (.field (.var "fd") "setfunc")))) .nop)))) .nop)) .nop) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "self")])) (.ret (.int 0)))))))))))))))))))))))))))) }

def c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (o_proto : Nat) (a_byte_size : CVal) (a_byte_offset : CVal) (a_index : CVal) (a__internal_use : CVal) (a_bit_size_obj : CVal) (a_bit_offset_obj : CVal),
    (let s_1 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "cannot create %T object"), a_type] h; let s_2 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "byte size of field %R must not be negative, got %zd"), a_name, a_byte_size] s_1.2; let s_3 := defaultCEnv "get_module_state_by_class" [a_type] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromType" [s_3.1, (CVal.ptr o_proto), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "byte size of field %R (%zd) does not match type size (%zd)"), a_name, a_byte_size, (fieldVal s_4.2 CVal.null "size")] s_4.2; let s_6 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "bit field %R size too large, got %zd"), a_name, a_byte_size] s_5.2; let s_7 := defaultCEnv "PyLong_AsSsize_t" [a_bit_size_obj] s_6.2; let s_8 := defaultCEnv "PyErr_Occurred" [] s_7.2; let s_9 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "bit size of field %R out of range, got %zd"), a_name, s_7.1] s_8.2; let s_10 := defaultCEnv "PyLong_AsSsize_t" [a_bit_offset_obj] s_9.2; let s_11 := defaultCEnv "PyErr_Occurred" [] s_10.2; let s_12 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "bit offset of field %R out of range, got %zd"), a_name, s_10.1] s_11.2; let s_13 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "bit field %R overflows its type (%zd + %zd > %zd)"), a_name, s_10.1, s_7.1, (evalBinOp .mul a_byte_size (CVal.int 8))] s_12.2; let s_14 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_13.2; (((evalUnOp .not a__internal_use)).truthy = true → ((evalBinOp .lt a_byte_size (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .ne a_byte_size (fieldVal s_4.2 CVal.null "size"))).truthy = true → ((evalBinOp .ne a_bit_size_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (fieldVal s_5.2 (fieldVal s_5.2 CVal.null "ffi_type_pointer") "type") = CVal.int 5 → ((evalBinOp .gt a_byte_size (CVal.int 100))).truthy = true → ((evalBinOp .or (evalBinOp .le s_7.1 (CVal.int 0)) (evalBinOp .gt s_7.1 (CVal.int 255)))).truthy = true → ((evalUnOp .not s_8.1)).truthy = true → ((evalBinOp .or (evalBinOp .lt s_10.1 (CVal.int 0)) (evalBinOp .gt s_10.1 (CVal.int 255)))).truthy = true → ((evalUnOp .not s_11.1)).truthy = true → ((evalBinOp .gt (evalBinOp .add s_7.1 s_10.1) (evalBinOp .mul a_byte_size (CVal.int 8)))).truthy = true → ((evalUnOp .not s_14.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_fn [a_type, a_name, (CVal.ptr o_proto), a_byte_size, a_byte_offset, a_index, a__internal_use, a_bit_size_obj, a_bit_offset_obj] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_fn [a_type, a_name, (CVal.ptr o_proto), a_byte_size, a_byte_offset, a_index, a__internal_use, a_bit_size_obj, a_bit_offset_obj] h = (CVal.int 0))))

theorem c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_thm : c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_spec c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_fn; c_wp_v3

/-- Mirror of `Modules/_datetimemodule.c:4179-4249` (`tzinfo_fromutc`). -/
def c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn : CFunc :=
  { name := "tzinfo_fromutc"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 4179
    lineEnd := 4249
    params := ["self", "dt"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.seq (.assignLocal "off" (.int 0)) (.assignLocal "dst" (.int 0))) (.seq (.assignLocal "delta" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "dt"), (.unop .addr (.var "PyDateTime_DateTimeType"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "fromutc: argument must be a datetime")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.ite (.field (.var "dt") "hastzinfo") (.field (.var "dt") "tzinfo") (.unop .addr (.opaque "Py_None" []))) (.var "self")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "fromutc: dt.tzinfo is not self")])) (.ret (.int 0))) .nop) (.seq (.callAssign "off" "datetime_utcoffset" [(.var "dt"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "off") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "off") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "fromutc: non-None utcoffset() result required")])) .nop) (.seq (.callAssign "dst" "datetime_dst" [(.var "dt"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "dst") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "dst") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "fromutc: non-None dst() result required")])) .nop) (.seq (.callAssign "delta" "delta_subtract" [(.var "off"), (.var "dst")]) (.seq (.ifElse (.binop .eq (.var "delta") (.int 0)) .nop .nop) (.seq (.callAssign "result" "add_datetime_timedelta" [(.var "dt"), (.var "delta"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dst")])) (.seq (.callAssign "dst" "call_dst" [(.ite (.field (.var "dt") "hastzinfo") (.field (.var "dt") "tzinfo") (.unop .addr (.opaque "Py_None" []))), (.var "result")]) (.seq (.ifElse (.binop .eq (.var "dst") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "dst") (.unop .addr (.opaque "Py_None" []))) .nop .nop) (.seq (.ifElse (.binop .ne (.call "delta_bool" [(.var "dst")]) (.int 0)) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "add_datetime_timedelta" [(.var "result"), (.var "dst"), (.int 1)])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.ifElse (.binop .eq (.var "result") (.int 0)) .nop .nop)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "delta")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dst")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "off")])) (.seq (.ret (.var "result")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "fromutc: tz.dst() gave inconsistent results; cannot convert")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "off")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dst")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "delta")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.int 0))))))))))))))))))))))))))))))) }

def c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_dt : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_dt), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn [a_self, (CVal.ptr o_dt)] h).exc.isSome = true ∧ callCFuncRet c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn [a_self, (CVal.ptr o_dt)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_dt), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne (cond ((s_1.2.fields o_dt "hastzinfo")).truthy (s_1.2.fields o_dt "tzinfo") (evalUnOp .addr (CVal.opaque "Py_None" []))) a_self)).truthy = true → ((callCFuncHeap c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn [a_self, (CVal.ptr o_dt)] h).exc.isSome = true ∧ callCFuncRet c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn [a_self, (CVal.ptr o_dt)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_dt), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "datetime_utcoffset" [(CVal.ptr o_dt), (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne (cond ((s_1.2.fields o_dt "hastzinfo")).truthy (s_1.2.fields o_dt "tzinfo") (evalUnOp .addr (CVal.opaque "Py_None" []))) a_self)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn [a_self, (CVal.ptr o_dt)] h = (CVal.int 0))))

theorem c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_thm : c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_spec := by unfold c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_spec c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_fn; c_wp_v3

/-- Mirror of `Modules/_datetimemodule.c:5614-5661` (`datetime_from_timet_and_us`). -/
def c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_fn : CFunc :=
  { name := "datetime_from_timet_and_us"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5614
    lineEnd := 5661
    params := ["cls", "f", "timet", "us", "tzinfo"]
    body := (.seq (.assignLocal "fold" (.int 0)) (.seq (.ifElse (.binop .ne (.call "f" [(.var "timet"), (.unop .addr (.var "tm"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "year" (.binop .add (.field (.var "tm") "tm_year") (.int 1900))) (.seq (.assignLocal "month" (.binop .add (.field (.var "tm") "tm_mon") (.int 1))) (.seq (.assignLocal "day" (.field (.var "tm") "tm_mday")) (.seq (.assignLocal "hour" (.field (.var "tm") "tm_hour")) (.seq (.assignLocal "minute" (.field (.var "tm") "tm_min")) (.seq (.assignLocal "second" (.ite (.binop .gt (.int 59) (.field (.var "tm") "tm_sec")) (.field (.var "tm") "tm_sec") (.int 59))) (.seq (.ifElse (.binop .and (.binop .eq (.var "tzinfo") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "f") (.var "_PyTime_localtime"))) (.seq (.callAssign "result_seconds" "utc_to_seconds" [(.var "year"), (.var "month"), (.var "day"), (.var "hour"), (.var "minute"), (.var "second")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "result_seconds") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.callAssign "probe_seconds" "local" [(.binop .sub (.binop .add (.var "epoch") (.var "timet")) (.var "max_fold_seconds"))]) (.seq (.ifElse (.binop .eq (.var "probe_seconds") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "transition" (.binop .sub (.binop .sub (.var "result_seconds") (.var "probe_seconds")) (.var "max_fold_seconds"))) (.ifElse (.binop .lt (.var "transition") (.int 0)) (.seq (.callAssign "probe_seconds" "local" [(.binop .add (.binop .add (.var "epoch") (.var "timet")) (.var "transition"))]) (.seq (.ifElse (.binop .eq (.var "probe_seconds") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "probe_seconds") (.var "result_seconds")) (.assignLocal "fold" (.int 1)) .nop))) .nop)))))) .nop) (.ret (.call "new_datetime_subclass_fold_ex" [(.var "year"), (.var "month"), (.var "day"), (.var "hour"), (.var "minute"), (.var "second"), (.var "us")]))))))))))) }

def c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_f : CVal) (a_timet : CVal) (a_us : CVal) (a_tzinfo : CVal),
    (let s_1 := defaultCEnv "f" [a_timet, (evalUnOp .addr CVal.null)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_fn [a_cls, a_f, a_timet, a_us, a_tzinfo] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "f" [a_timet, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "utc_to_seconds" [(evalBinOp .add (fieldVal s_1.2 CVal.null "tm_year") (CVal.int 1900)), (evalBinOp .add (fieldVal s_1.2 CVal.null "tm_mon") (CVal.int 1)), (fieldVal s_1.2 CVal.null "tm_mday"), (fieldVal s_1.2 CVal.null "tm_hour"), (fieldVal s_1.2 CVal.null "tm_min"), (cond ((evalBinOp .gt (CVal.int 59) (fieldVal s_1.2 CVal.null "tm_sec"))).truthy (fieldVal s_1.2 CVal.null "tm_sec") (CVal.int 59))] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_tzinfo (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq a_f CVal.null))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_fn [a_cls, a_f, a_timet, a_us, a_tzinfo] h = (CVal.int 0))))

theorem c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_thm : c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_spec := by unfold c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_spec c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_fn; c_wp_v3

/-- Mirror of `Modules/_datetimemodule.c:5783-5803` (`datetime_datetime_fromtimestamp_impl`). -/
def c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_fn : CFunc :=
  { name := "datetime_datetime_fromtimestamp_impl"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5783
    lineEnd := 5803
    params := ["type", "timestamp", "tzinfo"]
    body := (.seq (.ifElse (.binop .lt (.call "check_tzinfo_subclass" [(.var "tzinfo")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "self" "datetime_from_timestamp" [(.var "type"), (.ite (.binop .eq (.var "tzinfo") (.unop .addr (.opaque "Py_None" []))) (.var "_PyTime_localtime") (.var "_PyTime_gmtime")), (.var "timestamp"), (.var "tzinfo")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.binop .ne (.var "tzinfo") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.var "tzinfo"), (.unop .addr (.opaque "_Py_ID:fromutc" [])), (.var "self")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.var "res")))) .nop) (.ret (.var "self"))))) }

def c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_timestamp : CVal) (a_tzinfo : CVal),
    (let s_1 := defaultCEnv "check_tzinfo_subclass" [a_tzinfo] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_fn [a_type, a_timestamp, a_tzinfo] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_tzinfo_subclass" [a_tzinfo] h; let s_2 := defaultCEnv "datetime_from_timestamp" [a_type, (cond ((evalBinOp .eq a_tzinfo (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy CVal.null CVal.null), a_timestamp, a_tzinfo] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodOneArg" [a_tzinfo, (evalUnOp .addr (CVal.opaque "_Py_ID:fromutc" [])), s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne a_tzinfo (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_fn [a_type, a_timestamp, a_tzinfo] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "check_tzinfo_subclass" [a_tzinfo] h; let s_2 := defaultCEnv "datetime_from_timestamp" [a_type, (cond ((evalBinOp .eq a_tzinfo (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy CVal.null CVal.null), a_timestamp, a_tzinfo] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .ne a_tzinfo (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_fn [a_type, a_timestamp, a_tzinfo] h = s_2.1)))

theorem c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_thm : c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_spec := by unfold c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_spec c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:448-478` (`flags_as_list`). -/
def c_Modules__decimal__decimal_c_flags_as_list_L448_fn (fuel : Nat) : CFunc :=
  { name := "flags_as_list"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 448
    lineEnd := 478
    params := ["state", "flags"]
    body := (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "cm" (.field (.var "state") "cond_map")) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.ifElse (.binop .band (.var "flags") (.field (.var "cm") "flag")) (.ifElse (.binop .lt (.call "PyList_Append" [(.var "list"), (.field (.var "cm") "ex")]) (.int 0)) .nop .nop) .nop) (.assignLocal "cm" (.binop .add (.var "cm") (.int 1)))))) (.seq (.seq (.assignLocal "cm" (.binop .add (.field (.var "state") "signal_map") (.int 1))) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.ifElse (.binop .band (.var "flags") (.field (.var "cm") "flag")) (.ifElse (.binop .lt (.call "PyList_Append" [(.var "list"), (.field (.var "cm") "ex")]) (.int 0)) .nop .nop) .nop) (.assignLocal "cm" (.binop .add (.var "cm") (.int 1)))))) (.seq (.ret (.var "list")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ret (.int 0)))))))) }

def c_Modules__decimal__decimal_c_flags_as_list_L448_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_list_L448_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_state "cond_map") "name") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (s_1.2.fields o_state "signal_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_list_L448_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_state "cond_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .band a_flags (fieldVal s_1.2 (s_1.2.fields o_state "cond_map") "flag"))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (s_1.2.fields o_state "cond_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (s_1.2.fields o_state "signal_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_list_L448_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1)))

theorem c_Modules__decimal__decimal_c_flags_as_list_L448_thm : c_Modules__decimal__decimal_c_flags_as_list_L448_spec := by unfold c_Modules__decimal__decimal_c_flags_as_list_L448_spec c_Modules__decimal__decimal_c_flags_as_list_L448_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:481-501` (`signals_as_list`). -/
def c_Modules__decimal__decimal_c_signals_as_list_L481_fn (fuel : Nat) : CFunc :=
  { name := "signals_as_list"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 481
    lineEnd := 501
    params := ["state", "flags"]
    body := (.seq (.callAssign "list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "cm" (.field (.var "state") "signal_map")) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.ifElse (.binop .band (.var "flags") (.field (.var "cm") "flag")) (.ifElse (.binop .lt (.call "PyList_Append" [(.var "list"), (.field (.var "cm") "ex")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ret (.int 0))) .nop) .nop) (.assignLocal "cm" (.binop .add (.var "cm") (.int 1)))))) (.ret (.var "list"))))) }

def c_Modules__decimal__decimal_c_signals_as_list_L481_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_signals_as_list_L481_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_state "signal_map") "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_signals_as_list_L481_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_state "signal_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .band a_flags (fieldVal s_1.2 (s_1.2.fields o_state "signal_map") "flag"))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (s_1.2.fields o_state "signal_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_signals_as_list_L481_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1)))

theorem c_Modules__decimal__decimal_c_signals_as_list_L481_thm : c_Modules__decimal__decimal_c_signals_as_list_L481_spec := by unfold c_Modules__decimal__decimal_c_signals_as_list_L481_spec c_Modules__decimal__decimal_c_signals_as_list_L481_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:3645-3651` (`dec_replace_fillchar`). -/
def c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_fn (fuel : Nat) : CFunc :=
  { name := "dec_replace_fillchar"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3645
    lineEnd := 3651
    params := ["dest"]
    body := (.whileLoop fuel (.binop .ne (.unop .deref (.var "dest")) (.int 0)) (.seq (.ifElse (.binop .eq (.unop .deref (.var "dest")) (.int 4294967295)) (.exprStmt (.int 0)) .nop) (.assignLocal "dest" (.binop .add (.var "dest") (.int 1))))) }

def c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_dest : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_dest) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_fn (fuel + 2)) [a_dest] h) = h)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_dest) (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_dest) (CVal.int 4294967295))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_dest (CVal.int 1))) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_fn (fuel + 2)) [a_dest] h) = h)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_dest) (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_dest) (CVal.int 4294967295))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalBinOp .add a_dest (CVal.int 1))) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_fn (fuel + 2)) [a_dest] h) = h))

theorem c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_thm : c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_spec := by unfold c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_spec c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:4306-4398` (`_decimal_Decimal_as_tuple_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_fn (fuel : Nat) : CFunc :=
  { name := "_decimal_Decimal_as_tuple_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4306
    lineEnd := 4398
    params := ["self", "cls"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "sign" (.int 0)) (.seq (.assignLocal "coeff" (.int 0)) (.seq (.assignLocal "expt" (.int 0)) (.seq (.assignLocal "tmp" (.int 0)) (.seq (.assignLocal "x" (.int 0)) (.seq (.assignLocal "intstring" (.int 0)) (.seq (.callAssign "x" "mpd_qncopy" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.ifElse (.binop .eq (.var "x") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "sign" "PyLong_FromUnsignedLong" [(.call "mpd_sign" [(.unop .addr (.opaque "RecoveryExpr" []))])]) (.seq (.ifElse (.binop .eq (.var "sign") (.int 0)) .nop .nop) (.seq (.ifElse (.call "mpd_isinfinite" [(.var "x")]) (.seq (.callAssign "expt" "PyUnicode_FromString" [(.str "F")]) (.seq (.ifElse (.binop .eq (.var "expt") (.int 0)) .nop .nop) (.seq (.callAssign "coeff" "Py_BuildValue" [(.str "(i)"), (.int 0)]) (.ifElse (.binop .eq (.var "coeff") (.int 0)) .nop .nop)))) (.seq (.ifElse (.call "mpd_isnan" [(.var "x")]) (.callAssign "expt" "PyUnicode_FromString" [(.ite (.call "mpd_isqnan" [(.var "x")]) (.str "n") (.str "N"))]) (.callAssign "expt" "PyLong_FromSsize_t" [(.opaque "CXXDependentScopeMemberExpr" [])])) (.seq (.ifElse (.binop .eq (.var "expt") (.int 0)) .nop .nop) (.ifElse (.binop .gt (.field (.var "x") "len") (.int 0)) (.seq (.assignField (.var "x") "exp" (.int 0)) (.seq (.exprStmt (.call "mpd_clear_flags" [(.var "x")])) (.seq (.callAssign "intstring" "mpd_to_sci" [(.var "x"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "intstring") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "intlen" "strlen" [(.var "intstring")]) (.seq (.callAssign "coeff" "PyTuple_New" [(.var "intlen")]) (.seq (.ifElse (.binop .eq (.var "coeff") (.int 0)) .nop .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "intlen")) (.seq (.seq (.callAssign "tmp" "PyLong_FromLong" [(.binop .sub (.index (.var "intstring") (.var "i")) (.int 48))]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "coeff"), (.var "i"), (.var "tmp")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))))))) (.seq (.callAssign "coeff" "PyTuple_New" [(.int 0)]) (.ifElse (.binop .eq (.var "coeff") (.int 0)) .nop .nop)))))) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "result" "PyObject_CallFunctionObjArgs" [(.field (.var "state") "DecimalTuple"), (.var "sign"), (.var "coeff"), (.var "expt"), (.int 0)]) (.seq (.ifElse (.var "x") (.exprStmt (.call "mpd_del" [(.var "x")])) .nop) (.seq (.ifElse (.var "intstring") (.exprStmt (.call "mpd_free" [(.var "intstring")])) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "sign")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "coeff")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "expt")])) (.ret (.var "result"))))))))))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_cls : CVal),
    (let s_1 := defaultCEnv "mpd_qncopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_sign" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] (s_1.2.setExc (some "MemoryError")); let s_3 := defaultCEnv "PyLong_FromUnsignedLong" [s_2.1] s_2.2; let s_4 := defaultCEnv "mpd_isinfinite" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromString" [(CVal.str "F")] s_4.2; let s_6 := defaultCEnv "Py_BuildValue" [(CVal.str "(i)"), (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyType_GetModuleState" [a_cls] s_6.2; let s_8 := defaultCEnv "PyObject_CallFunctionObjArgs" [(fieldVal s_7.2 s_7.1 "DecimalTuple"), s_3.1, s_6.1, s_5.1, (CVal.int 0)] s_7.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (s_1.1).truthy = true → ((CVal.int 0)).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_fn (fuel + 2)) [a_self, a_cls] h).exc.isSome = true ∧ callCFuncRet (c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_fn (fuel + 2)) [a_self, a_cls] h = s_8.1)))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_thm : c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_spec c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:5475-5491` (`_decimal_Decimal_same_quantum_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_fn : CFunc :=
  { name := "_decimal_Decimal_same_quantum_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5475
    lineEnd := 5491
    params := ["self", "cls", "other", "context"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "self"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "other"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.assignLocal "result" (.ite (.call "mpd_same_quantum" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" []))]) (.call "incr_true" []) (.call "incr_false" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.var "result"))))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_other : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_fn [a_self, a_cls, a_other, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_fn [a_self, a_cls, a_other, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_fn [a_self, a_cls, a_other, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_thm : c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_spec c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_fn; c_wp_v3

/-- Mirror of `Modules/_decimal/_decimal.c:6755-6799` (`_decimal_Context_power_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_fn : CFunc :=
  { name := "_decimal_Context_power_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6755
    lineEnd := 6799
    params := ["context", "cls", "base", "exp", "mod"]
    body := (.seq (.assignLocal "c" (.int 0)) (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "base"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "exp"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" []))) (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "c")), (.var "mod"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.var "c")))) .nop) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "c")])) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.exprStmt (.call "mpd_qpow" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "mpd_qpowmod" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.exprStmt (.call "Py_DECREF" [(.var "c")])))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_spec : Prop :=
  ∀ (h : CHeap) (o_context : Nat) (a_cls : CVal) (a_base : CVal) (a_exp : CVal) (a_mod : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_base, (CVal.ptr o_context)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_fn [(CVal.ptr o_context), a_cls, a_base, a_exp, a_mod] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_base, (CVal.ptr o_context)] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_exp, (CVal.ptr o_context)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_fn [(CVal.ptr o_context), a_cls, a_base, a_exp, a_mod] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_base, (CVal.ptr o_context)] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_exp, (CVal.ptr o_context)] s_1.2; let s_3 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr (CVal.int 0)), a_mod, (CVal.ptr o_context)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne a_mod (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_fn [(CVal.ptr o_context), a_cls, a_base, a_exp, a_mod] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_thm : c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_spec c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_fn; c_wp_v3

/-- Mirror of `Modules/_elementtree.c:377-406` (`get_attrib_from_keywords`). -/
def c_Modules__elementtree_c_get_attrib_from_keywords_L377_fn : CFunc :=
  { name := "get_attrib_from_keywords"
    pyFile := "Modules/_elementtree.c"
    lineStart := 377
    lineEnd := 406
    params := ["kwds"]
    body := (.seq (.ifElse (.binop .lt (.call "PyDict_PopString" [(.var "kwds"), (.str "attrib"), (.unop .addr (.var "attrib"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "attrib") (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "attrib")]), (.binop .shl (.int 1) (.int 29))]) (.call "__cwp_PyObject_TypeCheck" [(.var "attrib"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attrib must be dict or frozendict, not %T"), (.var "attrib")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "attrib")), (.call "_PyDict_CopyAsDict" [(.var "attrib")])]))) (.callAssign "attrib" "PyDict_New" [])) (.seq (.ifElse (.binop .and (.binop .ne (.var "attrib") (.int 0)) (.binop .lt (.call "PyDict_Update" [(.var "attrib"), (.var "kwds")]) (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.int 0))) .nop) (.ret (.var "attrib"))))) }

def c_Modules__elementtree_c_get_attrib_from_keywords_L377_spec : Prop :=
  ∀ (h : CHeap) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyDict_PopString" [a_kwds, (CVal.str "attrib"), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_get_attrib_from_keywords_L377_fn [a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_PopString" [a_kwds, (CVal.str "attrib"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; let s_3 := defaultCEnv "PyDict_Update" [s_2.1, a_kwds] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__elementtree_c_get_attrib_from_keywords_L377_fn [a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_PopString" [a_kwds, (CVal.str "attrib"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; let s_3 := defaultCEnv "PyDict_Update" [s_2.1, a_kwds] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__elementtree_c_get_attrib_from_keywords_L377_fn [a_kwds] h = s_2.1)))

theorem c_Modules__elementtree_c_get_attrib_from_keywords_L377_thm : c_Modules__elementtree_c_get_attrib_from_keywords_L377_spec := by unfold c_Modules__elementtree_c_get_attrib_from_keywords_L377_spec c_Modules__elementtree_c_get_attrib_from_keywords_L377_fn; c_wp_v3

/-- Mirror of `Modules/_elementtree.c:2230-2339` (`elementiter_next`). -/
def c_Modules__elementtree_c_elementiter_next_L2230_fn (fuel : Nat) : CFunc :=
  { name := "elementiter_next"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2230
    lineEnd := 2339
    params := ["op"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.whileLoop fuel (.int 1) (.seq (.ifElse (.unop .not (.field (.var "it") "parent_stack_used")) (.seq (.ifElse (.unop .not (.field (.var "it") "root_element")) (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_StopIteration")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "elem" (.field (.var "it") "root_element")) (.assignField (.var "it") "root_element" (.int 0)))) (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "it") "parent_stack") (.binop .sub (.field (.var "it") "parent_stack_used") (.int 1))))) (.seq (.assignLocal "child_index" (.field (.var "item") "child_index")) (.seq (.assignLocal "elem" (.field (.var "item") "parent")) (.seq (.assignLocal "extra" (.field (.var "elem") "extra")) (.seq (.ifElse (.binop .or (.unop .not (.var "extra")) (.binop .ge (.var "child_index") (.field (.var "extra") "length"))) (.seq (.assignField (.var "it") "parent_stack_used" (.binop .sub (.field (.var "it") "parent_stack_used") (.int 1))) (.seq (.ifElse (.binop .and (.field (.var "it") "gettext") (.field (.var "it") "parent_stack_used")) (.callAssign "text" "element_get_tail" [(.var "elem")]) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])))) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "it")]) (.seq (.callAssign "st" "get_elementtree_state_by_type" [(.var "tp")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.index (.field (.var "extra") "children") (.var "child_index")), (.field (.var "st") "Element_Type")])])) (.seq (.callAssign "elem" "__cwp_Py_NewRef" [(.index (.field (.var "extra") "children") (.var "child_index"))]) (.assignField (.var "item") "child_index" (.binop .add (.field (.var "item") "child_index") (.int 1))))))))))))) (.seq (.ifElse (.binop .lt (.call "parent_stack_push_new" [(.var "it"), (.var "elem")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.field (.var "it") "gettext") (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "elem") "tag") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "elem") "tag")]), (.binop .shl (.int 1) (.int 28))]))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])) .nop) (.callAssign "text" "element_get_text" [(.var "elem")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "it") "sought_tag") (.unop .addr (.opaque "Py_None" []))) (.ret (.var "elem")) .nop) (.seq (.callAssign "rc" "PyObject_RichCompareBool" [(.field (.var "elem") "tag"), (.field (.var "it") "sought_tag"), (.int 2)]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.ret (.var "elem")) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "elem")])) (.seq (.ifElse (.unop .not (.var "text")) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "text") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "text")])) (.seq (.callAssign "rc" "PyObject_IsTrue" [(.var "text")]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.ret (.var "text")) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "text")])) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop)))))))))))))))) (.ret (.int 0)))) }

def c_Modules__elementtree_c_elementiter_next_L2230_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat),
    (((CVal.int 1)).truthy = true → ((evalUnOp .not (h.fields o_op "parent_stack_used"))).truthy = true → ((evalUnOp .not (h.fields o_op "root_element"))).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c_elementiter_next_L2230_fn (fuel + 2)) [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__elementtree_c_elementiter_next_L2230_fn (fuel + 2)) [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "parent_stack_push_new" [(CVal.ptr o_op), (h.fields o_op "root_element")] (h.setField o_op "root_element" (CVal.int 0)); (((CVal.int 1)).truthy = true → ((evalUnOp .not (h.fields o_op "parent_stack_used"))).truthy = true → ((evalUnOp .not (h.fields o_op "root_element"))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c_elementiter_next_L2230_fn (fuel + 2)) [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__elementtree_c_elementiter_next_L2230_fn (fuel + 2)) [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_elementiter_next_L2230_thm : c_Modules__elementtree_c_elementiter_next_L2230_spec := by unfold c_Modules__elementtree_c_elementiter_next_L2230_spec c_Modules__elementtree_c_elementiter_next_L2230_fn; c_wp_v3

/-- Mirror of `Modules/_elementtree.c:2433-2461` (`treebuilder_new`). -/
def c_Modules__elementtree_c_treebuilder_new_L2433_fn : CFunc :=
  { name := "treebuilder_new"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2433
    lineEnd := 2461
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "t" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "t") (.int 0)) (.seq (.assignField (.var "t") "root" (.int 0)) (.seq (.assignField (.var "t") "this" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "t") "last" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "t") "data" (.int 0)) (.seq (.assignField (.var "t") "element_factory" (.int 0)) (.seq (.assignField (.var "t") "comment_factory" (.int 0)) (.seq (.assignField (.var "t") "pi_factory" (.int 0)) (.seq (.assignField (.var "t") "stack" (.call "PyList_New" [(.int 20)])) (.seq (.ifElse (.unop .not (.field (.var "t") "stack")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.field (.var "t") "this")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.field (.var "t") "last")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "t")])) (.ret (.int 0))))) .nop) (.seq (.assignField (.var "t") "index" (.int 0)) (.seq (.assignField (.var "t") "events_append" (.int 0)) (.seq (.assignField (.var "t") "start_event_obj" (.int 0)) (.seq (.assignField (.var "t") "start_ns_event_obj" (.int 0)) (.seq (.assignField (.var "t") "comment_event_obj" (.int 0)) (.seq (.assignField (.var "t") "insert_comments" (.int 0)) (.assignField (.var "t") "state" (.call "get_elementtree_state_by_type" [(.var "type")]))))))))))))))))) .nop) (.ret (.var "t")))) }

def c_Modules__elementtree_c_treebuilder_new_L2433_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_1.2 s_1.1 "root" (CVal.int 0)); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_2.2 s_1.1 "this" s_2.1); let s_4 := defaultCEnv "PyList_New" [(CVal.int 20)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_3.2 s_1.1 "last" s_3.1) s_1.1 "data" (CVal.int 0)) s_1.1 "element_factory" (CVal.int 0)) s_1.1 "comment_factory" (CVal.int 0)) s_1.1 "pi_factory" (CVal.int 0)); (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal s_4.2 s_1.1 "stack" s_4.1) s_1.1 "stack"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_new_L2433_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_1.2 s_1.1 "root" (CVal.int 0)); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_2.2 s_1.1 "this" s_2.1); let s_4 := defaultCEnv "PyList_New" [(CVal.int 20)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_3.2 s_1.1 "last" s_3.1) s_1.1 "data" (CVal.int 0)) s_1.1 "element_factory" (CVal.int 0)) s_1.1 "comment_factory" (CVal.int 0)) s_1.1 "pi_factory" (CVal.int 0)); (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal s_4.2 s_1.1 "stack" s_4.1) s_1.1 "stack"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_new_L2433_fn [a_type, a_args, a_kwds] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_new_L2433_fn [a_type, a_args, a_kwds] h = s_1.1)))

theorem c_Modules__elementtree_c_treebuilder_new_L2433_thm : c_Modules__elementtree_c_treebuilder_new_L2433_spec := by unfold c_Modules__elementtree_c_treebuilder_new_L2433_spec c_Modules__elementtree_c_treebuilder_new_L2433_fn; c_wp_v3

/-- Mirror of `Modules/_functoolsmodule.c:161-322` (`partial_new`). -/
def c_Modules__functoolsmodule_c_partial_new_L161_fn (fuel : Nat) : CFunc :=
  { name := "partial_new"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 161
    lineEnd := 322
    params := ["type", "args", "kw"]
    body := (.seq (.assignLocal "pto_phcount" (.int 0)) (.seq (.assignLocal "new_nargs" (.binop .sub (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.int 1))) (.seq (.ifElse (.binop .lt (.var "new_nargs") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "type 'partial' takes at least one argument")])) (.ret (.int 0))) .nop) (.seq (.callAssign "func" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.int 0)]) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "func")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "the first argument must be callable")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_functools_state_by_type" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "phold" (.field (.var "state") "placeholder")) (.seq (.ifElse (.binop .and (.var "new_nargs") (.binop .eq (.call "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "new_nargs")]) (.var "phold"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "trailing Placeholders are not allowed")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "kw") (.int 0)) (.seq (.assignLocal "pos" (.int 0)) (.whileLoop fuel (.call "PyDict_Next" [(.var "kw"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "val"))]) (.ifElse (.binop .eq (.var "val") (.var "phold")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Placeholder cannot be passed as a keyword argument")])) (.ret (.int 0))) .nop))) .nop) (.seq (.assignLocal "pto_args" (.int 0)) (.seq (.callAssign "res" "__cwp_PyObject_TypeCheck" [(.var "func"), (.field (.var "state") "partial_type")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.int 1)) (.seq (.assignLocal "part" (.var "func")) (.ifElse (.binop .eq (.field (.var "part") "dict") (.int 0)) (.seq (.assignLocal "pto_args" (.field (.var "part") "args")) (.seq (.assignLocal "pto_kw" (.field (.var "part") "kw")) (.seq (.assignLocal "func" (.field (.var "part") "fn")) (.seq (.assignLocal "pto_phcount" (.field (.var "part") "phcount")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "pto_args")]), (.binop .shl (.int 1) (.int 26))])])) (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "pto_kw")]), (.binop .shl (.int 1) (.int 29))])]))))))) .nop)) .nop) (.seq (.callAssign "pto" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "pto") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "pto") "fn" (.call "__cwp_Py_NewRef" [(.var "func")])) (.seq (.assignField (.var "pto") "placeholder" (.var "phold")) (.seq (.callAssign "new_args" "PyTuple_GetSlice" [(.var "args"), (.int 1), (.binop .add (.var "new_nargs") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "new_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pto")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "phcount" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.var "new_nargs") (.int 1))) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_ITEM" [(.var "new_args"), (.var "i")]) (.var "phold")) (.assignLocal "phcount" (.binop .add (.var "phcount") (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .gt (.var "pto_phcount") (.int 0)) (.binop .gt (.var "new_nargs") (.int 0))) (.seq (.callAssign "npargs" "__cwp_PyTuple_GET_SIZE" [(.var "pto_args")]) (.seq (.assignLocal "tot_nargs" (.var "npargs")) (.seq (.ifElse (.binop .gt (.var "new_nargs") (.var "pto_phcount")) (.assignLocal "tot_nargs" (.binop .add (.var "tot_nargs") (.binop .sub (.var "new_nargs") (.var "pto_phcount")))) .nop) (.seq (.callAssign "tot_args" "PyTuple_New" [(.var "tot_nargs")]) (.seq (.ifElse (.binop .eq (.var "tot_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_args")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pto")])) (.ret (.int 0)))) .nop) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "j" (.int 0))) (.whileLoop fuel (.binop .lt (.var "i") (.var "tot_nargs")) (.seq (.seq (.ifElse (.binop .lt (.var "i") (.var "npargs")) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "pto_args"), (.var "i")]) (.ifElse (.binop .and (.binop .lt (.var "j") (.var "new_nargs")) (.binop .eq (.var "item") (.var "phold"))) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "new_args"), (.var "j")]) (.seq (.assignLocal "j" (.binop .add (.var "j") (.int 1))) (.assignLocal "pto_phcount" (.binop .sub (.var "pto_phcount") (.int 1))))) .nop)) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "new_args"), (.var "j")]) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "tot_args"), (.var "i"), (.var "item")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "pto") "args" (.var "tot_args")) (.seq (.assignField (.var "pto") "phcount" (.binop .add (.var "pto_phcount") (.var "phcount"))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_args")])))))))))) (.ifElse (.binop .eq (.var "pto_args") (.int 0)) (.seq (.assignField (.var "pto") "args" (.var "new_args")) (.assignField (.var "pto") "phcount" (.var "phcount"))) (.seq (.assignField (.var "pto") "args" (.call "PySequence_Concat" [(.var "pto_args"), (.var "new_args")])) (.seq (.assignField (.var "pto") "phcount" (.binop .add (.var "pto_phcount") (.var "phcount"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_args")])) (.seq (.ifElse (.binop .eq (.field (.var "pto") "args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pto")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "pto") "args")]), (.binop .shl (.int 1) (.int 26))])])))))))) (.seq (.ifElse (.binop .or (.binop .eq (.var "pto_kw") (.int 0)) (.binop .eq (.call "__cwp_PyDict_GET_SIZE" [(.var "pto_kw")]) (.int 0))) (.ifElse (.binop .eq (.var "kw") (.int 0)) (.assignField (.var "pto") "kw" (.call "PyDict_New" [])) (.ifElse (.call "_PyObject_IsUniquelyReferenced" [(.var "kw")]) (.assignField (.var "pto") "kw" (.call "__cwp_Py_NewRef" [(.var "kw")])) (.assignField (.var "pto") "kw" (.call "PyDict_Copy" [(.var "kw")])))) (.seq (.assignField (.var "pto") "kw" (.call "PyDict_Copy" [(.var "pto_kw")])) (.ifElse (.binop .and (.binop .ne (.var "kw") (.int 0)) (.binop .ne (.field (.var "pto") "kw") (.int 0))) (.ifElse (.binop .ne (.call "PyDict_Merge" [(.field (.var "pto") "kw"), (.var "kw"), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pto")])) (.ret (.int 0))) .nop) .nop))) (.seq (.ifElse (.binop .eq (.field (.var "pto") "kw") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pto")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "partial_setvectorcall" [(.var "pto")])) (.ret (.var "pto")))))))))))))))))))))))))))) }

def c_Modules__functoolsmodule_c_partial_new_L161_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_args : Nat) (o_kw : Nat),
    (((evalBinOp .lt (evalBinOp .sub (h.fields o_args "__size__") (CVal.int 1)) (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__functoolsmodule_c_partial_new_L161_fn (fuel + 2)) [a_type, (CVal.ptr o_args), (CVal.ptr o_kw)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__functoolsmodule_c_partial_new_L161_fn (fuel + 2)) [a_type, (CVal.ptr o_args), (CVal.ptr o_kw)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_args), (CVal.int 0)] h; let s_2 := defaultCEnv "PyCallable_Check" [s_1.1] s_1.2; (((evalBinOp .lt (evalBinOp .sub (h.fields o_args "__size__") (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Modules__functoolsmodule_c_partial_new_L161_fn (fuel + 2)) [a_type, (CVal.ptr o_args), (CVal.ptr o_kw)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__functoolsmodule_c_partial_new_L161_fn (fuel + 2)) [a_type, (CVal.ptr o_args), (CVal.ptr o_kw)] h = (CVal.int 0))))

theorem c_Modules__functoolsmodule_c_partial_new_L161_thm : c_Modules__functoolsmodule_c_partial_new_L161_spec := by unfold c_Modules__functoolsmodule_c_partial_new_L161_spec c_Modules__functoolsmodule_c_partial_new_L161_fn; c_wp_v3

/-- Mirror of `Modules/_functoolsmodule.c:1620-1692` (`lru_cache_new`). -/
def c_Modules__functoolsmodule_c_lru_cache_new_L1620_fn : CFunc :=
  { name := "lru_cache_new"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1620
    lineEnd := 1692
    params := ["type", "args", "kw"]
    body := (.seq (.assignLocal "keywords" (.opaque "init_list" [(.str "user_function"), (.str "maxsize"), (.str "typed"), (.str "cache_info_type")])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kw"), (.str "OOpO:lru_cache"), (.var "keywords"), (.unop .addr (.var "func")), (.unop .addr (.var "maxsize_O")), (.unop .addr (.var "typed"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "func")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "the first argument must be callable")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_functools_state_by_type" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "maxsize_O") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "wrapper" (.var "infinite_lru_cache_wrapper")) (.assignLocal "maxsize" (.unop .neg (.int 1)))) (.ifElse (.call "PyIndex_Check" [(.var "maxsize_O")]) (.seq (.callAssign "maxsize" "PyNumber_AsSsize_t" [(.var "maxsize_O"), (.var "PyExc_OverflowError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "maxsize") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "maxsize") (.int 0)) (.assignLocal "maxsize" (.int 0)) .nop) (.ifElse (.binop .eq (.var "maxsize") (.int 0)) (.assignLocal "wrapper" (.var "uncached_lru_cache_wrapper")) (.assignLocal "wrapper" (.var "bounded_lru_cache_wrapper")))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "maxsize should be integer or None")])) (.ret (.int 0))))) (.seq (.ifElse (.unop .not (.call "PyDict_New" [])) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cachedict")])) (.ret (.int 0))) .nop) (.seq (.assignField (.field (.var "obj") "root") "prev" (.unop .addr (.field (.var "obj") "root"))) (.seq (.assignField (.field (.var "obj") "root") "next" (.unop .addr (.field (.var "obj") "root"))) (.seq (.assignField (.var "obj") "wrapper" (.var "wrapper")) (.seq (.assignField (.var "obj") "typed" (.var "typed")) (.seq (.assignField (.var "obj") "cache" (.var "cachedict")) (.seq (.assignField (.var "obj") "func" (.call "__cwp_Py_NewRef" [(.var "func")])) (.seq (.assignField (.var "obj") "misses" (.int 0)) (.seq (.assignField (.var "obj") "maxsize" (.var "maxsize")) (.seq (.assignField (.var "obj") "kwd_mark" (.call "__cwp_Py_NewRef" [(.field (.var "state") "kwd_mark")])) (.seq (.assignField (.var "obj") "lru_list_elem_type" (.call "__cwp_Py_NewRef" [(.field (.var "state") "lru_list_elem_type")])) (.seq (.assignField (.var "obj") "cache_info_type" (.call "__cwp_Py_NewRef" [(.var "cache_info_type")])) (.seq (.assignField (.var "obj") "dict" (.int 0)) (.seq (.assignField (.var "obj") "weakreflist" (.int 0)) (.ret (.var "obj")))))))))))))))))))))))) }

def c_Modules__functoolsmodule_c_lru_cache_new_L1620_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kw : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kw, (CVal.str "OOpO:lru_cache"), (CVal.opaque "init_list" [(CVal.str "user_function"), (CVal.str "maxsize"), (CVal.str "typed"), (CVal.str "cache_info_type")]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c_lru_cache_new_L1620_fn [a_type, a_args, a_kw] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kw, (CVal.str "OOpO:lru_cache"), (CVal.opaque "init_list" [(CVal.str "user_function"), (CVal.str "maxsize"), (CVal.str "typed"), (CVal.str "cache_info_type")]), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyCallable_Check" [CVal.null] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__functoolsmodule_c_lru_cache_new_L1620_fn [a_type, a_args, a_kw] h).exc.isSome = true ∧ callCFuncRet c_Modules__functoolsmodule_c_lru_cache_new_L1620_fn [a_type, a_args, a_kw] h = (CVal.int 0))))

theorem c_Modules__functoolsmodule_c_lru_cache_new_L1620_thm : c_Modules__functoolsmodule_c_lru_cache_new_L1620_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_new_L1620_spec c_Modules__functoolsmodule_c_lru_cache_new_L1620_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Modules-abc-c-add-to-weak-set-L223"
    pyFile := "Modules/_abc.c"
    pyFns := ["_add_to_weak_set"]
    statement := "_add_to_weak_set satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_abc.c:223-257"
    status := .proven
    prop := ``c_Modules__abc_c__add_to_weak_set_L223_spec
    thm := some ``c_Modules__abc_c__add_to_weak_set_L223_thm },
  { id := "c-wp-Modules-abc-c-abc-abc-instancecheck-impl-L622"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc__abc_instancecheck_impl"]
    statement := "_abc__abc_instancecheck_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_abc.c:622-696"
    status := .proven
    prop := ``c_Modules__abc_c__abc__abc_instancecheck_impl_L622_spec
    thm := some ``c_Modules__abc_c__abc__abc_instancecheck_impl_L622_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-init-impl-L2313"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task___init___impl"]
    statement := "_asyncio_Task___init___impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_asynciomodule.c:2313-2408"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task___init___impl_L2313_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-CDataType-in-dll-impl-L1000"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["CDataType_in_dll_impl"]
    statement := "CDataType_in_dll_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1000-1064"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_spec
    thm := some ``c_Modules__ctypes__ctypes_c_CDataType_in_dll_impl_L1000_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCArrayType-Type-value-set-impl-L1555"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCArrayType_Type_value_set_impl"]
    statement := "_ctypes_PyCArrayType_Type_value_set_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1555-1589"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_set_impl_L1555_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-make-funcptrtype-dict-L2749"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["make_funcptrtype_dict"]
    statement := "make_funcptrtype_dict satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2749-2824"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_spec
    thm := some ``c_Modules__ctypes__ctypes_c_make_funcptrtype_dict_L2749_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-GetContainer-L2902"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_GetContainer"]
    statement := "PyCData_GetContainer satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:2902-2925"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_GetContainer_L2902_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCFuncPtr-call-L4599"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCFuncPtr_call"]
    statement := "PyCFuncPtr_call satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:4599-4749"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_call_L4599_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-subscript-L5828"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_subscript"]
    statement := "Pointer_subscript satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:5828-5982"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_subscript_L5828_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-cast-check-pointertype-L6128"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["cast_check_pointertype"]
    statement := "cast_check_pointertype satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:6128-6153"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_spec
    thm := some ``c_Modules__ctypes__ctypes_c_cast_check_pointertype_L6128_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-new-impl-L67"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_new_impl"]
    statement := "PyCField_new_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_ctypes/cfield.c:67-234"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_new_impl_L67_thm },
  { id := "c-wp-Modules-datetimemodule-c-tzinfo-fromutc-L4179"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["tzinfo_fromutc"]
    statement := "tzinfo_fromutc satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_datetimemodule.c:4179-4249"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_spec
    thm := some ``c_Modules__datetimemodule_c_tzinfo_fromutc_L4179_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-from-timet-and-us-L5614"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_from_timet_and_us"]
    statement := "datetime_from_timet_and_us satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_datetimemodule.c:5614-5661"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_from_timet_and_us_L5614_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-datetime-fromtimestamp-impl-L5783"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_datetime_fromtimestamp_impl"]
    statement := "datetime_datetime_fromtimestamp_impl satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_datetimemodule.c:5783-5803"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_datetime_fromtimestamp_impl_L5783_thm },
  { id := "c-wp-Modules-decimal-decimal-c-flags-as-list-L448"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["flags_as_list"]
    statement := "flags_as_list satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:448-478"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_flags_as_list_L448_spec
    thm := some ``c_Modules__decimal__decimal_c_flags_as_list_L448_thm },
  { id := "c-wp-Modules-decimal-decimal-c-signals-as-list-L481"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signals_as_list"]
    statement := "signals_as_list satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:481-501"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signals_as_list_L481_spec
    thm := some ``c_Modules__decimal__decimal_c_signals_as_list_L481_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-replace-fillchar-L3645"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_replace_fillchar"]
    statement := "dec_replace_fillchar satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:3645-3651"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_replace_fillchar_L3645_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-as-tuple-impl-L4306"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_as_tuple_impl"]
    statement := "_decimal_Decimal_as_tuple_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_decimal/_decimal.c:4306-4398"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_as_tuple_impl_L4306_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-same-quantum-impl-L5475"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_same_quantum_impl"]
    statement := "_decimal_Decimal_same_quantum_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5475-5491"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_same_quantum_impl_L5475_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-power-impl-L6755"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_power_impl"]
    statement := "_decimal_Context_power_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_decimal/_decimal.c:6755-6799"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_power_impl_L6755_thm },
  { id := "c-wp-Modules-elementtree-c-get-attrib-from-keywords-L377"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["get_attrib_from_keywords"]
    statement := "get_attrib_from_keywords satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_elementtree.c:377-406"
    status := .proven
    prop := ``c_Modules__elementtree_c_get_attrib_from_keywords_L377_spec
    thm := some ``c_Modules__elementtree_c_get_attrib_from_keywords_L377_thm },
  { id := "c-wp-Modules-elementtree-c-elementiter-next-L2230"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["elementiter_next"]
    statement := "elementiter_next satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:2230-2339"
    status := .proven
    prop := ``c_Modules__elementtree_c_elementiter_next_L2230_spec
    thm := some ``c_Modules__elementtree_c_elementiter_next_L2230_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-new-L2433"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_new"]
    statement := "treebuilder_new satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/_elementtree.c:2433-2461"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_new_L2433_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_new_L2433_thm },
  { id := "c-wp-Modules-functoolsmodule-c-partial-new-L161"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["partial_new"]
    statement := "partial_new satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_functoolsmodule.c:161-322"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_partial_new_L161_spec
    thm := some ``c_Modules__functoolsmodule_c_partial_new_L161_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-new-L1620"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_new"]
    statement := "lru_cache_new satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_functoolsmodule.c:1620-1692"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_new_L1620_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_new_L1620_thm }
]

end PyLean.CWP.CWave30a
