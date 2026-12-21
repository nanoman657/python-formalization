import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/funcobject.c:18-27` (`func_event_name`). -/
def c_Objects_funcobject_c_func_event_name_L18_fn : CFunc :=
  { name := "func_event_name"
    pyFile := "Objects/funcobject.c"
    lineStart := 18
    lineEnd := 27
    params := ["event"]
    body := (.seq (.switch (.var "event") [(0, (.ret (.str "PyFunction_EVENT_CREATE"))), (1, (.ret (.str "PyFunction_EVENT_DESTROY"))), (2, (.ret (.str "PyFunction_EVENT_MODIFY_CODE"))), (3, (.ret (.str "PyFunction_EVENT_MODIFY_DEFAULTS"))), (4, (.ret (.str "PyFunction_EVENT_MODIFY_KWDEFAULTS"))), (5, (.ret (.str "PyFunction_EVENT_MODIFY_QUALNAME")))] .nop) (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Objects_funcobject_c_func_event_name_L18_spec : Prop :=
  ∀ (h : CHeap) (i_event : Int),
    (i_event = 0 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_CREATE"))) ∧
    (i_event = 1 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_DESTROY"))) ∧
    (i_event = 2 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_MODIFY_CODE"))) ∧
    (i_event = 3 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_MODIFY_DEFAULTS"))) ∧
    (i_event = 4 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_MODIFY_KWDEFAULTS"))) ∧
    (i_event = 5 → (callCFuncRet c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h = (CVal.str "PyFunction_EVENT_MODIFY_QUALNAME"))) ∧
    ((i_event == 0) = false → (i_event == 1) = false → (i_event == 2) = false → (i_event == 3) = false → (i_event == 4) = false → (i_event == 5) = false → ((callCFuncHeap c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Objects_funcobject_c_func_event_name_L18_fn [(CVal.int i_event)] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Objects_funcobject_c_func_event_name_L18_thm : c_Objects_funcobject_c_func_event_name_L18_spec := by unfold c_Objects_funcobject_c_func_event_name_L18_spec c_Objects_funcobject_c_func_event_name_L18_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:53-79` (`handle_func_event`). -/
def c_Objects_funcobject_c_handle_func_event_L53_fn : CFunc :=
  { name := "handle_func_event"
    pyFile := "Objects/funcobject.c"
    lineStart := 53
    lineEnd := 79
    params := ["event", "func", "new_value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.field (.var "interp") "active_func_watchers") (.exprStmt (.call "notify_func_watchers" [(.var "interp"), (.var "event"), (.var "func"), (.var "new_value")])) .nop) (.switch (.var "event") [(2, .nop)] .nop))))) }

def c_Objects_funcobject_c_handle_func_event_L53_spec : Prop :=
  ∀ (h : CHeap) (i_event : Int) (a_func : CVal) (a_new_value : CVal),
    (((fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "active_func_watchers")).truthy = true → i_event = 2 → ((callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).fields = ((defaultCEnv "notify_func_watchers" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_event), a_func, a_new_value] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).exc = ((defaultCEnv "notify_func_watchers" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_event), a_func, a_new_value] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc)) ∧
    (((fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "active_func_watchers")).truthy = true → (i_event == 2) = false → ((callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).fields = ((defaultCEnv "notify_func_watchers" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_event), a_func, a_new_value] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).exc = ((defaultCEnv "notify_func_watchers" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (CVal.int i_event), a_func, a_new_value] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc)) ∧
    (((fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "active_func_watchers")).truthy = false → i_event = 2 → ((callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).fields = ((defaultCEnv "_PyInterpreterState_GET" [] h).2).fields ∧ (callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).exc = ((defaultCEnv "_PyInterpreterState_GET" [] h).2).exc)) ∧
    (((fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "active_func_watchers")).truthy = false → (i_event == 2) = false → ((callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).fields = ((defaultCEnv "_PyInterpreterState_GET" [] h).2).fields ∧ (callCFuncHeap c_Objects_funcobject_c_handle_func_event_L53_fn [(CVal.int i_event), a_func, a_new_value] h).exc = ((defaultCEnv "_PyInterpreterState_GET" [] h).2).exc))

theorem c_Objects_funcobject_c_handle_func_event_L53_thm : c_Objects_funcobject_c_handle_func_event_L53_spec := by unfold c_Objects_funcobject_c_handle_func_event_L53_spec c_Objects_funcobject_c_handle_func_event_L53_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:98-114` (`PyFunction_ClearWatcher`). -/
def c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn : CFunc :=
  { name := "PyFunction_ClearWatcher"
    pyFile := "Objects/funcobject.c"
    lineStart := 98
    lineEnd := 114
    params := ["watcher_id"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .or (.binop .lt (.var "watcher_id") (.int 0)) (.binop .ge (.var "watcher_id") (.int 8))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid func watcher ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "func_watchers") (.var "watcher_id"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "no func watcher set for ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignIndex (.field (.var "interp") "func_watchers") (.var "watcher_id") (.int 0)) (.seq (.assignField (.var "interp") "active_func_watchers" (.binop .band (.field (.var "interp") "active_func_watchers") (.unop .bnot (.binop .shl (.int 1) (.var "watcher_id"))))) (.ret (.int 0))))))) }

def c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_spec : Prop :=
  ∀ (h : CHeap) (i_watcher_id : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "func_watchers") (CVal.int i_watcher_id)))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "func_watchers") (CVal.int i_watcher_id)))).truthy = false → (callCFuncRet c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_thm : c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_spec := by unfold c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_spec c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1891-1894` (`sm_set___annotations__`). -/
def c_Objects_funcobject_c_sm_set___annotations___L1891_fn : CFunc :=
  { name := "sm_set___annotations__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1891
    lineEnd := 1894
    params := ["self", "value", "closure"]
    body := (.ret (.call "descriptor_set_wrapped_attribute" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base")), (.var "value"), (.str "staticmethod")])) }

def c_Objects_funcobject_c_sm_set___annotations___L1891_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_set___annotations___L1891_fn [a_self, a_value, a_closure] h = (defaultCEnv "descriptor_set_wrapped_attribute" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base")), a_value, (CVal.str "staticmethod")] h).1

theorem c_Objects_funcobject_c_sm_set___annotations___L1891_thm : c_Objects_funcobject_c_sm_set___annotations___L1891_spec := by unfold c_Objects_funcobject_c_sm_set___annotations___L1891_spec c_Objects_funcobject_c_sm_set___annotations___L1891_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1897-1901` (`sm_get___annotate__`). -/
def c_Objects_funcobject_c_sm_get___annotate___L1897_fn : CFunc :=
  { name := "sm_get___annotate__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1897
    lineEnd := 1901
    params := ["self", "closure"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.ret (.call "descriptor_get_wrapped_attribute" [(.field (.var "sm") "sm_callable"), (.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base"))]))) }

def c_Objects_funcobject_c_sm_get___annotate___L1897_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_get___annotate___L1897_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "descriptor_get_wrapped_attribute" [(h.fields o_self "sm_callable"), (CVal.ptr o_self), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base"))] h).1

theorem c_Objects_funcobject_c_sm_get___annotate___L1897_thm : c_Objects_funcobject_c_sm_get___annotate___L1897_spec := by unfold c_Objects_funcobject_c_sm_get___annotate___L1897_spec c_Objects_funcobject_c_sm_get___annotate___L1897_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1904-1907` (`sm_set___annotate__`). -/
def c_Objects_funcobject_c_sm_set___annotate___L1904_fn : CFunc :=
  { name := "sm_set___annotate__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1904
    lineEnd := 1907
    params := ["self", "value", "closure"]
    body := (.ret (.call "descriptor_set_wrapped_attribute" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base")), (.var "value"), (.str "staticmethod")])) }

def c_Objects_funcobject_c_sm_set___annotate___L1904_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_set___annotate___L1904_fn [a_self, a_value, a_closure] h = (defaultCEnv "descriptor_set_wrapped_attribute" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base")), a_value, (CVal.str "staticmethod")] h).1

theorem c_Objects_funcobject_c_sm_set___annotate___L1904_thm : c_Objects_funcobject_c_sm_set___annotate___L1904_spec := by unfold c_Objects_funcobject_c_sm_set___annotate___L1904_spec c_Objects_funcobject_c_sm_set___annotate___L1904_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:967-979` (`function___annotations___get_impl`). -/
def c_Objects_funcobject_c_function___annotations___get_impl_L967_fn : CFunc :=
  { name := "function___annotations___get_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 967
    lineEnd := 979
    params := ["self"]
    body := (.seq (.assignLocal "d" (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "self") "func_annotations") (.int 0)) (.binop .or (.binop .eq (.field (.var "self") "func_annotate") (.int 0)) (.unop .not (.call "PyCallable_Check" [(.field (.var "self") "func_annotate")])))) (.seq (.assignField (.var "self") "func_annotations" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "self") "func_annotations") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "d" "func_get_annotation_dict" [(.var "self")]) (.ret (.call "_Py_XNewRef" [(.var "d")]))))) }

def c_Objects_funcobject_c_function___annotations___get_impl_L967_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .and (evalBinOp .eq (h.fields o_self "func_annotations") (CVal.int 0)) (evalBinOp .or (evalBinOp .eq (h.fields o_self "func_annotate") (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).1)))).truthy = true → ((evalBinOp .eq (((defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).2.setField o_self "func_annotations" (defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1).fields o_self "func_annotations") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_function___annotations___get_impl_L967_fn [(CVal.ptr o_self)] h).fields o_self "func_annotations" = (defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1 ∧ (∀ f' : String, f' ≠ "func_annotations" → (callCFuncHeap c_Objects_funcobject_c_function___annotations___get_impl_L967_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Objects_funcobject_c_function___annotations___get_impl_L967_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_self "func_annotations") (CVal.int 0)) (evalBinOp .or (evalBinOp .eq (h.fields o_self "func_annotate") (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).1)))).truthy = true → ((evalBinOp .eq (((defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).2.setField o_self "func_annotations" (defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1).fields o_self "func_annotations") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotations___get_impl_L967_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "func_get_annotation_dict" [(CVal.ptr o_self)] ((defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).2.setField o_self "func_annotations" (defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1)).1] (defaultCEnv "func_get_annotation_dict" [(CVal.ptr o_self)] ((defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).2.setField o_self "func_annotations" (defaultCEnv "PyDict_New" [] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1)).2).1)) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_self "func_annotations") (CVal.int 0)) (evalBinOp .or (evalBinOp .eq (h.fields o_self "func_annotate") (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).1)))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotations___get_impl_L967_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "func_get_annotation_dict" [(CVal.ptr o_self)] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).1] (defaultCEnv "func_get_annotation_dict" [(CVal.ptr o_self)] (defaultCEnv "PyCallable_Check" [(h.fields o_self "func_annotate")] h).2).2).1))

theorem c_Objects_funcobject_c_function___annotations___get_impl_L967_thm : c_Objects_funcobject_c_function___annotations___get_impl_L967_spec := by unfold c_Objects_funcobject_c_function___annotations___get_impl_L967_spec c_Objects_funcobject_c_function___annotations___get_impl_L967_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1615-1619` (`cm_get___annotations__`). -/
def c_Objects_funcobject_c_cm_get___annotations___L1615_fn : CFunc :=
  { name := "cm_get___annotations__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1615
    lineEnd := 1619
    params := ["self", "closure"]
    body := (.seq (.assignLocal "cm" (.var "self")) (.ret (.call "descriptor_get_wrapped_attribute" [(.field (.var "cm") "cm_callable"), (.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base"))]))) }

def c_Objects_funcobject_c_cm_get___annotations___L1615_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_cm_get___annotations___L1615_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "descriptor_get_wrapped_attribute" [(h.fields o_self "cm_callable"), (CVal.ptr o_self), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base"))] h).1

theorem c_Objects_funcobject_c_cm_get___annotations___L1615_thm : c_Objects_funcobject_c_cm_get___annotations___L1615_spec := by unfold c_Objects_funcobject_c_cm_get___annotations___L1615_spec c_Objects_funcobject_c_cm_get___annotations___L1615_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1622-1625` (`cm_set___annotations__`). -/
def c_Objects_funcobject_c_cm_set___annotations___L1622_fn : CFunc :=
  { name := "cm_set___annotations__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1622
    lineEnd := 1625
    params := ["self", "value", "closure"]
    body := (.ret (.call "descriptor_set_wrapped_attribute" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base")), (.var "value"), (.str "classmethod")])) }

def c_Objects_funcobject_c_cm_set___annotations___L1622_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_cm_set___annotations___L1622_fn [a_self, a_value, a_closure] h = (defaultCEnv "descriptor_set_wrapped_attribute" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base")), a_value, (CVal.str "classmethod")] h).1

theorem c_Objects_funcobject_c_cm_set___annotations___L1622_thm : c_Objects_funcobject_c_cm_set___annotations___L1622_spec := by unfold c_Objects_funcobject_c_cm_set___annotations___L1622_spec c_Objects_funcobject_c_cm_set___annotations___L1622_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1628-1632` (`cm_get___annotate__`). -/
def c_Objects_funcobject_c_cm_get___annotate___L1628_fn : CFunc :=
  { name := "cm_get___annotate__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1628
    lineEnd := 1632
    params := ["self", "closure"]
    body := (.seq (.assignLocal "cm" (.var "self")) (.ret (.call "descriptor_get_wrapped_attribute" [(.field (.var "cm") "cm_callable"), (.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base"))]))) }

def c_Objects_funcobject_c_cm_get___annotate___L1628_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_cm_get___annotate___L1628_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "descriptor_get_wrapped_attribute" [(h.fields o_self "cm_callable"), (CVal.ptr o_self), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base"))] h).1

theorem c_Objects_funcobject_c_cm_get___annotate___L1628_thm : c_Objects_funcobject_c_cm_get___annotate___L1628_spec := by unfold c_Objects_funcobject_c_cm_get___annotate___L1628_spec c_Objects_funcobject_c_cm_get___annotate___L1628_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1635-1638` (`cm_set___annotate__`). -/
def c_Objects_funcobject_c_cm_set___annotate___L1635_fn : CFunc :=
  { name := "cm_set___annotate__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1635
    lineEnd := 1638
    params := ["self", "value", "closure"]
    body := (.ret (.call "descriptor_set_wrapped_attribute" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base")), (.var "value"), (.str "classmethod")])) }

def c_Objects_funcobject_c_cm_set___annotate___L1635_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_cm_set___annotate___L1635_fn [a_self, a_value, a_closure] h = (defaultCEnv "descriptor_set_wrapped_attribute" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotate__") "_ascii") "ob_base")), a_value, (CVal.str "classmethod")] h).1

theorem c_Objects_funcobject_c_cm_set___annotate___L1635_thm : c_Objects_funcobject_c_cm_set___annotate___L1635_spec := by unfold c_Objects_funcobject_c_cm_set___annotate___L1635_spec c_Objects_funcobject_c_cm_set___annotate___L1635_fn; c_wp_ext

/-- Mirror of `Objects/funcobject.c:1884-1888` (`sm_get___annotations__`). -/
def c_Objects_funcobject_c_sm_get___annotations___L1884_fn : CFunc :=
  { name := "sm_get___annotations__"
    pyFile := "Objects/funcobject.c"
    lineStart := 1884
    lineEnd := 1888
    params := ["self", "closure"]
    body := (.seq (.assignLocal "sm" (.var "self")) (.ret (.call "descriptor_get_wrapped_attribute" [(.field (.var "sm") "sm_callable"), (.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base"))]))) }

def c_Objects_funcobject_c_sm_get___annotations___L1884_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_funcobject_c_sm_get___annotations___L1884_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "descriptor_get_wrapped_attribute" [(h.fields o_self "sm_callable"), (CVal.ptr o_self), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___annotations__") "_ascii") "ob_base"))] h).1

theorem c_Objects_funcobject_c_sm_get___annotations___L1884_thm : c_Objects_funcobject_c_sm_get___annotations___L1884_spec := by unfold c_Objects_funcobject_c_sm_get___annotations___L1884_spec c_Objects_funcobject_c_sm_get___annotations___L1884_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:481-486` (`init_shared_gil`). -/
def c_Python_ceval_gil_c_init_shared_gil_L481_fn : CFunc :=
  { name := "init_shared_gil"
    pyFile := "Python/ceval_gil.c"
    lineStart := 481
    lineEnd := 486
    params := ["interp", "gil"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "gil_created" [(.var "gil")])])) (.seq (.assignField (.field (.var "interp") "ceval") "gil" (.var "gil")) (.assignField (.field (.var "interp") "ceval") "own_gil" (.int 0)))) }

def c_Python_ceval_gil_c_init_shared_gil_L481_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_gil : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_init_shared_gil_L481_fn [(CVal.ptr o_interp), a_gil] h).fields = ((setFieldVal (setFieldVal (defaultCEnv "gil_created" [a_gil] h).2 ((defaultCEnv "gil_created" [a_gil] h).2.fields o_interp "ceval") "gil" a_gil) ((setFieldVal (defaultCEnv "gil_created" [a_gil] h).2 ((defaultCEnv "gil_created" [a_gil] h).2.fields o_interp "ceval") "gil" a_gil).fields o_interp "ceval") "own_gil" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_init_shared_gil_L481_fn [(CVal.ptr o_interp), a_gil] h).exc = ((setFieldVal (setFieldVal (defaultCEnv "gil_created" [a_gil] h).2 ((defaultCEnv "gil_created" [a_gil] h).2.fields o_interp "ceval") "gil" a_gil) ((setFieldVal (defaultCEnv "gil_created" [a_gil] h).2 ((defaultCEnv "gil_created" [a_gil] h).2.fields o_interp "ceval") "gil" a_gil).fields o_interp "ceval") "own_gil" (CVal.int 0))).exc

theorem c_Python_ceval_gil_c_init_shared_gil_L481_thm : c_Python_ceval_gil_c_init_shared_gil_L481_spec := by unfold c_Python_ceval_gil_c_init_shared_gil_L481_spec c_Python_ceval_gil_c_init_shared_gil_L481_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:489-500` (`init_own_gil`). -/
def c_Python_ceval_gil_c_init_own_gil_L489_fn : CFunc :=
  { name := "init_own_gil"
    pyFile := "Python/ceval_gil.c"
    lineStart := 489
    lineEnd := 500
    params := ["interp", "gil"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "gil_created" [(.var "gil")]))])) (.seq (.exprStmt (.call "create_gil" [(.var "gil")])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "gil_created" [(.var "gil")])])) (.seq (.assignField (.field (.var "interp") "ceval") "gil" (.var "gil")) (.assignField (.field (.var "interp") "ceval") "own_gil" (.int 1)))))) }

def c_Python_ceval_gil_c_init_own_gil_L489_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_gil : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_init_own_gil_L489_fn [(CVal.ptr o_interp), a_gil] h).fields = ((setFieldVal (setFieldVal (defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2 ((defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2.fields o_interp "ceval") "gil" a_gil) ((setFieldVal (defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2 ((defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2.fields o_interp "ceval") "gil" a_gil).fields o_interp "ceval") "own_gil" (CVal.int 1))).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_init_own_gil_L489_fn [(CVal.ptr o_interp), a_gil] h).exc = ((setFieldVal (setFieldVal (defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2 ((defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2.fields o_interp "ceval") "gil" a_gil) ((setFieldVal (defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2 ((defaultCEnv "gil_created" [a_gil] (defaultCEnv "create_gil" [a_gil] (defaultCEnv "gil_created" [a_gil] h).2).2).2.fields o_interp "ceval") "gil" a_gil).fields o_interp "ceval") "own_gil" (CVal.int 1))).exc

theorem c_Python_ceval_gil_c_init_own_gil_L489_thm : c_Python_ceval_gil_c_init_own_gil_L489_spec := by unfold c_Python_ceval_gil_c_init_own_gil_L489_spec c_Python_ceval_gil_c_init_own_gil_L489_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:503-521` (`_PyEval_InitGIL`). -/
def c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn : CFunc :=
  { name := "_PyEval_InitGIL"
    pyFile := "Python/ceval_gil.c"
    lineStart := 503
    lineEnd := 521
    params := ["tstate", "own_gil"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "tstate") "interp") "ceval") "gil") (.int 0))])) (.seq (.ifElse (.unop .not (.var "own_gil")) (.seq (.callAssign "main_interp" "_PyInterpreterState_Main" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "tstate") "interp") (.var "main_interp"))])) (.seq (.assignLocal "gil" (.field (.field (.var "main_interp") "ceval") "gil")) (.seq (.exprStmt (.call "init_shared_gil" [(.field (.var "tstate") "interp"), (.var "gil")])) (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "current_thread_holds_gil" [(.var "gil"), (.var "tstate")]))])))))) (.seq (.exprStmt (.call "PyThread_init_thread" [])) (.exprStmt (.call "init_own_gil" [(.field (.var "tstate") "interp"), (.unop .addr (.field (.field (.var "tstate") "interp") "_gil"))])))) (.exprStmt (.call "_PyThreadState_Attach" [(.var "tstate")])))) }

def c_Python_ceval_gil_c__PyEval_InitGIL_L503_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_own_gil : CVal),
    (((evalUnOp .not a_own_gil)).truthy = true → ((callCFuncHeap c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn [(CVal.ptr o_tstate), a_own_gil] h).fields = ((defaultCEnv "_PyThreadState_Attach" [(CVal.ptr o_tstate)] (defaultCEnv "current_thread_holds_gil" [(fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (defaultCEnv "_PyInterpreterState_Main" [] h).1 "ceval") "gil"), (CVal.ptr o_tstate)] (defaultCEnv "init_shared_gil" [((defaultCEnv "_PyInterpreterState_Main" [] h).2.fields o_tstate "interp"), (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (defaultCEnv "_PyInterpreterState_Main" [] h).1 "ceval") "gil")] (defaultCEnv "_PyInterpreterState_Main" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn [(CVal.ptr o_tstate), a_own_gil] h).exc = ((defaultCEnv "_PyThreadState_Attach" [(CVal.ptr o_tstate)] (defaultCEnv "current_thread_holds_gil" [(fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (defaultCEnv "_PyInterpreterState_Main" [] h).1 "ceval") "gil"), (CVal.ptr o_tstate)] (defaultCEnv "init_shared_gil" [((defaultCEnv "_PyInterpreterState_Main" [] h).2.fields o_tstate "interp"), (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_Main" [] h).2 (defaultCEnv "_PyInterpreterState_Main" [] h).1 "ceval") "gil")] (defaultCEnv "_PyInterpreterState_Main" [] h).2).2).2).2).exc)) ∧
    (((evalUnOp .not a_own_gil)).truthy = false → ((callCFuncHeap c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn [(CVal.ptr o_tstate), a_own_gil] h).fields = ((defaultCEnv "_PyThreadState_Attach" [(CVal.ptr o_tstate)] (defaultCEnv "init_own_gil" [((defaultCEnv "PyThread_init_thread" [] h).2.fields o_tstate "interp"), (evalUnOp .addr (fieldVal (defaultCEnv "PyThread_init_thread" [] h).2 ((defaultCEnv "PyThread_init_thread" [] h).2.fields o_tstate "interp") "_gil"))] (defaultCEnv "PyThread_init_thread" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn [(CVal.ptr o_tstate), a_own_gil] h).exc = ((defaultCEnv "_PyThreadState_Attach" [(CVal.ptr o_tstate)] (defaultCEnv "init_own_gil" [((defaultCEnv "PyThread_init_thread" [] h).2.fields o_tstate "interp"), (evalUnOp .addr (fieldVal (defaultCEnv "PyThread_init_thread" [] h).2 ((defaultCEnv "PyThread_init_thread" [] h).2.fields o_tstate "interp") "_gil"))] (defaultCEnv "PyThread_init_thread" [] h).2).2).2).exc))

theorem c_Python_ceval_gil_c__PyEval_InitGIL_L503_thm : c_Python_ceval_gil_c__PyEval_InitGIL_L503_spec := by unfold c_Python_ceval_gil_c__PyEval_InitGIL_L503_spec c_Python_ceval_gil_c__PyEval_InitGIL_L503_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:524-551` (`_PyEval_FiniGIL`). -/
def c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn : CFunc :=
  { name := "_PyEval_FiniGIL"
    pyFile := "Python/ceval_gil.c"
    lineStart := 524
    lineEnd := 551
    params := ["interp"]
    body := (.seq (.assignLocal "gil" (.field (.field (.var "interp") "ceval") "gil")) (.seq (.ifElse (.binop .eq (.var "gil") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "interp") "ceval") "own_gil"))])) (.ret .void)) (.ifElse (.unop .not (.field (.field (.var "interp") "ceval") "own_gil")) (.seq (.assignField (.field (.var "interp") "ceval") "gil" (.int 0)) (.ret .void)) .nop)) (.seq (.ifElse (.unop .not (.call "gil_created" [(.var "gil")])) (.ret .void) .nop) (.seq (.exprStmt (.call "destroy_gil" [(.var "gil")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "gil_created" [(.var "gil")]))])) (.assignField (.field (.var "interp") "ceval") "gil" (.int 0))))))) }

def c_Python_ceval_gil_c__PyEval_FiniGIL_L524_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "ceval") "gil") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn [(CVal.ptr o_interp)] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "ceval") "gil") (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal h (h.fields o_interp "ceval") "own_gil"))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn [(CVal.ptr o_interp)] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "ceval") "gil") (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal h (h.fields o_interp "ceval") "own_gil"))).truthy = false → ((evalUnOp .not (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn [(CVal.ptr o_interp)] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "ceval") "gil") (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal h (h.fields o_interp "ceval") "own_gil"))).truthy = false → ((evalUnOp .not (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).1)).truthy = false → ((callCFuncHeap c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn [(CVal.ptr o_interp)] h).fields = ((setFieldVal (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "destroy_gil" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).2).2).2 ((defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "destroy_gil" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).2).2).2.fields o_interp "ceval") "gil" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn [(CVal.ptr o_interp)] h).exc = ((setFieldVal (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "destroy_gil" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).2).2).2 ((defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "destroy_gil" [(fieldVal h (h.fields o_interp "ceval") "gil")] (defaultCEnv "gil_created" [(fieldVal h (h.fields o_interp "ceval") "gil")] h).2).2).2.fields o_interp "ceval") "gil" (CVal.int 0))).exc))

theorem c_Python_ceval_gil_c__PyEval_FiniGIL_L524_thm : c_Python_ceval_gil_c__PyEval_FiniGIL_L524_spec := by unfold c_Python_ceval_gil_c__PyEval_FiniGIL_L524_spec c_Python_ceval_gil_c__PyEval_FiniGIL_L524_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:828-841` (`handle_signals`). -/
def c_Python_ceval_gil_c_handle_signals_L828_fn : CFunc :=
  { name := "handle_signals"
    pyFile := "Python/ceval_gil.c"
    lineStart := 828
    lineEnd := 841
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyThreadState_CheckConsistency" [(.var "tstate")])])) (.seq (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 1))])) (.seq (.ifElse (.unop .not (.call "_Py_ThreadCanHandleSignals" [(.field (.var "tstate") "interp")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyErr_CheckSignalsTstate" [(.var "tstate")]) (.int 0)) (.seq (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 1))])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))) }

def c_Python_ceval_gil_c_handle_signals_L828_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_ThreadCanHandleSignals" [((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "interp")] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2).1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c_handle_signals_L828_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_ThreadCanHandleSignals" [((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "interp")] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyErr_CheckSignalsTstate" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_ThreadCanHandleSignals" [((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "interp")] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_handle_signals_L828_fn [(CVal.ptr o_tstate)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_ThreadCanHandleSignals" [((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "interp")] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyErr_CheckSignalsTstate" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_ThreadCanHandleSignals" [((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "interp")] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 1))] (defaultCEnv "_PyThreadState_CheckConsistency" [(CVal.ptr o_tstate)] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c_handle_signals_L828_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))

theorem c_Python_ceval_gil_c_handle_signals_L828_thm : c_Python_ceval_gil_c_handle_signals_L828_spec := by unfold c_Python_ceval_gil_c_handle_signals_L828_spec c_Python_ceval_gil_c_handle_signals_L828_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:1034-1054` (`_PyEval_MakePendingCalls`). -/
def c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn : CFunc :=
  { name := "_PyEval_MakePendingCalls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1034
    lineEnd := 1054
    params := ["tstate"]
    body := (.seq (.ifElse (.binop .and (.call "_Py_IsMainThread" []) (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")])) (.seq (.callAssign "res" "handle_signals" [(.var "tstate")]) (.ifElse (.binop .ne (.var "res") (.int 0)) (.ret (.var "res")) .nop)) .nop) (.seq (.callAssign "res" "make_pending_calls" [(.var "tstate")]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.ret (.var "res")) .nop) (.ret (.int 0))))) }

def c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .and (defaultCEnv "_Py_IsMainThread" [] h).1 (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).1)).truthy = true → ((evalBinOp .ne (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1)) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IsMainThread" [] h).1 (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).1)).truthy = true → ((evalBinOp .ne (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).2).1)) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IsMainThread" [] h).1 (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).1)).truthy = true → ((evalBinOp .ne (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "handle_signals" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IsMainThread" [] h).1 (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1)) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IsMainThread" [] h).1 (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "make_pending_calls" [(CVal.ptr o_tstate)] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "_Py_IsMainThread" [] h).2.fields o_tstate "interp")] (defaultCEnv "_Py_IsMainThread" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))

theorem c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_thm : c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_spec := by unfold c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_spec c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_fn; c_wp_ext

/-- Mirror of `Python/ceval_gil.c:1439-1451` (`_PyEval_RaiseAsyncExc`). -/
def c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_fn : CFunc :=
  { name := "_PyEval_RaiseAsyncExc"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1439
    lineEnd := 1451
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "tstate") (.call "_PyThreadState_GET" []))])) (.seq (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 3))])) (.seq (.callAssign "exc" "_Py_atomic_exchange_ptr" [(.unop .addr (.field (.var "tstate") "async_exc")), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "exc") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetNone" [(.var "tstate"), (.var "exc")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))))))) }

def c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (defaultCEnv "_Py_atomic_exchange_ptr" [(evalUnOp .addr ((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 3))] (defaultCEnv "_PyThreadState_GET" [] h).2).2.fields o_tstate "async_exc")), (CVal.int 0)] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 3))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_fn [(CVal.ptr o_tstate)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_atomic_exchange_ptr" [(evalUnOp .addr ((defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 3))] (defaultCEnv "_PyThreadState_GET" [] h).2).2.fields o_tstate "async_exc")), (CVal.int 0)] (defaultCEnv "_Py_unset_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 3))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))

theorem c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_thm : c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_spec := by unfold c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_spec c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5133-5140` (`codegen_listcomp`). -/
def c_Python_codegen_c_codegen_listcomp_L5133_fn : CFunc :=
  { name := "codegen_listcomp"
    pyFile := "Python/codegen.c"
    lineStart := 5133
    lineEnd := 5140
    params := ["c", "e"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "e") "kind") (.int 9))])) (.ret (.call "codegen_comprehension" [(.var "c"), (.var "e"), (.int 1), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_listcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "ListComp") "generators"), (.field (.field (.field (.var "e") "v") "ListComp") "elt"), (.int 0)]))) }

def c_Python_codegen_c_codegen_listcomp_L5133_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    callCFuncRet c_Python_codegen_c_codegen_listcomp_L5133_fn [a_c, (CVal.ptr o_e)] h = (defaultCEnv "codegen_comprehension" [a_c, (CVal.ptr o_e), (CVal.int 1), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_listcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "ListComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "ListComp") "elt"), (CVal.int 0)] h).1

theorem c_Python_codegen_c_codegen_listcomp_L5133_thm : c_Python_codegen_c_codegen_listcomp_L5133_spec := by unfold c_Python_codegen_c_codegen_listcomp_L5133_spec c_Python_codegen_c_codegen_listcomp_L5133_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5143-5150` (`codegen_setcomp`). -/
def c_Python_codegen_c_codegen_setcomp_L5143_fn : CFunc :=
  { name := "codegen_setcomp"
    pyFile := "Python/codegen.c"
    lineStart := 5143
    lineEnd := 5150
    params := ["c", "e"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "e") "kind") (.int 10))])) (.ret (.call "codegen_comprehension" [(.var "c"), (.var "e"), (.int 2), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_setcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "SetComp") "generators"), (.field (.field (.field (.var "e") "v") "SetComp") "elt"), (.int 0)]))) }

def c_Python_codegen_c_codegen_setcomp_L5143_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    callCFuncRet c_Python_codegen_c_codegen_setcomp_L5143_fn [a_c, (CVal.ptr o_e)] h = (defaultCEnv "codegen_comprehension" [a_c, (CVal.ptr o_e), (CVal.int 2), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_setcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "SetComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "SetComp") "elt"), (CVal.int 0)] h).1

theorem c_Python_codegen_c_codegen_setcomp_L5143_thm : c_Python_codegen_c_codegen_setcomp_L5143_spec := by unfold c_Python_codegen_c_codegen_setcomp_L5143_spec c_Python_codegen_c_codegen_setcomp_L5143_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5154-5161` (`codegen_dictcomp`). -/
def c_Python_codegen_c_codegen_dictcomp_L5154_fn : CFunc :=
  { name := "codegen_dictcomp"
    pyFile := "Python/codegen.c"
    lineStart := 5154
    lineEnd := 5161
    params := ["c", "e"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "e") "kind") (.int 11))])) (.ret (.call "codegen_comprehension" [(.var "c"), (.var "e"), (.int 3), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_dictcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "DictComp") "generators"), (.field (.field (.field (.var "e") "v") "DictComp") "key"), (.field (.field (.field (.var "e") "v") "DictComp") "value")]))) }

def c_Python_codegen_c_codegen_dictcomp_L5154_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    callCFuncRet c_Python_codegen_c_codegen_dictcomp_L5154_fn [a_c, (CVal.ptr o_e)] h = (defaultCEnv "codegen_comprehension" [a_c, (CVal.ptr o_e), (CVal.int 3), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_dictcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "key"), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "value")] h).1

theorem c_Python_codegen_c_codegen_dictcomp_L5154_thm : c_Python_codegen_c_codegen_dictcomp_L5154_spec := by unfold c_Python_codegen_c_codegen_dictcomp_L5154_spec c_Python_codegen_c_codegen_dictcomp_L5154_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5562-5571` (`is_constant_slice`). -/
def c_Python_codegen_c_is_constant_slice_L5562_fn : CFunc :=
  { name := "is_constant_slice"
    pyFile := "Python/codegen.c"
    lineStart := 5562
    lineEnd := 5571
    params := ["s"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.binop .eq (.field (.var "s") "kind") (.int 29)) (.binop .or (.binop .eq (.field (.field (.field (.var "s") "v") "Slice") "lower") (.int 0)) (.binop .eq (.field (.field (.field (.field (.var "s") "v") "Slice") "lower") "kind") (.int 22)))) (.binop .or (.binop .eq (.field (.field (.field (.var "s") "v") "Slice") "upper") (.int 0)) (.binop .eq (.field (.field (.field (.field (.var "s") "v") "Slice") "upper") "kind") (.int 22)))) (.binop .or (.binop .eq (.field (.field (.field (.var "s") "v") "Slice") "step") (.int 0)) (.binop .eq (.field (.field (.field (.field (.var "s") "v") "Slice") "step") "kind") (.int 22))))) }

def c_Python_codegen_c_is_constant_slice_L5562_spec : Prop :=
  ∀ (h : CHeap) (o_s : Nat),
    callCFuncRet c_Python_codegen_c_is_constant_slice_L5562_fn [(CVal.ptr o_s)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .eq (h.fields o_s "kind") (CVal.int 29)) (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "lower") (CVal.int 0)) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "lower") "kind") (CVal.int 22)))) (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "upper") (CVal.int 0)) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "upper") "kind") (CVal.int 22)))) (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "step") (CVal.int 0)) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Slice") "step") "kind") (CVal.int 22))))

theorem c_Python_codegen_c_is_constant_slice_L5562_thm : c_Python_codegen_c_is_constant_slice_L5562_spec := by unfold c_Python_codegen_c_is_constant_slice_L5562_spec c_Python_codegen_c_is_constant_slice_L5562_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5574-5579` (`should_apply_two_element_slice_optimization`). -/
def c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_fn : CFunc :=
  { name := "should_apply_two_element_slice_optimization"
    pyFile := "Python/codegen.c"
    lineStart := 5574
    lineEnd := 5579
    params := ["s"]
    body := (.ret (.binop .and (.binop .and (.unop .not (.call "is_constant_slice" [(.var "s")])) (.binop .eq (.field (.var "s") "kind") (.int 29))) (.binop .eq (.field (.field (.field (.var "s") "v") "Slice") "step") (.int 0)))) }

def c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_spec : Prop :=
  ∀ (h : CHeap) (o_s : Nat),
    callCFuncRet c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_fn [(CVal.ptr o_s)] h = (evalBinOp .and (evalBinOp .and (evalUnOp .not (defaultCEnv "is_constant_slice" [(CVal.ptr o_s)] h).1) (evalBinOp .eq ((defaultCEnv "is_constant_slice" [(CVal.ptr o_s)] h).2.fields o_s "kind") (CVal.int 29))) (evalBinOp .eq (fieldVal (defaultCEnv "is_constant_slice" [(CVal.ptr o_s)] h).2 (fieldVal (defaultCEnv "is_constant_slice" [(CVal.ptr o_s)] h).2 ((defaultCEnv "is_constant_slice" [(CVal.ptr o_s)] h).2.fields o_s "v") "Slice") "step") (CVal.int 0)))

theorem c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_thm : c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_spec := by unfold c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_spec c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:6674-6681` (`codegen_match`). -/
def c_Python_codegen_c_codegen_match_L6674_fn : CFunc :=
  { name := "codegen_match"
    pyFile := "Python/codegen.c"
    lineStart := 6674
    lineEnd := 6681
    params := ["c", "s"]
    body := (.seq (.assignField (.var "pc") "fail_pop" (.int 0)) (.seq (.callAssign "result" "codegen_match_inner" [(.var "c"), (.var "s"), (.unop .addr (.var "pc"))]) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "pc") "fail_pop")])) (.ret (.var "result"))))) }

def c_Python_codegen_c_codegen_match_L6674_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_s : CVal),
    callCFuncRet c_Python_codegen_c_codegen_match_L6674_fn [a_c, a_s] h = (defaultCEnv "codegen_match_inner" [a_c, a_s, (evalUnOp .addr CVal.null)] (setFieldVal h CVal.null "fail_pop" (CVal.int 0))).1

theorem c_Python_codegen_c_codegen_match_L6674_thm : c_Python_codegen_c_codegen_match_L6674_spec := by unfold c_Python_codegen_c_codegen_match_L6674_spec c_Python_codegen_c_codegen_match_L6674_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:118-124` (`_Py_CArray_Fini`). -/
def c_Python_codegen_c__Py_CArray_Fini_L118_fn : CFunc :=
  { name := "_Py_CArray_Fini"
    pyFile := "Python/codegen.c"
    lineStart := 118
    lineEnd := 124
    params := ["array"]
    body := (.ifElse (.field (.var "array") "array") (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "array") "array")])) (.assignField (.var "array") "allocated_entries" (.int 0))) .nop) }

def c_Python_codegen_c__Py_CArray_Fini_L118_spec : Prop :=
  ∀ (h : CHeap) (o_array : Nat),
    (((h.fields o_array "array")).truthy = true → ((callCFuncHeap c_Python_codegen_c__Py_CArray_Fini_L118_fn [(CVal.ptr o_array)] h).fields o_array "allocated_entries" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "allocated_entries" → (callCFuncHeap c_Python_codegen_c__Py_CArray_Fini_L118_fn [(CVal.ptr o_array)] h).fields o_array f' = h.fields o_array f'))) ∧
    (((h.fields o_array "array")).truthy = false → ((callCFuncHeap c_Python_codegen_c__Py_CArray_Fini_L118_fn [(CVal.ptr o_array)] h) = h))

theorem c_Python_codegen_c__Py_CArray_Fini_L118_thm : c_Python_codegen_c__Py_CArray_Fini_L118_spec := by unfold c_Python_codegen_c__Py_CArray_Fini_L118_spec c_Python_codegen_c__Py_CArray_Fini_L118_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:1860-1873` (`check_is_arg`). -/
def c_Python_codegen_c_check_is_arg_L1860_fn : CFunc :=
  { name := "check_is_arg"
    pyFile := "Python/codegen.c"
    lineStart := 1860
    lineEnd := 1873
    params := ["e"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "e") "kind") (.int 28)) (.ret (.unop .not (.call "is_const_tuple" [(.field (.field (.field (.var "e") "v") "Tuple") "elts")]))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "e") "kind") (.int 22)) (.ret (.int 1)) .nop) (.seq (.assignLocal "value" (.field (.field (.field (.var "e") "v") "Constant") "value")) (.ret (.binop .or (.binop .or (.binop .or (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "value") (.unop .addr (.bool false)))) (.binop .eq (.var "value") (.unop .addr (.bool true)))) (.binop .eq (.var "value") (.unop .addr (.var "_Py_EllipsisObject")))))))) }

def c_Python_codegen_c_check_is_arg_L1860_spec : Prop :=
  ∀ (h : CHeap) (o_e : Nat),
    (((evalBinOp .eq (h.fields o_e "kind") (CVal.int 28))).truthy = true → (callCFuncRet c_Python_codegen_c_check_is_arg_L1860_fn [(CVal.ptr o_e)] h = (evalUnOp .not (defaultCEnv "is_const_tuple" [(fieldVal h (fieldVal h (h.fields o_e "v") "Tuple") "elts")] h).1))) ∧
    (((evalBinOp .eq (h.fields o_e "kind") (CVal.int 28))).truthy = false → ((evalBinOp .ne (h.fields o_e "kind") (CVal.int 22))).truthy = true → (callCFuncRet c_Python_codegen_c_check_is_arg_L1860_fn [(CVal.ptr o_e)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (h.fields o_e "kind") (CVal.int 28))).truthy = false → ((evalBinOp .ne (h.fields o_e "kind") (CVal.int 22))).truthy = false → (callCFuncRet c_Python_codegen_c_check_is_arg_L1860_fn [(CVal.ptr o_e)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr (CVal.bool false)))) (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr (CVal.bool true)))) (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value") (evalUnOp .addr CVal.null)))))

theorem c_Python_codegen_c_check_is_arg_L1860_thm : c_Python_codegen_c_check_is_arg_L1860_spec := by unfold c_Python_codegen_c_check_is_arg_L1860_spec c_Python_codegen_c_check_is_arg_L1860_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:3207-3219` (`unaryop`). -/
def c_Python_codegen_c_unaryop_L3207_fn : CFunc :=
  { name := "unaryop"
    pyFile := "Python/codegen.c"
    lineStart := 3207
    lineEnd := 3219
    params := ["op"]
    body := (.switch (.var "op") [(1, (.ret (.int 38))), (4, (.ret (.int 39)))] (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "unary op %d should not be possible"), (.var "op")])) (.ret (.int 0)))) }

def c_Python_codegen_c_unaryop_L3207_spec : Prop :=
  ∀ (h : CHeap) (i_op : Int),
    (i_op = 1 → (callCFuncRet c_Python_codegen_c_unaryop_L3207_fn [(CVal.int i_op)] h = (CVal.int 38))) ∧
    (i_op = 4 → (callCFuncRet c_Python_codegen_c_unaryop_L3207_fn [(CVal.int i_op)] h = (CVal.int 39))) ∧
    ((i_op == 1) = false → (i_op == 4) = false → ((callCFuncHeap c_Python_codegen_c_unaryop_L3207_fn [(CVal.int i_op)] h).exc.isSome = true ∧ callCFuncRet c_Python_codegen_c_unaryop_L3207_fn [(CVal.int i_op)] h = (CVal.int 0)))

theorem c_Python_codegen_c_unaryop_L3207_thm : c_Python_codegen_c_unaryop_L3207_spec := by unfold c_Python_codegen_c_unaryop_L3207_spec c_Python_codegen_c_unaryop_L3207_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:3737-3761` (`check_caller`). -/
def c_Python_codegen_c_check_caller_L3737_fn : CFunc :=
  { name := "check_caller"
    pyFile := "Python/codegen.c"
    lineStart := 3737
    lineEnd := 3761
    params := ["c", "e"]
    body := (.switch (.field (.var "e") "kind") [(22, .nop)] (.ret (.int 0))) }

def c_Python_codegen_c_check_caller_L3737_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    ((h.fields o_e "kind") = CVal.int 22 → ((callCFuncHeap c_Python_codegen_c_check_caller_L3737_fn [a_c, (CVal.ptr o_e)] h) = h)) ∧
    ((∀ k ∈ [22], (h.fields o_e "kind") ≠ CVal.int k) → (callCFuncRet c_Python_codegen_c_check_caller_L3737_fn [a_c, (CVal.ptr o_e)] h = (CVal.int 0)))

theorem c_Python_codegen_c_check_caller_L3737_thm : c_Python_codegen_c_check_caller_L3737_spec := by unfold c_Python_codegen_c_check_caller_L3737_spec c_Python_codegen_c_check_caller_L3737_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:4509-4526` (`codegen_comprehension_generator`). -/
def c_Python_codegen_c_codegen_comprehension_generator_L4509_fn : CFunc :=
  { name := "codegen_comprehension_generator"
    pyFile := "Python/codegen.c"
    lineStart := 4509
    lineEnd := 4526
    params := ["c", "loc", "generators", "gen_index", "depth", "elt", "val", "type", "iter_pos"]
    body := (.seq (.assignLocal "gen" (.index (.field (.var "generators") "typed_elements") (.var "gen_index"))) (.ifElse (.field (.var "gen") "is_async") (.ret (.call "codegen_async_comprehension_generator" [(.var "c"), (.var "loc"), (.var "generators"), (.var "gen_index"), (.var "depth"), (.var "elt"), (.var "val")])) (.ret (.call "codegen_sync_comprehension_generator" [(.var "c"), (.var "loc"), (.var "generators"), (.var "gen_index"), (.var "depth"), (.var "elt"), (.var "val")])))) }

def c_Python_codegen_c_codegen_comprehension_generator_L4509_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_generators : Nat) (i_gen_index : Int) (a_depth : CVal) (a_elt : CVal) (a_val : CVal) (a_type : CVal) (a_iter_pos : CVal),
    (((fieldVal h (indexVal h (h.fields o_generators "typed_elements") (CVal.int i_gen_index)) "is_async")).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_comprehension_generator_L4509_fn [a_c, a_loc, (CVal.ptr o_generators), (CVal.int i_gen_index), a_depth, a_elt, a_val, a_type, a_iter_pos] h = (defaultCEnv "codegen_async_comprehension_generator" [a_c, a_loc, (CVal.ptr o_generators), (CVal.int i_gen_index), a_depth, a_elt, a_val] h).1)) ∧
    (((fieldVal h (indexVal h (h.fields o_generators "typed_elements") (CVal.int i_gen_index)) "is_async")).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_comprehension_generator_L4509_fn [a_c, a_loc, (CVal.ptr o_generators), (CVal.int i_gen_index), a_depth, a_elt, a_val, a_type, a_iter_pos] h = (defaultCEnv "codegen_sync_comprehension_generator" [a_c, a_loc, (CVal.ptr o_generators), (CVal.int i_gen_index), a_depth, a_elt, a_val] h).1))

theorem c_Python_codegen_c_codegen_comprehension_generator_L4509_thm : c_Python_codegen_c_codegen_comprehension_generator_L4509_spec := by unfold c_Python_codegen_c_codegen_comprehension_generator_L4509_spec c_Python_codegen_c_codegen_comprehension_generator_L4509_fn; c_wp_ext

/-- Mirror of `Python/codegen.c:5123-5130` (`codegen_genexp`). -/
def c_Python_codegen_c_codegen_genexp_L5123_fn : CFunc :=
  { name := "codegen_genexp"
    pyFile := "Python/codegen.c"
    lineStart := 5123
    lineEnd := 5130
    params := ["c", "e"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "e") "kind") (.int 12))])) (.ret (.call "codegen_comprehension" [(.var "c"), (.var "e"), (.int 0), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_genexpr") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "GeneratorExp") "generators"), (.field (.field (.field (.var "e") "v") "GeneratorExp") "elt"), (.int 0)]))) }

def c_Python_codegen_c_codegen_genexp_L5123_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    callCFuncRet c_Python_codegen_c_codegen_genexp_L5123_fn [a_c, (CVal.ptr o_e)] h = (defaultCEnv "codegen_comprehension" [a_c, (CVal.ptr o_e), (CVal.int 0), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_genexpr") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "GeneratorExp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "GeneratorExp") "elt"), (CVal.int 0)] h).1

theorem c_Python_codegen_c_codegen_genexp_L5123_thm : c_Python_codegen_c_codegen_genexp_L5123_spec := by unfold c_Python_codegen_c_codegen_genexp_L5123_spec c_Python_codegen_c_codegen_genexp_L5123_fn; c_wp_ext

/-- Mirror of `Python/compile.c:487-497` (`_PyCompile_AddConst`). -/
def c_Python_compile_c__PyCompile_AddConst_L487_fn : CFunc :=
  { name := "_PyCompile_AddConst"
    pyFile := "Python/compile.c"
    lineStart := 487
    lineEnd := 497
    params := ["c", "o"]
    body := (.seq (.callAssign "key" "merge_consts_recursive" [(.field (.var "c") "c_const_cache"), (.var "o")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "arg" "_PyCompile_DictAddObj" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_consts"), (.var "key")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.var "arg")))))) }

def c_Python_compile_c__PyCompile_AddConst_L487_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_o : CVal),
    (((evalBinOp .eq (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_AddConst_L487_fn [(CVal.ptr o_c), a_o] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_AddConst_L487_fn [(CVal.ptr o_c), a_o] h = (defaultCEnv "_PyCompile_DictAddObj" [(fieldVal (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).2 (fieldVal (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).2 ((defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).2.fields o_c "u") "u_metadata") "u_consts"), (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).1] (defaultCEnv "merge_consts_recursive" [(h.fields o_c "c_const_cache"), a_o] h).2).1))

theorem c_Python_compile_c__PyCompile_AddConst_L487_thm : c_Python_compile_c__PyCompile_AddConst_L487_spec := by unfold c_Python_compile_c__PyCompile_AddConst_L487_spec c_Python_compile_c__PyCompile_AddConst_L487_fn; c_wp_ext

/-- Mirror of `Python/compile.c:811-817` (`_PyCompile_TopFBlock`). -/
def c_Python_compile_c__PyCompile_TopFBlock_L811_fn : CFunc :=
  { name := "_PyCompile_TopFBlock"
    pyFile := "Python/compile.c"
    lineStart := 811
    lineEnd := 817
    params := ["c"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "c") "u") "u_nfblocks") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.index (.field (.field (.var "c") "u") "u_fblock") (.binop .sub (.field (.field (.var "c") "u") "u_nfblocks") (.int 1)))))) }

def c_Python_compile_c__PyCompile_TopFBlock_L811_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_nfblocks") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_TopFBlock_L811_fn [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_nfblocks") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_TopFBlock_L811_fn [(CVal.ptr o_c)] h = (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_c "u") "u_fblock") (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_nfblocks") (CVal.int 1))))))

theorem c_Python_compile_c__PyCompile_TopFBlock_L811_thm : c_Python_compile_c__PyCompile_TopFBlock_L811_spec := by unfold c_Python_compile_c__PyCompile_TopFBlock_L811_spec c_Python_compile_c__PyCompile_TopFBlock_L811_fn; c_wp_ext

/-- Mirror of `Python/compile.c:840-846` (`_PyCompile_DeferredAnnotations`). -/
def c_Python_compile_c__PyCompile_DeferredAnnotations_L840_fn : CFunc :=
  { name := "_PyCompile_DeferredAnnotations"
    pyFile := "Python/compile.c"
    lineStart := 840
    lineEnd := 846
    params := ["c", "deferred_annotations", "conditional_annotation_indices"]
    body := (.seq (.exprStmt (.call "__cwp_Py_XNewRef" [(.field (.field (.var "c") "u") "u_deferred_annotations")])) (.exprStmt (.call "__cwp_Py_XNewRef" [(.field (.field (.var "c") "u") "u_conditional_annotation_indices")]))) }

def c_Python_compile_c__PyCompile_DeferredAnnotations_L840_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_deferred_annotations : CVal) (a_conditional_annotation_indices : CVal),
    (callCFuncHeap c_Python_compile_c__PyCompile_DeferredAnnotations_L840_fn [(CVal.ptr o_c), a_deferred_annotations, a_conditional_annotation_indices] h).fields = ((defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2 ((defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2.fields o_c "u") "u_conditional_annotation_indices")] (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2).2).fields ∧
    (callCFuncHeap c_Python_compile_c__PyCompile_DeferredAnnotations_L840_fn [(CVal.ptr o_c), a_deferred_annotations, a_conditional_annotation_indices] h).exc = ((defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2 ((defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2.fields o_c "u") "u_conditional_annotation_indices")] (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal h (h.fields o_c "u") "u_deferred_annotations")] h).2).2).exc

theorem c_Python_compile_c__PyCompile_DeferredAnnotations_L840_thm : c_Python_compile_c__PyCompile_DeferredAnnotations_L840_spec := by unfold c_Python_compile_c__PyCompile_DeferredAnnotations_L840_spec c_Python_compile_c__PyCompile_DeferredAnnotations_L840_fn; c_wp_ext

/-- Mirror of `Python/compile.c:849-861` (`start_location`). -/
def c_Python_compile_c_start_location_L849_fn : CFunc :=
  { name := "start_location"
    pyFile := "Python/compile.c"
    lineStart := 849
    lineEnd := 861
    params := ["stmts"]
    body := (.seq (.ifElse (.binop .gt (.ite (.binop .eq (.var "stmts") (.int 0)) (.int 0) (.field (.var "stmts") "size")) (.int 0)) (.seq (.assignLocal "st" (.index (.field (.var "stmts") "typed_elements") (.int 0))) (.ret (.opaque "compound_lit" []))) .nop) (.ret (.opaque "compound_lit" []))) }

def c_Python_compile_c_start_location_L849_spec : Prop :=
  ∀ (h : CHeap) (o_stmts : Nat),
    (((evalBinOp .gt (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_start_location_L849_fn [(CVal.ptr o_stmts)] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .gt (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c_start_location_L849_fn [(CVal.ptr o_stmts)] h = (CVal.opaque "compound_lit" [])))

theorem c_Python_compile_c_start_location_L849_thm : c_Python_compile_c_start_location_L849_spec := by unfold c_Python_compile_c_start_location_L849_spec c_Python_compile_c_start_location_L849_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Objects-funcobject-c-func-event-name-L18"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_event_name"]
    statement := "func_event_name satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/funcobject.c:18-27"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_event_name_L18_spec
    thm := some ``c_Objects_funcobject_c_func_event_name_L18_thm },
  { id := "c-wp-Objects-funcobject-c-handle-func-event-L53"
    pyFile := "Objects/funcobject.c"
    pyFns := ["handle_func_event"]
    statement := "handle_func_event satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/funcobject.c:53-79"
    status := .proven
    prop := ``c_Objects_funcobject_c_handle_func_event_L53_spec
    thm := some ``c_Objects_funcobject_c_handle_func_event_L53_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-ClearWatcher-L98"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_ClearWatcher"]
    statement := "PyFunction_ClearWatcher satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:98-114"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_ClearWatcher_L98_thm },
  { id := "c-wp-Objects-funcobject-c-sm-set-annotations-L1891"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_set___annotations__"]
    statement := "sm_set___annotations__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1891-1894"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_set___annotations___L1891_spec
    thm := some ``c_Objects_funcobject_c_sm_set___annotations___L1891_thm },
  { id := "c-wp-Objects-funcobject-c-sm-get-annotate-L1897"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_get___annotate__"]
    statement := "sm_get___annotate__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1897-1901"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_get___annotate___L1897_spec
    thm := some ``c_Objects_funcobject_c_sm_get___annotate___L1897_thm },
  { id := "c-wp-Objects-funcobject-c-sm-set-annotate-L1904"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_set___annotate__"]
    statement := "sm_set___annotate__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1904-1907"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_set___annotate___L1904_spec
    thm := some ``c_Objects_funcobject_c_sm_set___annotate___L1904_thm },
  { id := "c-wp-Objects-funcobject-c-function-annotations-get-impl-L967"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___annotations___get_impl"]
    statement := "function___annotations___get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:967-979"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___annotations___get_impl_L967_spec
    thm := some ``c_Objects_funcobject_c_function___annotations___get_impl_L967_thm },
  { id := "c-wp-Objects-funcobject-c-cm-get-annotations-L1615"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_get___annotations__"]
    statement := "cm_get___annotations__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1615-1619"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_get___annotations___L1615_spec
    thm := some ``c_Objects_funcobject_c_cm_get___annotations___L1615_thm },
  { id := "c-wp-Objects-funcobject-c-cm-set-annotations-L1622"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_set___annotations__"]
    statement := "cm_set___annotations__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1622-1625"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_set___annotations___L1622_spec
    thm := some ``c_Objects_funcobject_c_cm_set___annotations___L1622_thm },
  { id := "c-wp-Objects-funcobject-c-cm-get-annotate-L1628"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_get___annotate__"]
    statement := "cm_get___annotate__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1628-1632"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_get___annotate___L1628_spec
    thm := some ``c_Objects_funcobject_c_cm_get___annotate___L1628_thm },
  { id := "c-wp-Objects-funcobject-c-cm-set-annotate-L1635"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_set___annotate__"]
    statement := "cm_set___annotate__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1635-1638"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_set___annotate___L1635_spec
    thm := some ``c_Objects_funcobject_c_cm_set___annotate___L1635_thm },
  { id := "c-wp-Objects-funcobject-c-sm-get-annotations-L1884"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_get___annotations__"]
    statement := "sm_get___annotations__ satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1884-1888"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_get___annotations___L1884_spec
    thm := some ``c_Objects_funcobject_c_sm_get___annotations___L1884_thm },
  { id := "c-wp-Python-ceval-gil-c-init-shared-gil-L481"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["init_shared_gil"]
    statement := "init_shared_gil satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:481-486"
    status := .proven
    prop := ``c_Python_ceval_gil_c_init_shared_gil_L481_spec
    thm := some ``c_Python_ceval_gil_c_init_shared_gil_L481_thm },
  { id := "c-wp-Python-ceval-gil-c-init-own-gil-L489"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["init_own_gil"]
    statement := "init_own_gil satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:489-500"
    status := .proven
    prop := ``c_Python_ceval_gil_c_init_own_gil_L489_spec
    thm := some ``c_Python_ceval_gil_c_init_own_gil_L489_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-InitGIL-L503"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_InitGIL"]
    statement := "_PyEval_InitGIL satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:503-521"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_InitGIL_L503_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_InitGIL_L503_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-FiniGIL-L524"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_FiniGIL"]
    statement := "_PyEval_FiniGIL satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval_gil.c:524-551"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_FiniGIL_L524_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_FiniGIL_L524_thm },
  { id := "c-wp-Python-ceval-gil-c-handle-signals-L828"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["handle_signals"]
    statement := "handle_signals satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval_gil.c:828-841"
    status := .proven
    prop := ``c_Python_ceval_gil_c_handle_signals_L828_spec
    thm := some ``c_Python_ceval_gil_c_handle_signals_L828_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-MakePendingCalls-L1034"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_MakePendingCalls"]
    statement := "_PyEval_MakePendingCalls satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/ceval_gil.c:1034-1054"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_MakePendingCalls_L1034_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-RaiseAsyncExc-L1439"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_RaiseAsyncExc"]
    statement := "_PyEval_RaiseAsyncExc satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:1439-1451"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_RaiseAsyncExc_L1439_thm },
  { id := "c-wp-Python-codegen-c-codegen-listcomp-L5133"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_listcomp"]
    statement := "codegen_listcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5133-5140"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_listcomp_L5133_spec
    thm := some ``c_Python_codegen_c_codegen_listcomp_L5133_thm },
  { id := "c-wp-Python-codegen-c-codegen-setcomp-L5143"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_setcomp"]
    statement := "codegen_setcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5143-5150"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_setcomp_L5143_spec
    thm := some ``c_Python_codegen_c_codegen_setcomp_L5143_thm },
  { id := "c-wp-Python-codegen-c-codegen-dictcomp-L5154"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_dictcomp"]
    statement := "codegen_dictcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5154-5161"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_dictcomp_L5154_spec
    thm := some ``c_Python_codegen_c_codegen_dictcomp_L5154_thm },
  { id := "c-wp-Python-codegen-c-is-constant-slice-L5562"
    pyFile := "Python/codegen.c"
    pyFns := ["is_constant_slice"]
    statement := "is_constant_slice satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5562-5571"
    status := .proven
    prop := ``c_Python_codegen_c_is_constant_slice_L5562_spec
    thm := some ``c_Python_codegen_c_is_constant_slice_L5562_thm },
  { id := "c-wp-Python-codegen-c-should-apply-two-element-slice-optimization-L5574"
    pyFile := "Python/codegen.c"
    pyFns := ["should_apply_two_element_slice_optimization"]
    statement := "should_apply_two_element_slice_optimization satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5574-5579"
    status := .proven
    prop := ``c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_spec
    thm := some ``c_Python_codegen_c_should_apply_two_element_slice_optimization_L5574_thm },
  { id := "c-wp-Python-codegen-c-codegen-match-L6674"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_match"]
    statement := "codegen_match satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:6674-6681"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_match_L6674_spec
    thm := some ``c_Python_codegen_c_codegen_match_L6674_thm },
  { id := "c-wp-Python-codegen-c-Py-CArray-Fini-L118"
    pyFile := "Python/codegen.c"
    pyFns := ["_Py_CArray_Fini"]
    statement := "_Py_CArray_Fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:118-124"
    status := .proven
    prop := ``c_Python_codegen_c__Py_CArray_Fini_L118_spec
    thm := some ``c_Python_codegen_c__Py_CArray_Fini_L118_thm },
  { id := "c-wp-Python-codegen-c-check-is-arg-L1860"
    pyFile := "Python/codegen.c"
    pyFns := ["check_is_arg"]
    statement := "check_is_arg satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:1860-1873"
    status := .proven
    prop := ``c_Python_codegen_c_check_is_arg_L1860_spec
    thm := some ``c_Python_codegen_c_check_is_arg_L1860_thm },
  { id := "c-wp-Python-codegen-c-unaryop-L3207"
    pyFile := "Python/codegen.c"
    pyFns := ["unaryop"]
    statement := "unaryop satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:3207-3219"
    status := .proven
    prop := ``c_Python_codegen_c_unaryop_L3207_spec
    thm := some ``c_Python_codegen_c_unaryop_L3207_thm },
  { id := "c-wp-Python-codegen-c-check-caller-L3737"
    pyFile := "Python/codegen.c"
    pyFns := ["check_caller"]
    statement := "check_caller satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:3737-3761"
    status := .proven
    prop := ``c_Python_codegen_c_check_caller_L3737_spec
    thm := some ``c_Python_codegen_c_check_caller_L3737_thm },
  { id := "c-wp-Python-codegen-c-codegen-comprehension-generator-L4509"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_comprehension_generator"]
    statement := "codegen_comprehension_generator satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:4509-4526"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_comprehension_generator_L4509_spec
    thm := some ``c_Python_codegen_c_codegen_comprehension_generator_L4509_thm },
  { id := "c-wp-Python-codegen-c-codegen-genexp-L5123"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_genexp"]
    statement := "codegen_genexp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5123-5130"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_genexp_L5123_spec
    thm := some ``c_Python_codegen_c_codegen_genexp_L5123_thm },
  { id := "c-wp-Python-compile-c-PyCompile-AddConst-L487"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_AddConst"]
    statement := "_PyCompile_AddConst satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:487-497"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_AddConst_L487_spec
    thm := some ``c_Python_compile_c__PyCompile_AddConst_L487_thm },
  { id := "c-wp-Python-compile-c-PyCompile-TopFBlock-L811"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_TopFBlock"]
    statement := "_PyCompile_TopFBlock satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:811-817"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_TopFBlock_L811_spec
    thm := some ``c_Python_compile_c__PyCompile_TopFBlock_L811_thm },
  { id := "c-wp-Python-compile-c-PyCompile-DeferredAnnotations-L840"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_DeferredAnnotations"]
    statement := "_PyCompile_DeferredAnnotations satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/compile.c:840-846"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_DeferredAnnotations_L840_spec
    thm := some ``c_Python_compile_c__PyCompile_DeferredAnnotations_L840_thm },
  { id := "c-wp-Python-compile-c-start-location-L849"
    pyFile := "Python/compile.c"
    pyFns := ["start_location"]
    statement := "start_location satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:849-861"
    status := .proven
    prop := ``c_Python_compile_c_start_location_L849_spec
    thm := some ``c_Python_compile_c_start_location_L849_thm }
]

end PyLean.CWP.CWave21c
