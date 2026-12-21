import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpqueuesmodule.c:600-611` (`_queue_unmark_waiter`). -/
def c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn : CFunc :=
  { name := "_queue_unmark_waiter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 600
    lineEnd := 611
    params := ["queue", "parent_mutex"]
    body := (.ifElse (.binop .ne (.var "parent_mutex") (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "parent_mutex"), (.int 1)])) (.seq (.assignField (.var "queue") "num_waiters" (.binop .sub (.field (.var "queue") "num_waiters") (.int 1))) (.exprStmt (.call "PyThread_release_lock" [(.var "parent_mutex")])))) (.assignField (.var "queue") "num_waiters" (.binop .sub (.field (.var "queue") "num_waiters") (.int 1)))) }

def c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_parent_mutex : CVal),
    (((evalBinOp .ne a_parent_mutex (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields = ((defaultCEnv "PyThread_release_lock" [a_parent_mutex] ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.setField o_queue "num_waiters" (evalBinOp .sub ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.fields o_queue "num_waiters") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn [(CVal.ptr o_queue), a_parent_mutex] h).exc = ((defaultCEnv "PyThread_release_lock" [a_parent_mutex] ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.setField o_queue "num_waiters" (evalBinOp .sub ((defaultCEnv "PyThread_acquire_lock" [a_parent_mutex, (CVal.int 1)] h).2.fields o_queue "num_waiters") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .ne a_parent_mutex (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields o_queue "num_waiters" = (evalBinOp .sub (h.fields o_queue "num_waiters") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "num_waiters" → (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn [(CVal.ptr o_queue), a_parent_mutex] h).fields o_queue f' = h.fields o_queue f')))

theorem c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_thm : c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_spec := by unfold c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_spec c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:708-723` (`_queue_is_full`). -/
def c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn : CFunc :=
  { name := "_queue_is_full"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 708
    lineEnd := 723
    params := ["queue", "p_is_full"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .le (.field (.field (.var "queue") "items") "maxsize") (.int 0)) (.binop .le (.field (.field (.var "queue") "items") "count") (.field (.field (.var "queue") "items") "maxsize")))])) (.seq (.exprStmt (.ite (.binop .gt (.field (.field (.var "queue") "items") "maxsize") (.int 0)) (.binop .eq (.field (.field (.var "queue") "items") "count") (.field (.field (.var "queue") "items") "maxsize")) (.int 0))) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c__queue_is_full_L708_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_p_is_full : CVal),
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn [(CVal.ptr o_queue), a_p_is_full] h = (defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn [(CVal.ptr o_queue), a_p_is_full] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c__queue_is_full_L708_thm : c_Modules__interpqueuesmodule_c__queue_is_full_L708_spec := by unfold c_Modules__interpqueuesmodule_c__queue_is_full_L708_spec c_Modules__interpqueuesmodule_c__queue_is_full_L708_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:873-882` (`_queues_next_id`). -/
def c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn : CFunc :=
  { name := "_queues_next_id"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 873
    lineEnd := 882
    params := ["queues"]
    body := (.seq (.assignLocal "qid" (.field (.var "queues") "next_id")) (.seq (.ifElse (.binop .lt (.var "qid") (.int 0)) (.ret (.unop .neg (.int 13))) .nop) (.seq (.assignField (.var "queues") "next_id" (.binop .add (.field (.var "queues") "next_id") (.int 1))) (.ret (.var "qid"))))) }

def c_Modules__interpqueuesmodule_c__queues_next_id_L873_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat),
    (((evalBinOp .lt (h.fields o_queues "next_id") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn [(CVal.ptr o_queues)] h = (evalUnOp .neg (CVal.int 13)))) ∧
    (((evalBinOp .lt (h.fields o_queues "next_id") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn [(CVal.ptr o_queues)] h).fields o_queues "next_id" = (evalBinOp .add (h.fields o_queues "next_id") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "next_id" → (callCFuncHeap c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn [(CVal.ptr o_queues)] h).fields o_queues f' = h.fields o_queues f') ∧ callCFuncRet c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn [(CVal.ptr o_queues)] h = (h.fields o_queues "next_id")))

theorem c_Modules__interpqueuesmodule_c__queues_next_id_L873_thm : c_Modules__interpqueuesmodule_c__queues_next_id_L873_spec := by unfold c_Modules__interpqueuesmodule_c__queues_next_id_L873_spec c_Modules__interpqueuesmodule_c__queues_next_id_L873_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:959-974` (`_queues_remove`). -/
def c_Modules__interpqueuesmodule_c__queues_remove_L959_fn : CFunc :=
  { name := "_queues_remove"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 959
    lineEnd := 974
    params := ["queues", "qid", "p_queue"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.assignLocal "prev" (.int 0)) (.seq (.callAssign "ref" "_queuerefs_find" [(.field (.var "queues") "head"), (.var "qid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.unop .neg (.int 14)))) .nop) (.seq (.exprStmt (.call "_queues_remove_ref" [(.var "queues"), (.var "ref"), (.var "prev"), (.var "p_queue")])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.int 0)))))))) }

def c_Modules__interpqueuesmodule_c__queues_remove_L959_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_p_queue : CVal),
    (((evalBinOp .eq (defaultCEnv "_queuerefs_find" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h).2.fields o_queues "head"), a_qid, (evalUnOp .addr (CVal.int 0))] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_remove_L959_fn [(CVal.ptr o_queues), a_qid, a_p_queue] h = (evalUnOp .neg (CVal.int 14)))) ∧
    (((evalBinOp .eq (defaultCEnv "_queuerefs_find" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h).2.fields o_queues "head"), a_qid, (evalUnOp .addr (CVal.int 0))] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_remove_L959_fn [(CVal.ptr o_queues), a_qid, a_p_queue] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c__queues_remove_L959_thm : c_Modules__interpqueuesmodule_c__queues_remove_L959_spec := by unfold c_Modules__interpqueuesmodule_c__queues_remove_L959_spec c_Modules__interpqueuesmodule_c__queues_remove_L959_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1278-1293` (`set_external_queue_type`). -/
def c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn : CFunc :=
  { name := "set_external_queue_type"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1278
    lineEnd := 1293
    params := ["state", "queue_type"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "state") "queue_type") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "queue_type")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "queue_type"))]))) .nop) (.seq (.ifElse (.binop .lt (.call "ensure_xid_class" [(.var "queue_type"), (.opaque "compound_lit" [])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "state") "queue_type" (.call "__cwp_Py_NewRef" [(.var "queue_type")])) (.ret (.int 0))))) }

def c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_queue_type : Nat),
    (((evalBinOp .ne (h.fields o_state "queue_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(CVal.ptr o_queue_type), (CVal.opaque "compound_lit" [])] (defaultCEnv "clear_xid_class" [(h.fields o_state "queue_type")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_state "queue_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(CVal.ptr o_queue_type), (CVal.opaque "compound_lit" [])] (defaultCEnv "clear_xid_class" [(h.fields o_state "queue_type")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_state "queue_type") (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(CVal.ptr o_queue_type), (CVal.opaque "compound_lit" [])] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_state "queue_type") (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_xid_class" [(CVal.ptr o_queue_type), (CVal.opaque "compound_lit" [])] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h).fields o_state "queue_type" = (CVal.ptr o_queue_type) ∧ (∀ f' : String, f' ≠ "queue_type" → (callCFuncHeap c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn [(CVal.ptr o_state), (CVal.ptr o_queue_type)] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_thm : c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_spec := by unfold c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_spec c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1296-1310` (`get_external_queue_type`). -/
def c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn : CFunc :=
  { name := "get_external_queue_type"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1296
    lineEnd := 1310
    params := ["module"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "module")]) (.seq (.assignLocal "cls" (.field (.var "state") "queue_type")) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.seq (.ifElse (.binop .lt (.call "ensure_highlevel_module_loaded" []) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "cls" (.field (.var "state") "queue_type")) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cls") (.int 0))])))) .nop) (.ret (.var "cls"))))) }

def c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "get_module_state" [a_module] h).2 (defaultCEnv "get_module_state" [a_module] h).1 "queue_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "ensure_highlevel_module_loaded" [] (defaultCEnv "get_module_state" [a_module] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn [a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "get_module_state" [a_module] h).2 (defaultCEnv "get_module_state" [a_module] h).1 "queue_type") (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "ensure_highlevel_module_loaded" [] (defaultCEnv "get_module_state" [a_module] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn [a_module] h = (fieldVal (defaultCEnv "ensure_highlevel_module_loaded" [] (defaultCEnv "get_module_state" [a_module] h).2).2 (defaultCEnv "get_module_state" [a_module] h).1 "queue_type"))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "get_module_state" [a_module] h).2 (defaultCEnv "get_module_state" [a_module] h).1 "queue_type") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn [a_module] h = (fieldVal (defaultCEnv "get_module_state" [a_module] h).2 (defaultCEnv "get_module_state" [a_module] h).1 "queue_type")))

theorem c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_thm : c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_spec := by unfold c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_spec c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1464-1473` (`clear_interpreter`). -/
def c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_fn : CFunc :=
  { name := "clear_interpreter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1464
    lineEnd := 1473
    params := ["data"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "interp" (.var "data")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "interp") (.call "_get_current_interp" []))])) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.exprStmt (.call "_queues_clear_interpreter" [(.unop .addr (.field (.var "_globals") "queues")), (.var "interpid")])))))) }

def c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal),
    (((evalBinOp .eq (fieldVal h CVal.null "module_count") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_fn [a_data] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h CVal.null "module_count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_fn [a_data] h).fields = ((defaultCEnv "_queues_clear_interpreter" [(evalUnOp .addr (fieldVal (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2 CVal.null "queues")), (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).1] (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_fn [a_data] h).exc = ((defaultCEnv "_queues_clear_interpreter" [(evalUnOp .addr (fieldVal (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2 CVal.null "queues")), (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).1] (defaultCEnv "PyInterpreterState_GetID" [a_data] (defaultCEnv "_get_current_interp" [] h).2).2).2).exc))

theorem c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_thm : c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_spec := by unfold c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_spec c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1562-1570` (`_interpqueues_destroy_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_fn : CFunc :=
  { name := "_interpqueues_destroy_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1562
    lineEnd := 1570
    params := ["module", "qid"]
    body := (.seq (.callAssign "err" "queue_destroy" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid")]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_destroy" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "queue_destroy" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_destroy" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "queue_destroy" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_fn [a_module, a_qid] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_thm : c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_spec c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1664-1681` (`_interpqueues_get_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_fn : CFunc :=
  { name := "_interpqueues_get_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1664
    lineEnd := 1681
    params := ["module", "qid"]
    body := (.seq (.assignLocal "obj" (.int 0)) (.seq (.assignLocal "unboundop" (.int 0)) (.seq (.callAssign "err" "queue_get" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "obj")), (.unop .addr (.var "unboundop"))]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "Py_BuildValue" [(.str "Oi"), (.unop .addr (.opaque "Py_None" [])), (.var "unboundop")])) .nop) (.seq (.callAssign "res" "Py_BuildValue" [(.str "OO"), (.var "obj"), (.unop .addr (.opaque "Py_None" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.var "res"))))))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_fn [a_module, a_qid] h = (defaultCEnv "Py_BuildValue" [(CVal.str "Oi"), (evalUnOp .addr (CVal.opaque "Py_None" [])), (CVal.int 0)] (defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).2).2).1)) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_fn [a_module, a_qid] h = (defaultCEnv "Py_BuildValue" [(CVal.str "OO"), (CVal.int 0), (evalUnOp .addr (CVal.opaque "Py_None" []))] (defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_get" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h).2).2).1))

theorem c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_thm : c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_spec c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1693-1706` (`_interpqueues_bind_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_fn : CFunc :=
  { name := "_interpqueues_bind_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1693
    lineEnd := 1706
    params := ["module", "qid"]
    body := (.seq (.callAssign "err" "_queues_incref" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid")]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "_queues_incref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "_queues_incref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "_queues_incref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "_queues_incref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_fn [a_module, a_qid] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_thm : c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_spec c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1718-1732` (`_interpqueues_release_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_fn : CFunc :=
  { name := "_interpqueues_release_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1718
    lineEnd := 1732
    params := ["module", "qid"]
    body := (.seq (.callAssign "err" "_queues_decref" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid")]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "_queues_decref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "_queues_decref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "_queues_decref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).1, a_module, a_qid] (defaultCEnv "_queues_decref" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid] h).2).1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_fn [a_module, a_qid] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_thm : c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_spec c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1742-1751` (`_interpqueues_get_maxsize_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_fn : CFunc :=
  { name := "_interpqueues_get_maxsize_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1742
    lineEnd := 1751
    params := ["module", "qid"]
    body := (.seq (.assignLocal "maxsize" (.unop .neg (.int 1))) (.seq (.callAssign "err" "queue_get_maxsize" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "maxsize"))]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromLongLong" [(.var "maxsize")]))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_fn [a_module, a_qid] h = (defaultCEnv "PyLong_FromLongLong" [(evalUnOp .neg (CVal.int 1))] (defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_maxsize" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).2).1))

theorem c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_thm : c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_spec c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1782-1794` (`_interpqueues_is_full_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn : CFunc :=
  { name := "_interpqueues_is_full_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1782
    lineEnd := 1794
    params := ["module", "qid"]
    body := (.seq (.assignLocal "is_full" (.int 0)) (.seq (.callAssign "err" "queue_is_full" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "is_full"))]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "is_full") (.ret (.call "__cwp_Py_True" [])) .nop) (.ret (.call "__cwp_Py_False" [])))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = false → ((CVal.int 0)).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn [a_module, a_qid] h = (CVal.bool true))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).1, a_module, a_qid] (defaultCEnv "queue_is_full" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.int 0))] h).2).1).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn [a_module, a_qid] h = (CVal.bool false)))

theorem c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_thm : c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_spec c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_fn; c_wp_ext

/-- Mirror of `Modules/_interpqueuesmodule.c:1804-1814` (`_interpqueues_get_count_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_fn : CFunc :=
  { name := "_interpqueues_get_count_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1804
    lineEnd := 1814
    params := ["module", "qid"]
    body := (.seq (.assignLocal "count" (.unop .neg (.int 1))) (.seq (.callAssign "err" "queue_get_count" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "count"))]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "count") (.int 0))])) (.ret (.call "PyLong_FromSsize_t" [(.var "count")])))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_fn [a_module, a_qid] h = (CVal.int 0))) ∧
    (((defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_fn [a_module, a_qid] h = (defaultCEnv "PyLong_FromSsize_t" [(evalUnOp .neg (CVal.int 1))] (defaultCEnv "handle_queue_error" [(defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).1, a_module, a_qid] (defaultCEnv "queue_get_count" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h).2).2).1))

theorem c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_thm : c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_spec c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:21-30` (`get_ast_state`). -/
def c_Python_Python_ast_c_get_ast_state_L21_fn : CFunc :=
  { name := "get_ast_state"
    pyFile := "Python/Python-ast.c"
    lineStart := 21
    lineEnd := 30
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "ast"))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "state") "finalized"))])) (.seq (.ifElse (.binop .lt (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "state") "once")), (.unop .addr (.var "init_types")), (.var "state")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "state")))))) }

def c_Python_Python_ast_c_get_ast_state_L21_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .lt (defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "ast")) "once")), (evalUnOp .addr CVal.null), (evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "ast"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_get_ast_state_L21_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "ast")) "once")), (evalUnOp .addr CVal.null), (evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "ast"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_get_ast_state_L21_fn [] h = (evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "ast"))))

theorem c_Python_Python_ast_c_get_ast_state_L21_thm : c_Python_Python_ast_c_get_ast_state_L21_spec := by unfold c_Python_Python_ast_c_get_ast_state_L21_spec c_Python_Python_ast_c_get_ast_state_L21_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:6074-6087` (`obj2ast_int`). -/
def c_Python_Python_ast_c_obj2ast_int_L6074_fn : CFunc :=
  { name := "obj2ast_int"
    pyFile := "Python/Python-ast.c"
    lineStart := 6074
    lineEnd := 6087
    params := ["_unused_state", "obj", "out", "arena"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "obj")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid integer value: %R"), (.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "i" "PyLong_AsInt" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.var "i")) (.ret (.int 0)))))) }

def c_Python_Python_ast_c_obj2ast_int_L6074_spec : Prop :=
  ∀ (h : CHeap) (a__unused_state : CVal) (o_obj : Nat) (a_out : CVal) (a_arena : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).1)).truthy = true → ((callCFuncHeap c_Python_Python_ast_c_obj2ast_int_L6074_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h).exc.isSome = true ∧ callCFuncRet c_Python_Python_ast_c_obj2ast_int_L6074_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsInt" [(CVal.ptr o_obj)] (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsInt" [(CVal.ptr o_obj)] (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).2).2).1)).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_int_L6074_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsInt" [(CVal.ptr o_obj)] (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsInt" [(CVal.ptr o_obj)] (defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h).2).2).1)).truthy = false → (callCFuncRet c_Python_Python_ast_c_obj2ast_int_L6074_fn [a__unused_state, (CVal.ptr o_obj), a_out, a_arena] h = (CVal.int 0)))

theorem c_Python_Python_ast_c_obj2ast_int_L6074_thm : c_Python_Python_ast_c_obj2ast_int_L6074_spec := by unfold c_Python_Python_ast_c_obj2ast_int_L6074_spec c_Python_Python_ast_c_obj2ast_int_L6074_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:10064-10075` (`ast2obj_expr_context`). -/
def c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn : CFunc :=
  { name := "ast2obj_expr_context"
    pyFile := "Python/Python-ast.c"
    lineStart := 10064
    lineEnd := 10075
    params := ["state", "o"]
    body := (.seq (.switch (.var "o") [(1, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Load_singleton")]))), (2, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Store_singleton")]))), (3, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Del_singleton")])))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_Python_ast_c_ast2obj_expr_context_L10064_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_o : Int),
    (i_o = 1 → (callCFuncRet c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Load_singleton")] h).1)) ∧
    (i_o = 2 → (callCFuncRet c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Store_singleton")] h).1)) ∧
    (i_o = 3 → (callCFuncRet c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Del_singleton")] h).1)) ∧
    ((i_o == 1) = false → (i_o == 2) = false → (i_o == 3) = false → ((callCFuncHeap c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn [(CVal.ptr o_state), (CVal.int i_o)] h) = h))

theorem c_Python_Python_ast_c_ast2obj_expr_context_L10064_thm : c_Python_Python_ast_c_ast2obj_expr_context_L10064_spec := by unfold c_Python_Python_ast_c_ast2obj_expr_context_L10064_spec c_Python_Python_ast_c_ast2obj_expr_context_L10064_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:10076-10085` (`ast2obj_boolop`). -/
def c_Python_Python_ast_c_ast2obj_boolop_L10076_fn : CFunc :=
  { name := "ast2obj_boolop"
    pyFile := "Python/Python-ast.c"
    lineStart := 10076
    lineEnd := 10085
    params := ["state", "o"]
    body := (.seq (.switch (.var "o") [(1, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "And_singleton")]))), (2, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Or_singleton")])))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_Python_ast_c_ast2obj_boolop_L10076_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_o : Int),
    (i_o = 1 → (callCFuncRet c_Python_Python_ast_c_ast2obj_boolop_L10076_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "And_singleton")] h).1)) ∧
    (i_o = 2 → (callCFuncRet c_Python_Python_ast_c_ast2obj_boolop_L10076_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Or_singleton")] h).1)) ∧
    ((i_o == 1) = false → (i_o == 2) = false → ((callCFuncHeap c_Python_Python_ast_c_ast2obj_boolop_L10076_fn [(CVal.ptr o_state), (CVal.int i_o)] h) = h))

theorem c_Python_Python_ast_c_ast2obj_boolop_L10076_thm : c_Python_Python_ast_c_ast2obj_boolop_L10076_spec := by unfold c_Python_Python_ast_c_ast2obj_boolop_L10076_spec c_Python_Python_ast_c_ast2obj_boolop_L10076_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:10118-10131` (`ast2obj_unaryop`). -/
def c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn : CFunc :=
  { name := "ast2obj_unaryop"
    pyFile := "Python/Python-ast.c"
    lineStart := 10118
    lineEnd := 10131
    params := ["state", "o"]
    body := (.seq (.switch (.var "o") [(1, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Invert_singleton")]))), (2, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "Not_singleton")]))), (3, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "UAdd_singleton")]))), (4, (.ret (.call "__cwp_Py_NewRef" [(.field (.var "state") "USub_singleton")])))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_Python_ast_c_ast2obj_unaryop_L10118_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_o : Int),
    (i_o = 1 → (callCFuncRet c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Invert_singleton")] h).1)) ∧
    (i_o = 2 → (callCFuncRet c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "Not_singleton")] h).1)) ∧
    (i_o = 3 → (callCFuncRet c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "UAdd_singleton")] h).1)) ∧
    (i_o = 4 → (callCFuncRet c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn [(CVal.ptr o_state), (CVal.int i_o)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_state "USub_singleton")] h).1)) ∧
    ((i_o == 1) = false → (i_o == 2) = false → (i_o == 3) = false → (i_o == 4) = false → ((callCFuncHeap c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn [(CVal.ptr o_state), (CVal.int i_o)] h) = h))

theorem c_Python_Python_ast_c_ast2obj_unaryop_L10118_thm : c_Python_Python_ast_c_ast2obj_unaryop_L10118_spec := by unfold c_Python_Python_ast_c_ast2obj_unaryop_L10118_spec c_Python_Python_ast_c_ast2obj_unaryop_L10118_fn; c_wp_ext

/-- Mirror of `Python/Python-ast.c:17997-18010` (`ast_is_abstract`). -/
def c_Python_Python_ast_c_ast_is_abstract_L17997_fn : CFunc :=
  { name := "ast_is_abstract"
    pyFile := "Python/Python-ast.c"
    lineStart := 17997
    lineEnd := 18010
    params := ["_unused_module", "cls"]
    body := (.seq (.callAssign "state" "get_ast_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "contains" "PySet_Contains" [(.field (.var "state") "abstract_types"), (.var "cls")]) (.seq (.ifElse (.binop .eq (.var "contains") (.unop .neg (.int 1))) (.ret (.int 0)) (.ifElse (.binop .eq (.var "contains") (.int 1)) (.ret (.call "__cwp_Py_True" [])) .nop)) (.ret (.call "__cwp_Py_False" [])))))) }

def c_Python_Python_ast_c_ast_is_abstract_L17997_spec : Prop :=
  ∀ (h : CHeap) (a__unused_module : CVal) (a_cls : CVal),
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_ast_is_abstract_L17997_fn [a__unused_module, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(fieldVal (defaultCEnv "get_ast_state" [] h).2 (defaultCEnv "get_ast_state" [] h).1 "abstract_types"), a_cls] (defaultCEnv "get_ast_state" [] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_Python_ast_c_ast_is_abstract_L17997_fn [a__unused_module, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(fieldVal (defaultCEnv "get_ast_state" [] h).2 (defaultCEnv "get_ast_state" [] h).1 "abstract_types"), a_cls] (defaultCEnv "get_ast_state" [] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(fieldVal (defaultCEnv "get_ast_state" [] h).2 (defaultCEnv "get_ast_state" [] h).1 "abstract_types"), a_cls] (defaultCEnv "get_ast_state" [] h).2).1 (CVal.int 1))).truthy = true → (callCFuncRet c_Python_Python_ast_c_ast_is_abstract_L17997_fn [a__unused_module, a_cls] h = (CVal.bool true))) ∧
    (((evalBinOp .eq (defaultCEnv "get_ast_state" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(fieldVal (defaultCEnv "get_ast_state" [] h).2 (defaultCEnv "get_ast_state" [] h).1 "abstract_types"), a_cls] (defaultCEnv "get_ast_state" [] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(fieldVal (defaultCEnv "get_ast_state" [] h).2 (defaultCEnv "get_ast_state" [] h).1 "abstract_types"), a_cls] (defaultCEnv "get_ast_state" [] h).2).1 (CVal.int 1))).truthy = false → (callCFuncRet c_Python_Python_ast_c_ast_is_abstract_L17997_fn [a__unused_module, a_cls] h = (CVal.bool false)))

theorem c_Python_Python_ast_c_ast_is_abstract_L17997_thm : c_Python_Python_ast_c_ast_is_abstract_L17997_spec := by unfold c_Python_Python_ast_c_ast_is_abstract_L17997_spec c_Python_Python_ast_c_ast_is_abstract_L17997_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:1299-1313` (`call_instrumentation_vector_protected`). -/
def c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn : CFunc :=
  { name := "call_instrumentation_vector_protected"
    pyFile := "Python/instrumentation.c"
    lineStart := 1299
    lineEnd := 1313
    params := ["tstate", "event", "frame", "instr", "nargs", "args"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "err" "call_instrumentation_vector" [(.var "instr"), (.var "tstate"), (.var "event"), (.var "frame"), (.var "instr"), (.var "nargs"), (.var "args")]) (.seq (.ifElse (.var "err") (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "exc")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")]))) (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])))))) }

def c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_event : CVal) (a_frame : CVal) (a_instr : CVal) (a_nargs : CVal) (a_args : CVal),
    (((defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn [a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] h).fields = ((defaultCEnv "_PyErr_Occurred" [a_tstate] (defaultCEnv "__cwp_Py_XDECREF" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn [a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] h).exc = ((defaultCEnv "_PyErr_Occurred" [a_tstate] (defaultCEnv "__cwp_Py_XDECREF" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).2).exc)) ∧
    (((defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).1).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn [a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] h).fields = ((defaultCEnv "_PyErr_Occurred" [a_tstate] (defaultCEnv "_PyErr_SetRaisedException" [a_tstate, (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn [a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] h).exc = ((defaultCEnv "_PyErr_Occurred" [a_tstate] (defaultCEnv "_PyErr_SetRaisedException" [a_tstate, (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, a_nargs, a_args] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).2).exc))

theorem c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_thm : c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_spec := by unfold c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_spec c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:2032-2041` (`check_tool`). -/
def c_Python_instrumentation_c_check_tool_L2032_fn : CFunc :=
  { name := "check_tool"
    pyFile := "Python/instrumentation.c"
    lineStart := 2032
    lineEnd := 2041
    params := ["interp", "tool_id"]
    body := (.seq (.ifElse (.binop .and (.binop .lt (.var "tool_id") (.int 6)) (.binop .eq (.index (.field (.var "interp") "monitoring_tool_names") (.var "tool_id")) (.int 0))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "tool %d is not in use"), (.var "tool_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_instrumentation_c_check_tool_L2032_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (i_tool_id : Int),
    (((evalBinOp .and (evalBinOp .lt (CVal.int i_tool_id) (CVal.int 6)) (evalBinOp .eq (indexVal h (h.fields o_interp "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_check_tool_L2032_fn [(CVal.ptr o_interp), (CVal.int i_tool_id)] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_check_tool_L2032_fn [(CVal.ptr o_interp), (CVal.int i_tool_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .lt (CVal.int i_tool_id) (CVal.int 6)) (evalBinOp .eq (indexVal h (h.fields o_interp "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_instrumentation_c_check_tool_L2032_fn [(CVal.ptr o_interp), (CVal.int i_tool_id)] h = (CVal.int 0)))

theorem c_Python_instrumentation_c_check_tool_L2032_thm : c_Python_instrumentation_c_check_tool_L2032_spec := by unfold c_Python_instrumentation_c_check_tool_L2032_spec c_Python_instrumentation_c_check_tool_L2032_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:2222-2238` (`monitoring_clear_tool_id_impl`). -/
def c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn : CFunc :=
  { name := "monitoring_clear_tool_id_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2222
    lineEnd := 2238
    params := ["module", "tool_id"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .ne (.index (.field (.var "interp") "monitoring_tool_names") (.var "tool_id")) (.int 0)) (.ifElse (.binop .lt (.call "_PyMonitoring_ClearToolId" [(.var "tool_id")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ret (.call "__cwp_Py_None" []))))) }

def c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_tool_id : Int),
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn [a_module, (CVal.int i_tool_id)] h = (CVal.int 0))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyMonitoring_ClearToolId" [(CVal.int i_tool_id)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn [a_module, (CVal.int i_tool_id)] h = (CVal.int 0))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyMonitoring_ClearToolId" [(CVal.int i_tool_id)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn [a_module, (CVal.int i_tool_id)] h = (CVal.opaque "Py_None" []))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn [a_module, (CVal.int i_tool_id)] h = (CVal.opaque "Py_None" [])))

theorem c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_thm : c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_spec := by unfold c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_spec c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:2249-2265` (`monitoring_free_tool_id_impl`). -/
def c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn : CFunc :=
  { name := "monitoring_free_tool_id_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2249
    lineEnd := 2265
    params := ["module", "tool_id"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .ne (.index (.field (.var "interp") "monitoring_tool_names") (.var "tool_id")) (.int 0)) (.ifElse (.binop .lt (.call "_PyMonitoring_ClearToolId" [(.var "tool_id")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.index (.field (.var "interp") "monitoring_tool_names") (.var "tool_id")))])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_tool_id : Int),
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn [a_module, (CVal.int i_tool_id)] h = (CVal.int 0))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyMonitoring_ClearToolId" [(CVal.int i_tool_id)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn [a_module, (CVal.int i_tool_id)] h = (CVal.int 0))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyMonitoring_ClearToolId" [(CVal.int i_tool_id)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn [a_module, (CVal.int i_tool_id)] h = (CVal.opaque "Py_None" []))) ∧
    (((defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).1).truthy = false → ((evalBinOp .ne (indexVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h).2).1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn [a_module, (CVal.int i_tool_id)] h = (CVal.opaque "Py_None" [])))

theorem c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_thm : c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_spec := by unfold c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_spec c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:2847-2856` (`exception_event_teardown`). -/
def c_Python_instrumentation_c_exception_event_teardown_L2847_fn : CFunc :=
  { name := "exception_event_teardown"
    pyFile := "Python/instrumentation.c"
    lineStart := 2847
    lineEnd := 2856
    params := ["err", "exc"]
    body := (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "exc")])))) (.ret (.var "err"))) }

def c_Python_instrumentation_c_exception_event_teardown_L2847_spec : Prop :=
  ∀ (h : CHeap) (a_err : CVal) (o_exc : Nat),
    (((evalBinOp .eq a_err (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_exception_event_teardown_L2847_fn [a_err, (CVal.ptr o_exc)] h = a_err)) ∧
    (((evalBinOp .eq a_err (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_exception_event_teardown_L2847_fn [a_err, (CVal.ptr o_exc)] h).refcnt o_exc = h.refcnt o_exc - 1 ∧ callCFuncRet c_Python_instrumentation_c_exception_event_teardown_L2847_fn [a_err, (CVal.ptr o_exc)] h = a_err))

theorem c_Python_instrumentation_c_exception_event_teardown_L2847_thm : c_Python_instrumentation_c_exception_event_teardown_L2847_spec := by unfold c_Python_instrumentation_c_exception_event_teardown_L2847_spec c_Python_instrumentation_c_exception_event_teardown_L2847_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:2943-2957` (`_PyMonitoring_FireStopIterationEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn : CFunc :=
  { name := "_PyMonitoring_FireStopIterationEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2943
    lineEnd := 2957
    params := ["state", "codelike", "offset", "value"]
    body := (.seq (.assignLocal "event" (.int 10)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_StopIteration"), (.var "value")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])) (.ret (.call "exception_event_teardown" [(.var "err"), (.int 0)])))))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr CVal.null), (CVal.int 10)] (defaultCEnv "PyErr_SetObject" [CVal.null, a_value] (defaultCEnv "PyErr_Occurred" [] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn [(CVal.ptr o_state), a_codelike, a_offset, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn [(CVal.ptr o_state), a_codelike, a_offset, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr CVal.null), (CVal.int 10)] (defaultCEnv "PyErr_SetObject" [CVal.null, a_value] (defaultCEnv "PyErr_Occurred" [] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn [(CVal.ptr o_state), a_codelike, a_offset, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn [(CVal.ptr o_state), a_codelike, a_offset, a_value] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(CVal.ptr o_state), a_codelike, a_offset, (CVal.opaque "init_list" [(CVal.int 0), (CVal.int 0), (CVal.int 0), CVal.null]), (CVal.int 3), (CVal.int 10)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr CVal.null), (CVal.int 10)] (defaultCEnv "PyErr_SetObject" [CVal.null, a_value] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).1, (CVal.int 0)] (defaultCEnv "__cwp_Py_DECREF" [CVal.null] (defaultCEnv "capi_call_instrumentation" [(CVal.ptr o_state), a_codelike, a_offset, (CVal.opaque "init_list" [(CVal.int 0), (CVal.int 0), (CVal.int 0), CVal.null]), (CVal.int 3), (CVal.int 10)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr CVal.null), (CVal.int 10)] (defaultCEnv "PyErr_SetObject" [CVal.null, a_value] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_thm : c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_spec c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:3053-3065` (`make_branch_handler`). -/
def c_Python_instrumentation_c_make_branch_handler_L3053_fn : CFunc :=
  { name := "make_branch_handler"
    pyFile := "Python/instrumentation.c"
    lineStart := 3053
    lineEnd := 3065
    params := ["tool_id", "handler", "right"]
    body := (.seq (.callAssign "callback" "_PyObject_New" [(.unop .addr (.var "_PyLegacyBranchEventHandler_Type"))]) (.seq (.ifElse (.binop .eq (.var "callback") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "callback") "vectorcall" (.var "branch_handler_vectorcall")) (.seq (.assignField (.var "callback") "handler" (.call "__cwp_Py_NewRef" [(.var "handler")])) (.seq (.assignField (.var "callback") "right" (.var "right")) (.seq (.assignField (.var "callback") "tool_id" (.var "tool_id")) (.ret (.var "callback")))))))) }

def c_Python_instrumentation_c_make_branch_handler_L3053_spec : Prop :=
  ∀ (h : CHeap) (a_tool_id : CVal) (o_handler : Nat) (a_right : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_make_branch_handler_L3053_fn [a_tool_id, (CVal.ptr o_handler), a_right] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_make_branch_handler_L3053_fn [a_tool_id, (CVal.ptr o_handler), a_right] h = (defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h).1))

theorem c_Python_instrumentation_c_make_branch_handler_L3053_thm : c_Python_instrumentation_c_make_branch_handler_L3053_spec := by unfold c_Python_instrumentation_c_make_branch_handler_L3053_spec c_Python_instrumentation_c_make_branch_handler_L3053_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:184-201` (`getset_get`). -/
def c_Objects_descrobject_c_getset_get_L184_fn : CFunc :=
  { name := "getset_get"
    pyFile := "Objects/descrobject.c"
    lineStart := 184
    lineEnd := 201
    params := ["self", "obj", "type"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "descr")])) .nop) (.seq (.ifElse (.binop .lt (.call "descr_check" [(.var "descr"), (.var "obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "descr") "d_getset") "get") (.int 0)) (.ret (.call "get" [(.var "obj"), (.field (.field (.var "descr") "d_getset") "closure")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "attribute '%V' of '%.100s' objects is not readable"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name")])) (.ret (.int 0))))))) }

def c_Objects_descrobject_c_getset_get_L184_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_type : CVal),
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_get_L184_fn [(CVal.ptr o_self), a_obj, a_type] h = (defaultCEnv "_Py_NewRef" [(CVal.ptr o_self)] h).1)) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_get_L184_fn [(CVal.ptr o_self), a_obj, a_type] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2 ((defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2.fields o_self "d_getset") "get") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_get_L184_fn [(CVal.ptr o_self), a_obj, a_type] h = (defaultCEnv "get" [a_obj, (fieldVal (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2 ((defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2.fields o_self "d_getset") "closure")] (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2).1)) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2 ((defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h).2.fields o_self "d_getset") "get") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_descrobject_c_getset_get_L184_fn [(CVal.ptr o_self), a_obj, a_type] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_getset_get_L184_fn [(CVal.ptr o_self), a_obj, a_type] h = (CVal.int 0)))

theorem c_Objects_descrobject_c_getset_get_L184_thm : c_Objects_descrobject_c_getset_get_L184_spec := by unfold c_Objects_descrobject_c_getset_get_L184_spec c_Objects_descrobject_c_getset_get_L184_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:346-349` (`set_original_opcode`). -/
def c_Python_instrumentation_c_set_original_opcode_L346_fn : CFunc :=
  { name := "set_original_opcode"
    pyFile := "Python/instrumentation.c"
    lineStart := 346
    lineEnd := 349
    params := ["line_data", "index", "opcode"]
    body := (.assignIndex (.field (.var "line_data") "data") (.binop .mul (.var "index") (.field (.var "line_data") "bytes_per_entry")) (.var "opcode")) }

def c_Python_instrumentation_c_set_original_opcode_L346_spec : Prop :=
  ∀ (h : CHeap) (o_line_data : Nat) (a_index : CVal) (a_opcode : CVal),
    (callCFuncHeap c_Python_instrumentation_c_set_original_opcode_L346_fn [(CVal.ptr o_line_data), a_index, a_opcode] h).fields = ((setIndexVal h (h.fields o_line_data "data") (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) a_opcode)).fields ∧
    (callCFuncHeap c_Python_instrumentation_c_set_original_opcode_L346_fn [(CVal.ptr o_line_data), a_index, a_opcode] h).exc = ((setIndexVal h (h.fields o_line_data "data") (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) a_opcode)).exc

theorem c_Python_instrumentation_c_set_original_opcode_L346_thm : c_Python_instrumentation_c_set_original_opcode_L346_spec := by unfold c_Python_instrumentation_c_set_original_opcode_L346_spec c_Python_instrumentation_c_set_original_opcode_L346_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:784-794` (`instrument_line`). -/
def c_Python_instrumentation_c_instrument_line_L784_fn : CFunc :=
  { name := "instrument_line"
    pyFile := "Python/instrumentation.c"
    lineStart := 784
    lineEnd := 794
    params := ["code", "bytecode", "monitoring", "i"]
    body := (.seq (.assignLocal "opcode_ptr" (.unop .addr (.field (.field (.index (.var "bytecode") (.var "i")) "op") "code"))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.ret .void) .nop) (.seq (.exprStmt (.call "set_original_opcode" [(.field (.var "monitoring") "lines"), (.var "i"), (.index (.var "_PyOpcode_Deopt") (.var "opcode"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "get_line_delta" [(.field (.var "monitoring") "lines"), (.var "i")]) (.unop .neg (.int 2)))])) (.exprStmt (.int 253))))))) }

def c_Python_instrumentation_c_instrument_line_L784_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int),
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))) (CVal.int 253))).truthy = true → (callCFuncRet c_Python_instrumentation_c_instrument_line_L784_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h = CVal.void)) ∧
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))) (CVal.int 253))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_instrument_line_L784_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).fields = ((defaultCEnv "get_line_delta" [((defaultCEnv "set_original_opcode" [(h.fields o_monitoring "lines"), (CVal.int i_i), (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))))] h).2.fields o_monitoring "lines"), (CVal.int i_i)] (defaultCEnv "set_original_opcode" [(h.fields o_monitoring "lines"), (CVal.int i_i), (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))))] h).2).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_instrument_line_L784_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).exc = ((defaultCEnv "get_line_delta" [((defaultCEnv "set_original_opcode" [(h.fields o_monitoring "lines"), (CVal.int i_i), (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))))] h).2.fields o_monitoring "lines"), (CVal.int i_i)] (defaultCEnv "set_original_opcode" [(h.fields o_monitoring "lines"), (CVal.int i_i), (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (h.arr o_bytecode i_i) "op") "code"))))] h).2).2).exc))

theorem c_Python_instrumentation_c_instrument_line_L784_thm : c_Python_instrumentation_c_instrument_line_L784_spec := by unfold c_Python_instrumentation_c_instrument_line_L784_spec c_Python_instrumentation_c_instrument_line_L784_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:853-858` (`tools_is_subset_for_event`). -/
def c_Python_instrumentation_c_tools_is_subset_for_event_L853_fn : CFunc :=
  { name := "tools_is_subset_for_event"
    pyFile := "Python/instrumentation.c"
    lineStart := 853
    lineEnd := 858
    params := ["code", "event", "tools"]
    body := (.seq (.assignLocal "global_tools" (.index (.field (.field (.call "_PyInterpreterState_GET" []) "monitors") "tools") (.var "event"))) (.seq (.assignLocal "local_tools" (.index (.field (.field (.field (.var "code") "_co_monitoring") "local_monitors") "tools") (.var "event"))) (.ret (.binop .eq (.var "tools") (.binop .band (.binop .bor (.var "global_tools") (.var "local_tools")) (.var "tools")))))) }

def c_Python_instrumentation_c_tools_is_subset_for_event_L853_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_event : Int) (a_tools : CVal),
    callCFuncRet c_Python_instrumentation_c_tools_is_subset_for_event_L853_fn [(CVal.ptr o_code), (CVal.int i_event), a_tools] h = (evalBinOp .eq a_tools (evalBinOp .band (evalBinOp .bor (indexVal h (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "monitors") "tools") (CVal.int i_event)) (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "local_monitors") "tools") (CVal.int i_event))) a_tools))

theorem c_Python_instrumentation_c_tools_is_subset_for_event_L853_thm : c_Python_instrumentation_c_tools_is_subset_for_event_L853_spec := by unfold c_Python_instrumentation_c_tools_is_subset_for_event_L853_spec c_Python_instrumentation_c_tools_is_subset_for_event_L853_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:895-913` (`add_tools`). -/
def c_Python_instrumentation_c_add_tools_L895_fn : CFunc :=
  { name := "add_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 895
    lineEnd := 913
    params := ["code", "offset", "event", "tools"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 5))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 6))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "event") (.int 10))])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "code") "_co_monitoring")])) (.seq (.ifElse (.binop .and (.field (.var "code") "_co_monitoring") (.field (.field (.var "code") "_co_monitoring") "tools")) (.assignIndex (.field (.field (.var "code") "_co_monitoring") "tools") (.var "offset") (.binop .bor (.index (.field (.field (.var "code") "_co_monitoring") "tools") (.var "offset")) (.var "tools"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_popcount32" [(.var "tools")]) (.int 1))])) (.exprStmt (.call "__cwp_assert" [(.call "tools_is_subset_for_event" [(.var "code"), (.var "event"), (.var "tools")])])))) (.exprStmt (.call "instrument" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.field (.var "code") "_co_monitoring"), (.var "offset")]))))))) }

def c_Python_instrumentation_c_add_tools_L895_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (a_event : CVal) (a_tools : CVal),
    (((evalBinOp .and (h.fields o_code "_co_monitoring") (fieldVal h (h.fields o_code "_co_monitoring") "tools"))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_add_tools_L895_fn [(CVal.ptr o_code), (CVal.int i_offset), a_event, a_tools] h).fields = ((defaultCEnv "instrument" [(CVal.ptr o_code), ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools)).fields o_code "co_code_adaptive"), ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools)).fields o_code "_co_monitoring"), (CVal.int i_offset)] (setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools))).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_add_tools_L895_fn [(CVal.ptr o_code), (CVal.int i_offset), a_event, a_tools] h).exc = ((defaultCEnv "instrument" [(CVal.ptr o_code), ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools)).fields o_code "co_code_adaptive"), ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools)).fields o_code "_co_monitoring"), (CVal.int i_offset)] (setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset) (evalBinOp .bor (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "tools") (CVal.int i_offset)) a_tools))).2).exc)) ∧
    (((evalBinOp .and (h.fields o_code "_co_monitoring") (fieldVal h (h.fields o_code "_co_monitoring") "tools"))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_add_tools_L895_fn [(CVal.ptr o_code), (CVal.int i_offset), a_event, a_tools] h).fields = ((defaultCEnv "instrument" [(CVal.ptr o_code), ((defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2.fields o_code "co_code_adaptive"), ((defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2.fields o_code "_co_monitoring"), (CVal.int i_offset)] (defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_add_tools_L895_fn [(CVal.ptr o_code), (CVal.int i_offset), a_event, a_tools] h).exc = ((defaultCEnv "instrument" [(CVal.ptr o_code), ((defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2.fields o_code "co_code_adaptive"), ((defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2.fields o_code "_co_monitoring"), (CVal.int i_offset)] (defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), a_event, a_tools] (defaultCEnv "_Py_popcount32" [a_tools] h).2).2).2).exc))

theorem c_Python_instrumentation_c_add_tools_L895_thm : c_Python_instrumentation_c_add_tools_L895_spec := by unfold c_Python_instrumentation_c_add_tools_L895_spec c_Python_instrumentation_c_add_tools_L895_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:952-973` (`remove_per_instruction_tools`). -/
def c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn : CFunc :=
  { name := "remove_per_instruction_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 952
    lineEnd := 973
    params := ["code", "offset", "tools"]
    body := (.seq (.assignLocal "monitoring" (.field (.var "code") "_co_monitoring")) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "code") "_co_monitoring")])) (.seq (.ifElse (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.seq (.assignLocal "toolsptr" (.unop .addr (.index (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.var "offset")))) (.assignLocal "should_de_instrument" (.binop .eq (.unop .deref (.var "toolsptr")) (.int 0)))) (.seq (.assignLocal "single_tool" (.index (.field (.field (.field (.var "code") "_co_monitoring") "active_monitors") "tools") (.int 6))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.call "_Py_popcount32" [(.var "single_tool")]) (.int 1))])) (.assignLocal "should_de_instrument" (.binop .eq (.binop .band (.var "single_tool") (.var "tools")) (.var "single_tool")))))) (.ifElse (.var "should_de_instrument") (.exprStmt (.call "de_instrument_per_instruction" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.var "monitoring"), (.var "offset")])) .nop)))) }

def c_Python_instrumentation_c_remove_per_instruction_tools_L952_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (a_tools : CVal),
    (((fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools")).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools") (CVal.int i_offset)))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = ((defaultCEnv "de_instrument_per_instruction" [(CVal.ptr o_code), (h.fields o_code "co_code_adaptive"), (h.fields o_code "_co_monitoring"), (CVal.int i_offset)] h).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = ((defaultCEnv "de_instrument_per_instruction" [(CVal.ptr o_code), (h.fields o_code "co_code_adaptive"), (h.fields o_code "_co_monitoring"), (CVal.int i_offset)] h).2).exc)) ∧
    (((fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools")).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools") (CVal.int i_offset)))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h) = h)) ∧
    (((fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools")).truthy = false → ((evalBinOp .eq (evalBinOp .band (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6)) a_tools) (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6)))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = ((defaultCEnv "de_instrument_per_instruction" [(CVal.ptr o_code), ((defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2.fields o_code "co_code_adaptive"), (h.fields o_code "_co_monitoring"), (CVal.int i_offset)] (defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = ((defaultCEnv "de_instrument_per_instruction" [(CVal.ptr o_code), ((defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2.fields o_code "co_code_adaptive"), (h.fields o_code "_co_monitoring"), (CVal.int i_offset)] (defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2).2).exc)) ∧
    (((fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_tools")).truthy = false → ((evalBinOp .eq (evalBinOp .band (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6)) a_tools) (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6)))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = ((defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = ((defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 6))] h).2).exc))

theorem c_Python_instrumentation_c_remove_per_instruction_tools_L952_thm : c_Python_instrumentation_c_remove_per_instruction_tools_L952_spec := by unfold c_Python_instrumentation_c_remove_per_instruction_tools_L952_spec c_Python_instrumentation_c_remove_per_instruction_tools_L952_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:1051-1070` (`set_global_version`). -/
def c_Python_instrumentation_c_set_global_version_L1051_fn : CFunc :=
  { name := "set_global_version"
    pyFile := "Python/instrumentation.c"
    lineStart := 1051
    lineEnd := 1070
    params := ["tstate", "version"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .band (.var "version") (.binop .sub (.binop .shl (.int 1) (.int 8)) (.int 1))) (.int 0))])) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "set_version_raw" [(.unop .addr (.field (.field (.var "interp") "ceval") "instrumentation_version")), (.var "version")])) (.exprStmt (.call "set_version_raw" [(.unop .addr (.field (.var "tstate") "eval_breaker")), (.var "version")]))))) }

def c_Python_instrumentation_c_set_global_version_L1051_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_version : CVal),
    (callCFuncHeap c_Python_instrumentation_c_set_global_version_L1051_fn [(CVal.ptr o_tstate), a_version] h).fields = ((defaultCEnv "set_version_raw" [(evalUnOp .addr ((defaultCEnv "set_version_raw" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "instrumentation_version")), a_version] h).2.fields o_tstate "eval_breaker")), a_version] (defaultCEnv "set_version_raw" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "instrumentation_version")), a_version] h).2).2).fields ∧
    (callCFuncHeap c_Python_instrumentation_c_set_global_version_L1051_fn [(CVal.ptr o_tstate), a_version] h).exc = ((defaultCEnv "set_version_raw" [(evalUnOp .addr ((defaultCEnv "set_version_raw" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "instrumentation_version")), a_version] h).2.fields o_tstate "eval_breaker")), a_version] (defaultCEnv "set_version_raw" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "instrumentation_version")), a_version] h).2).2).exc

theorem c_Python_instrumentation_c_set_global_version_L1051_thm : c_Python_instrumentation_c_set_global_version_L1051_spec := by unfold c_Python_instrumentation_c_set_global_version_L1051_spec c_Python_instrumentation_c_set_global_version_L1051_fn; c_wp_ext

/-- Mirror of `Python/instrumentation.c:1081-1088` (`instrumentation_cross_checks`). -/
def c_Python_instrumentation_c_instrumentation_cross_checks_L1081_fn : CFunc :=
  { name := "instrumentation_cross_checks"
    pyFile := "Python/instrumentation.c"
    lineStart := 1081
    lineEnd := 1088
    params := ["interp", "code"]
    body := (.seq (.callAssign "expected" "local_union" [(.field (.var "interp") "monitors"), (.field (.field (.var "code") "_co_monitoring") "local_monitors")]) (.ret (.call "monitors_equals" [(.field (.field (.var "code") "_co_monitoring") "active_monitors"), (.var "expected")]))) }

def c_Python_instrumentation_c_instrumentation_cross_checks_L1081_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (o_code : Nat),
    callCFuncRet c_Python_instrumentation_c_instrumentation_cross_checks_L1081_fn [(CVal.ptr o_interp), (CVal.ptr o_code)] h = (defaultCEnv "monitors_equals" [(fieldVal (defaultCEnv "local_union" [(h.fields o_interp "monitors"), (fieldVal h (h.fields o_code "_co_monitoring") "local_monitors")] h).2 ((defaultCEnv "local_union" [(h.fields o_interp "monitors"), (fieldVal h (h.fields o_code "_co_monitoring") "local_monitors")] h).2.fields o_code "_co_monitoring") "active_monitors"), (defaultCEnv "local_union" [(h.fields o_interp "monitors"), (fieldVal h (h.fields o_code "_co_monitoring") "local_monitors")] h).1] (defaultCEnv "local_union" [(h.fields o_interp "monitors"), (fieldVal h (h.fields o_code "_co_monitoring") "local_monitors")] h).2).1

theorem c_Python_instrumentation_c_instrumentation_cross_checks_L1081_thm : c_Python_instrumentation_c_instrumentation_cross_checks_L1081_spec := by unfold c_Python_instrumentation_c_instrumentation_cross_checks_L1081_spec c_Python_instrumentation_c_instrumentation_cross_checks_L1081_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-unmark-waiter-L600"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_unmark_waiter"]
    statement := "_queue_unmark_waiter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:600-611"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_unmark_waiter_L600_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-is-full-L708"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_is_full"]
    statement := "_queue_is_full satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:708-723"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_is_full_L708_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_is_full_L708_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-next-id-L873"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_next_id"]
    statement := "_queues_next_id satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:873-882"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_next_id_L873_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_next_id_L873_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-remove-L959"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_remove"]
    statement := "_queues_remove satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:959-974"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_remove_L959_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_remove_L959_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-set-external-queue-type-L1278"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["set_external_queue_type"]
    statement := "set_external_queue_type satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1278-1293"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_spec
    thm := some ``c_Modules__interpqueuesmodule_c_set_external_queue_type_L1278_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-get-external-queue-type-L1296"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["get_external_queue_type"]
    statement := "get_external_queue_type satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1296-1310"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_spec
    thm := some ``c_Modules__interpqueuesmodule_c_get_external_queue_type_L1296_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-clear-interpreter-L1464"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["clear_interpreter"]
    statement := "clear_interpreter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1464-1473"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_spec
    thm := some ``c_Modules__interpqueuesmodule_c_clear_interpreter_L1464_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-destroy-impl-L1562"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_destroy_impl"]
    statement := "_interpqueues_destroy_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1562-1570"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_destroy_impl_L1562_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-get-impl-L1664"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_get_impl"]
    statement := "_interpqueues_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1664-1681"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_get_impl_L1664_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-bind-impl-L1693"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_bind_impl"]
    statement := "_interpqueues_bind_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1693-1706"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_bind_impl_L1693_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-release-impl-L1718"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_release_impl"]
    statement := "_interpqueues_release_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1718-1732"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_release_impl_L1718_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-get-maxsize-impl-L1742"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_get_maxsize_impl"]
    statement := "_interpqueues_get_maxsize_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1742-1751"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_get_maxsize_impl_L1742_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-is-full-impl-L1782"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_is_full_impl"]
    statement := "_interpqueues_is_full_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1782-1794"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_is_full_impl_L1782_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-get-count-impl-L1804"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_get_count_impl"]
    statement := "_interpqueues_get_count_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1804-1814"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_get_count_impl_L1804_thm },
  { id := "c-wp-Python-Python-ast-c-get-ast-state-L21"
    pyFile := "Python/Python-ast.c"
    pyFns := ["get_ast_state"]
    statement := "get_ast_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-ast.c:21-30"
    status := .proven
    prop := ``c_Python_Python_ast_c_get_ast_state_L21_spec
    thm := some ``c_Python_Python_ast_c_get_ast_state_L21_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-int-L6074"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_int"]
    statement := "obj2ast_int satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/Python-ast.c:6074-6087"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_int_L6074_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_int_L6074_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-expr-context-L10064"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_expr_context"]
    statement := "ast2obj_expr_context satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/Python-ast.c:10064-10075"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_expr_context_L10064_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_expr_context_L10064_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-boolop-L10076"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_boolop"]
    statement := "ast2obj_boolop satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/Python-ast.c:10076-10085"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_boolop_L10076_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_boolop_L10076_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-unaryop-L10118"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_unaryop"]
    statement := "ast2obj_unaryop satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/Python-ast.c:10118-10131"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_unaryop_L10118_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_unaryop_L10118_thm },
  { id := "c-wp-Python-Python-ast-c-ast-is-abstract-L17997"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast_is_abstract"]
    statement := "ast_is_abstract satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/Python-ast.c:17997-18010"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast_is_abstract_L17997_spec
    thm := some ``c_Python_Python_ast_c_ast_is_abstract_L17997_thm },
  { id := "c-wp-Python-instrumentation-c-call-instrumentation-vector-protected-L1299"
    pyFile := "Python/instrumentation.c"
    pyFns := ["call_instrumentation_vector_protected"]
    statement := "call_instrumentation_vector_protected satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:1299-1313"
    status := .proven
    prop := ``c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_spec
    thm := some ``c_Python_instrumentation_c_call_instrumentation_vector_protected_L1299_thm },
  { id := "c-wp-Python-instrumentation-c-check-tool-L2032"
    pyFile := "Python/instrumentation.c"
    pyFns := ["check_tool"]
    statement := "check_tool satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2032-2041"
    status := .proven
    prop := ``c_Python_instrumentation_c_check_tool_L2032_spec
    thm := some ``c_Python_instrumentation_c_check_tool_L2032_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-clear-tool-id-impl-L2222"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_clear_tool_id_impl"]
    statement := "monitoring_clear_tool_id_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:2222-2238"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_spec
    thm := some ``c_Python_instrumentation_c_monitoring_clear_tool_id_impl_L2222_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-free-tool-id-impl-L2249"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_free_tool_id_impl"]
    statement := "monitoring_free_tool_id_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:2249-2265"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_spec
    thm := some ``c_Python_instrumentation_c_monitoring_free_tool_id_impl_L2249_thm },
  { id := "c-wp-Python-instrumentation-c-exception-event-teardown-L2847"
    pyFile := "Python/instrumentation.c"
    pyFns := ["exception_event_teardown"]
    statement := "exception_event_teardown satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2847-2856"
    status := .proven
    prop := ``c_Python_instrumentation_c_exception_event_teardown_L2847_spec
    thm := some ``c_Python_instrumentation_c_exception_event_teardown_L2847_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireStopIterationEvent-L2943"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireStopIterationEvent"]
    statement := "_PyMonitoring_FireStopIterationEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2943-2957"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireStopIterationEvent_L2943_thm },
  { id := "c-wp-Python-instrumentation-c-make-branch-handler-L3053"
    pyFile := "Python/instrumentation.c"
    pyFns := ["make_branch_handler"]
    statement := "make_branch_handler satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:3053-3065"
    status := .proven
    prop := ``c_Python_instrumentation_c_make_branch_handler_L3053_spec
    thm := some ``c_Python_instrumentation_c_make_branch_handler_L3053_thm },
  { id := "c-wp-Objects-descrobject-c-getset-get-L184"
    pyFile := "Objects/descrobject.c"
    pyFns := ["getset_get"]
    statement := "getset_get satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:184-201"
    status := .proven
    prop := ``c_Objects_descrobject_c_getset_get_L184_spec
    thm := some ``c_Objects_descrobject_c_getset_get_L184_thm },
  { id := "c-wp-Python-instrumentation-c-set-original-opcode-L346"
    pyFile := "Python/instrumentation.c"
    pyFns := ["set_original_opcode"]
    statement := "set_original_opcode satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/instrumentation.c:346-349"
    status := .proven
    prop := ``c_Python_instrumentation_c_set_original_opcode_L346_spec
    thm := some ``c_Python_instrumentation_c_set_original_opcode_L346_thm },
  { id := "c-wp-Python-instrumentation-c-instrument-line-L784"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrument_line"]
    statement := "instrument_line satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:784-794"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrument_line_L784_spec
    thm := some ``c_Python_instrumentation_c_instrument_line_L784_thm },
  { id := "c-wp-Python-instrumentation-c-tools-is-subset-for-event-L853"
    pyFile := "Python/instrumentation.c"
    pyFns := ["tools_is_subset_for_event"]
    statement := "tools_is_subset_for_event satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:853-858"
    status := .proven
    prop := ``c_Python_instrumentation_c_tools_is_subset_for_event_L853_spec
    thm := some ``c_Python_instrumentation_c_tools_is_subset_for_event_L853_thm },
  { id := "c-wp-Python-instrumentation-c-add-tools-L895"
    pyFile := "Python/instrumentation.c"
    pyFns := ["add_tools"]
    statement := "add_tools satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:895-913"
    status := .proven
    prop := ``c_Python_instrumentation_c_add_tools_L895_spec
    thm := some ``c_Python_instrumentation_c_add_tools_L895_thm },
  { id := "c-wp-Python-instrumentation-c-remove-per-instruction-tools-L952"
    pyFile := "Python/instrumentation.c"
    pyFns := ["remove_per_instruction_tools"]
    statement := "remove_per_instruction_tools satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:952-973"
    status := .proven
    prop := ``c_Python_instrumentation_c_remove_per_instruction_tools_L952_spec
    thm := some ``c_Python_instrumentation_c_remove_per_instruction_tools_L952_thm },
  { id := "c-wp-Python-instrumentation-c-set-global-version-L1051"
    pyFile := "Python/instrumentation.c"
    pyFns := ["set_global_version"]
    statement := "set_global_version satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/instrumentation.c:1051-1070"
    status := .proven
    prop := ``c_Python_instrumentation_c_set_global_version_L1051_spec
    thm := some ``c_Python_instrumentation_c_set_global_version_L1051_thm },
  { id := "c-wp-Python-instrumentation-c-instrumentation-cross-checks-L1081"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrumentation_cross_checks"]
    statement := "instrumentation_cross_checks satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1081-1088"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrumentation_cross_checks_L1081_spec
    thm := some ``c_Python_instrumentation_c_instrumentation_cross_checks_L1081_thm }
]

end PyLean.CWP.CWave20e
