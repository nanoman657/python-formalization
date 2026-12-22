import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpqueuesmodule.c:1422-1439` (`_globals_init`). -/
def c_Modules__interpqueuesmodule_c__globals_init_L1422_fn : CFunc :=
  { name := "_globals_init"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1422
    lineEnd := 1439
    params := []
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "_globals") "module_count") (.int 0))])) (.seq (.assignField (.var "_globals") "module_count" (.binop .add (.field (.var "_globals") "module_count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 1)) (.seq (.callAssign "mutex" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "mutex") (.int 0)) (.seq (.assignField (.var "_globals") "module_count" (.binop .sub (.field (.var "_globals") "module_count") (.int 1))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.ret (.unop .neg (.int 11))))) .nop) (.exprStmt (.call "_queues_init" [(.unop .addr (.field (.var "_globals") "queues")), (.var "mutex")])))) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c__globals_init_L1422_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__globals_init_L1422_fn [] h = (evalUnOp .neg (CVal.int 11))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__globals_init_L1422_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .add (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__globals_init_L1422_fn [] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__globals_init_L1422_thm : c_Modules__interpqueuesmodule_c__globals_init_L1422_spec := by unfold c_Modules__interpqueuesmodule_c__globals_init_L1422_spec c_Modules__interpqueuesmodule_c__globals_init_L1422_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1442-1454` (`_globals_fini`). -/
def c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn : CFunc :=
  { name := "_globals_fini"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1442
    lineEnd := 1454
    params := []
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "_globals") "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "_globals") "module_count") (.int 0))])) (.seq (.assignField (.var "_globals") "module_count" (.binop .sub (.field (.var "_globals") "module_count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.var "_globals") "module_count") (.int 0)) (.seq (.exprStmt (.call "_queues_fini" [(.unop .addr (.field (.var "_globals") "queues")), (.unop .addr (.var "mutex"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mutex") (.int 0))])) (.exprStmt (.call "PyThread_free_lock" [(.var "mutex")])))) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "_globals") "mutex"))])))))) }

def c_Modules__interpqueuesmodule_c__globals_fini_L1442_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "_queues_fini" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "queues")), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); let s_3 := defaultCEnv "PyThread_free_lock" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_3.2 CVal.null "mutex"))] s_3.2; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn [] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn [] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "mutex"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "mutex"))] (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "module_count" (evalBinOp .sub (fieldVal s_1.2 CVal.null "module_count") (CVal.int 1))) CVal.null "module_count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn [] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn [] h).exc = (s_2.2).exc)))

theorem c_Modules__interpqueuesmodule_c__globals_fini_L1442_thm : c_Modules__interpqueuesmodule_c__globals_fini_L1442_spec := by unfold c_Modules__interpqueuesmodule_c__globals_fini_L1442_spec c_Modules__interpqueuesmodule_c__globals_fini_L1442_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1581-1611` (`_interpqueues_list_all_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn (fuel : Nat) : CFunc :=
  { name := "_interpqueues_list_all_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1581
    lineEnd := 1611
    params := ["module"]
    body := (.seq (.assignLocal "count" (.int 0)) (.seq (.callAssign "qids" "_queues_list_all" [(.unop .addr (.field (.var "_globals") "queues")), (.unop .addr (.var "count"))]) (.seq (.ifElse (.binop .eq (.var "qids") (.int 0)) (.seq (.ifElse (.binop .and (.unop .not (.call "PyErr_Occurred" [])) (.binop .eq (.var "count") (.int 0))) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "ids" "PyList_New" [(.var "count")]) (.seq (.ifElse (.binop .eq (.var "ids") (.int 0)) .nop .nop) (.seq (.assignLocal "cur" (.var "qids")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.callAssign "item" "Py_BuildValue" [(.str "Lii"), (.field (.var "cur") "id"), (.field (.field (.var "cur") "defaults") "unboundop"), (.field (.field (.var "cur") "defaults") "fallback")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "ids")), (.int 0)])) .nop) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "ids"), (.var "i"), (.var "item")])))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "qids")])) (.ret (.var "ids")))))))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "_queues_list_all" [(evalUnOp .addr (fieldVal h CVal.null "queues")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn (fuel + 2)) [a_module] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_queues_list_all" [(evalUnOp .addr (fieldVal h CVal.null "queues")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn (fuel + 2)) [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_queues_list_all" [(evalUnOp .addr (fieldVal h CVal.null "queues")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn (fuel + 2)) [a_module] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_queues_list_all" [(evalUnOp .addr (fieldVal h CVal.null "queues")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn (fuel + 2)) [a_module] h = s_2.1)))

theorem c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_thm : c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_spec c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1761-1772` (`_interpqueues_get_queue_defaults_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_fn : CFunc :=
  { name := "_interpqueues_get_queue_defaults_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1761
    lineEnd := 1772
    params := ["module", "qid"]
    body := (.seq (.assignLocal "defaults" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "err" "queue_get_defaults" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "defaults"))]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "Py_BuildValue" [(.str "ii"), (.field (.var "defaults") "unboundop"), (.field (.var "defaults") "fallback")]) (.ret (.var "res")))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal),
    (let s_1 := defaultCEnv "queue_get_defaults" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "handle_queue_error" [s_1.1, a_module, a_qid] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_fn [a_module, a_qid] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "queue_get_defaults" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] h; let s_2 := defaultCEnv "handle_queue_error" [s_1.1, a_module, a_qid] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "ii"), (fieldVal s_2.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "unboundop"), (fieldVal s_2.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "fallback")] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_fn [a_module, a_qid] h = s_3.1)))

theorem c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_thm : c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_spec c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2273-2298` (`_PyFrame_GetLocals`). -/
def c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn : CFunc :=
  { name := "_PyFrame_GetLocals"
    pyFile := "Objects/frameobject.c"
    lineStart := 2273
    lineEnd := 2298
    params := ["frame"]
    body := (.seq (.callAssign "co" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.ifElse (.binop .and (.unop .not (.binop .band (.field (.var "co") "co_flags") (.int 1))) (.unop .not (.call "_PyFrame_HasHiddenLocals" [(.var "frame")]))) (.seq (.ifElse (.binop .eq (.field (.var "frame") "f_locals") (.int 0)) (.seq (.assignField (.var "frame") "f_locals" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "frame") "f_locals") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "frame") "f_locals")]))) .nop) (.seq (.callAssign "f" "_PyFrame_GetFrameObject" [(.var "frame")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyFrameLocalsProxy_New" [(.var "f")])))))) }

def c_Objects_frameobject_c__PyFrame_GetLocals_L2273_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (s_2.2.fields o_frame "f_locals") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_3.2.setField o_frame "f_locals" s_3.1).fields o_frame "f_locals") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn [(CVal.ptr o_frame)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [((s_3.2.setField o_frame "f_locals" s_3.1).fields o_frame "f_locals")] (s_3.2.setField o_frame "f_locals" s_3.1); (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (s_2.2.fields o_frame "f_locals") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_3.2.setField o_frame "f_locals" s_3.1).fields o_frame "f_locals") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn [(CVal.ptr o_frame)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(s_2.2.fields o_frame "f_locals")] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (s_2.2.fields o_frame "f_locals") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn [(CVal.ptr o_frame)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetFrameObject" [(CVal.ptr o_frame)] s_2.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn [(CVal.ptr o_frame)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_HasHiddenLocals" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetFrameObject" [(CVal.ptr o_frame)] s_2.2; let s_4 := defaultCEnv "_PyFrameLocalsProxy_New" [s_3.1] s_3.2; (((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 s_1.1 "co_flags") (CVal.int 1))) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn [(CVal.ptr o_frame)] h = s_4.1)))

theorem c_Objects_frameobject_c__PyFrame_GetLocals_L2273_thm : c_Objects_frameobject_c__PyFrame_GetLocals_L2273_spec := by unfold c_Objects_frameobject_c__PyFrame_GetLocals_L2273_spec c_Objects_frameobject_c__PyFrame_GetLocals_L2273_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:277-297` (`add_exctype`). -/
def c_Modules__interpqueuesmodule_c_add_exctype_L277_fn : CFunc :=
  { name := "add_exctype"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 277
    lineEnd := 297
    params := ["mod", "p_state_field", "qualname", "doc", "base"]
    body := (.seq (.callAssign "dot" "strrchr" [(.var "qualname"), (.int 46)]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "dot") (.int 0))])) (.seq (.assignLocal "name" (.binop .add (.var "dot") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.unop .deref (.var "p_state_field")) (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyObject_HasAttrStringWithError" [(.var "mod"), (.var "name")]))])) (.seq (.callAssign "exctype" "PyErr_NewExceptionWithDoc" [(.var "qualname"), (.var "doc"), (.var "base"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "exctype") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddType" [(.var "mod"), (.var "exctype")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exctype")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "exctype")) (.ret (.int 0))))))))))) }

def c_Modules__interpqueuesmodule_c_add_exctype_L277_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_p_state_field : CVal) (a_qualname : CVal) (a_doc : CVal) (a_base : CVal),
    (let s_1 := defaultCEnv "strrchr" [a_qualname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "PyErr_NewExceptionWithDoc" [a_qualname, a_doc, a_base, (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_add_exctype_L277_fn [a_mod, a_p_state_field, a_qualname, a_doc, a_base] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_qualname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "PyErr_NewExceptionWithDoc" [a_qualname, a_doc, a_base, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyModule_AddType" [a_mod, s_3.1] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_add_exctype_L277_fn [a_mod, a_p_state_field, a_qualname, a_doc, a_base] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_qualname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyObject_HasAttrStringWithError" [a_mod, (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "PyErr_NewExceptionWithDoc" [a_qualname, a_doc, a_base, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyModule_AddType" [a_mod, s_3.1] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_add_exctype_L277_fn [a_mod, a_p_state_field, a_qualname, a_doc, a_base] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c_add_exctype_L277_thm : c_Modules__interpqueuesmodule_c_add_exctype_L277_spec := by unfold c_Modules__interpqueuesmodule_c_add_exctype_L277_spec c_Modules__interpqueuesmodule_c_add_exctype_L277_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:300-320` (`add_QueueError`). -/
def c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn : CFunc :=
  { name := "add_QueueError"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 300
    lineEnd := 320
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "QueueError") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "add_exctype" [(.var "mod"), (.unop .addr (.field (.var "state") "QueueError")), (.str "concurrent.interpreters.QueueError"), (.str "Indicates that a queue-related error happened."), (.var "PyExc_RuntimeError")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "QueueNotFoundError") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "add_exctype" [(.var "mod"), (.unop .addr (.field (.var "state") "QueueNotFoundError")), (.str "concurrent.interpreters.QueueNotFoundError"), (.int 0), (.field (.var "state") "QueueError")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "state") "QueueEmpty" (.int 0)) (.seq (.assignField (.var "state") "QueueFull" (.int 0)) (.ret (.int 0))))))))) }

def c_Modules__interpqueuesmodule_c_add_QueueError_L300_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "add_exctype" [a_mod, (evalUnOp .addr (fieldVal s_1.2 s_1.1 "QueueError")), (CVal.str "concurrent.interpreters.QueueError"), (CVal.str "Indicates that a queue-related error happened."), CVal.null] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "add_exctype" [a_mod, (evalUnOp .addr (fieldVal s_1.2 s_1.1 "QueueError")), (CVal.str "concurrent.interpreters.QueueError"), (CVal.str "Indicates that a queue-related error happened."), CVal.null] s_1.2; let s_3 := defaultCEnv "add_exctype" [a_mod, (evalUnOp .addr (fieldVal s_2.2 s_1.1 "QueueNotFoundError")), (CVal.str "concurrent.interpreters.QueueNotFoundError"), (CVal.int 0), (fieldVal s_2.2 s_1.1 "QueueError")] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "add_exctype" [a_mod, (evalUnOp .addr (fieldVal s_1.2 s_1.1 "QueueError")), (CVal.str "concurrent.interpreters.QueueError"), (CVal.str "Indicates that a queue-related error happened."), CVal.null] s_1.2; let s_3 := defaultCEnv "add_exctype" [a_mod, (evalUnOp .addr (fieldVal s_2.2 s_1.1 "QueueNotFoundError")), (CVal.str "concurrent.interpreters.QueueNotFoundError"), (CVal.int 0), (fieldVal s_2.2 s_1.1 "QueueError")] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn [a_mod] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c_add_QueueError_L300_thm : c_Modules__interpqueuesmodule_c_add_QueueError_L300_spec := by unfold c_Modules__interpqueuesmodule_c_add_QueueError_L300_spec c_Modules__interpqueuesmodule_c_add_QueueError_L300_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:470-477` (`_queueitem_free_all`). -/
def c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn (fuel : Nat) : CFunc :=
  { name := "_queueitem_free_all"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 470
    lineEnd := 477
    params := ["item"]
    body := (.whileLoop fuel (.binop .ne (.var "item") (.int 0)) (.seq (.assignLocal "last" (.var "item")) (.seq (.assignLocal "item" (.field (.var "item") "next")) (.exprStmt (.call "_queueitem_free" [(.var "last")]))))) }

def c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_item : Nat),
    (((evalBinOp .ne (CVal.ptr o_item) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn (fuel + 2)) [(CVal.ptr o_item)] h) = h)) ∧
    (let s_1 := defaultCEnv "_queueitem_free" [(CVal.ptr o_item)] h; (((evalBinOp .ne (CVal.ptr o_item) (CVal.int 0))).truthy = true → ((evalBinOp .ne (h.fields o_item "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn (fuel + 2)) [(CVal.ptr o_item)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn (fuel + 2)) [(CVal.ptr o_item)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_thm : c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_spec c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:491-516` (`_queueitem_clear_interpreter`). -/
def c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn : CFunc :=
  { name := "_queueitem_clear_interpreter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 491
    lineEnd := 516
    params := ["item"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "item") "interpid") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "item") "data") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "item") "unboundop") (.int 1))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "item") "data") "interpid") (.field (.var "item") "interpid"))])) (.switch (.field (.var "item") "unboundop") [(1, (.ret (.int 1))), (2, (.ret (.int 0)))] (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "not reachable")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn [(CVal.ptr o_item)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (h.fields o_item "unboundop") = CVal.int 1 → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn [(CVal.ptr o_item)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (h.fields o_item "unboundop") = CVal.int 2 → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn [(CVal.ptr o_item)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_item "data") (CVal.int 0))).truthy = false → (∀ k ∈ [1, 2], (h.fields o_item "unboundop") ≠ CVal.int k) → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn [(CVal.ptr o_item)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_thm : c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_spec c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:789-804` (`_queuerefs_find`). -/
def c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel : Nat) : CFunc :=
  { name := "_queuerefs_find"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 789
    lineEnd := 804
    params := ["first", "qid", "pprev"]
    body := (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "ref" (.var "first")) (.seq (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "ref") "qid") (.var "qid")) .nop .nop) (.seq (.assignLocal "prev" (.var "ref")) (.assignLocal "ref" (.field (.var "ref") "next"))))) (.seq (.ifElse (.binop .ne (.var "pprev") (.int 0)) (.exprStmt (.var "prev")) .nop) (.ret (.var "ref")))))) }

def c_Modules__interpqueuesmodule_c__queuerefs_find_L789_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_first : Nat) (a_qid : CVal) (a_pprev : CVal),
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "qid") a_qid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "qid") a_qid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "qid") a_qid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "qid") a_qid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn (fuel + 2)) [(CVal.ptr o_first), a_qid, a_pprev] h = (h.fields o_first "next")))

theorem c_Modules__interpqueuesmodule_c__queuerefs_find_L789_thm : c_Modules__interpqueuesmodule_c__queuerefs_find_L789_spec := by unfold c_Modules__interpqueuesmodule_c__queuerefs_find_L789_spec c_Modules__interpqueuesmodule_c__queuerefs_find_L789_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:209-225` (`PyMapping_GetOptionalItem`). -/
def c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn : CFunc :=
  { name := "PyMapping_GetOptionalItem"
    pyFile := "Objects/abstract.c"
    lineStart := 209
    lineEnd := 225
    params := ["obj", "key", "result"]
    body := (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ret (.call "PyDict_GetItemRef" [(.var "obj"), (.var "key"), (.var "result")])) .nop) (.seq (.exprStmt (.call "PyObject_GetItem" [(.var "obj"), (.var "key")])) (.seq (.ifElse (.unop .deref (.var "result")) (.ret (.int 1)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyError")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0)))))))) }

def c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [a_obj, a_key, a_result] s_2.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn [a_obj, a_key, a_result] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalUnOp .deref a_result)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn [a_obj, a_key, a_result] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetItem" [a_obj, a_key] s_2.2; let s_4 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_3.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalUnOp .deref a_result)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn [a_obj, a_key, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetItem" [a_obj, a_key] s_2.2; let s_4 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_3.2; (((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalUnOp .deref a_result)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((callCFuncHeap c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn [a_obj, a_key, a_result] h).exc = none ∧ callCFuncRet c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn [a_obj, a_key, a_result] h = (CVal.int 0))))

theorem c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_thm : c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_spec := by unfold c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_spec c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:410-434` (`PyObject_AsWriteBuffer`). -/
def c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn : CFunc :=
  { name := "PyObject_AsWriteBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 410
    lineEnd := 434
    params := ["obj", "buffer", "buffer_len"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "buffer") (.int 0))) (.binop .eq (.var "buffer_len") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "pb" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_as_buffer")) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "pb") (.int 0)) (.binop .eq (.field (.var "pb") "bf_getbuffer") (.int 0))) (.binop .ne (.call "indirect_call" [(.var "obj"), (.unop .addr (.var "view")), (.int 1)]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected a writable bytes-like object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.field (.var "view") "buf")) (.seq (.exprStmt (.field (.var "view") "len")) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.int 0)))))))) }

def c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_buffer : CVal) (a_buffer_len : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_buffer (CVal.int 0))) (evalBinOp .eq a_buffer_len (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn [a_obj, a_buffer, a_buffer_len] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, (evalUnOp .addr CVal.null), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_buffer (CVal.int 0))) (evalBinOp .eq a_buffer_len (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0))) (evalBinOp .ne s_2.1 (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn [a_obj, a_buffer, a_buffer_len] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn [a_obj, a_buffer, a_buffer_len] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, (evalUnOp .addr CVal.null), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_buffer (CVal.int 0))) (evalBinOp .eq a_buffer_len (CVal.int 0)))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0))) (evalBinOp .ne s_2.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn [a_obj, a_buffer, a_buffer_len] h = (CVal.int 0))))

theorem c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_thm : c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_spec := by unfold c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_spec c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:439-458` (`PyObject_GetBuffer`). -/
def c_Objects_abstract_c_PyObject_GetBuffer_L439_fn : CFunc :=
  { name := "PyObject_GetBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 439
    lineEnd := 458
    params := ["obj", "view", "flags"]
    body := (.seq (.ifElse (.binop .ne (.var "flags") (.int 0)) (.ifElse (.binop .or (.binop .eq (.var "flags") (.int 256)) (.binop .eq (.var "flags") (.int 512))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/abstract.c"), (.int 443)])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.assignLocal "pb" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_as_buffer")) (.seq (.ifElse (.binop .or (.binop .eq (.var "pb") (.int 0)) (.binop .eq (.field (.var "pb") "bf_getbuffer") (.int 0))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a bytes-like object is required, not '%.100s'"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "obj"), (.var "view"), (.var "flags")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res"))))))) }

def c_Objects_abstract_c_PyObject_GetBuffer_L439_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_view : CVal) (a_flags : CVal),
    (((evalBinOp .ne a_flags (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_flags (CVal.int 256)) (evalBinOp .eq a_flags (CVal.int 512)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .ne a_flags (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_flags (CVal.int 256)) (evalBinOp .eq a_flags (CVal.int 512)))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, a_view, a_flags] s_1.2; (((evalBinOp .ne a_flags (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_flags (CVal.int 256)) (evalBinOp .eq a_flags (CVal.int 512)))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .ne a_flags (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, a_view, a_flags] s_1.2; (((evalBinOp .ne a_flags (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_GetBuffer_L439_fn [a_obj, a_view, a_flags] h = s_2.1)))

theorem c_Objects_abstract_c_PyObject_GetBuffer_L439_thm : c_Objects_abstract_c_PyObject_GetBuffer_L439_spec := by unfold c_Objects_abstract_c_PyObject_GetBuffer_L439_spec c_Objects_abstract_c_PyObject_GetBuffer_L439_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:544-556` (`PyBuffer_GetPointer`). -/
def c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn (fuel : Nat) : CFunc :=
  { name := "PyBuffer_GetPointer"
    pyFile := "Objects/abstract.c"
    lineStart := 544
    lineEnd := 556
    params := ["view", "indices"]
    body := (.seq (.assignLocal "pointer" (.field (.var "view") "buf")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "view") "ndim")) (.seq (.seq (.assignLocal "pointer" (.binop .add (.var "pointer") (.binop .mul (.index (.field (.var "view") "strides") (.var "i")) (.index (.var "indices") (.var "i"))))) (.ifElse (.binop .and (.binop .ne (.field (.var "view") "suboffsets") (.int 0)) (.binop .ge (.index (.field (.var "view") "suboffsets") (.var "i")) (.int 0))) (.assignLocal "pointer" (.binop .add (.unop .deref (.var "pointer")) (.index (.field (.var "view") "suboffsets") (.var "i")))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "pointer")))) }

def c_Objects_abstract_c_PyBuffer_GetPointer_L544_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_view : Nat) (o_indices : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_view "ndim"))).truthy = false → (callCFuncRet (c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn (fuel + 2)) [(CVal.ptr o_view), (CVal.ptr o_indices)] h = (h.fields o_view "buf"))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_view "ndim"))).truthy = true → ((evalBinOp .and (evalBinOp .ne (h.fields o_view "suboffsets") (CVal.int 0)) (evalBinOp .ge (indexVal h (h.fields o_view "suboffsets") (CVal.int 0)) (CVal.int 0)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_view "ndim"))).truthy = false → (callCFuncRet (c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn (fuel + 2)) [(CVal.ptr o_view), (CVal.ptr o_indices)] h = (evalBinOp .add (evalUnOp .deref (evalBinOp .add (h.fields o_view "buf") (evalBinOp .mul (indexVal h (h.fields o_view "strides") (CVal.int 0)) (h.arr o_indices 0)))) (indexVal h (h.fields o_view "suboffsets") (CVal.int 0))))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_view "ndim"))).truthy = true → ((evalBinOp .and (evalBinOp .ne (h.fields o_view "suboffsets") (CVal.int 0)) (evalBinOp .ge (indexVal h (h.fields o_view "suboffsets") (CVal.int 0)) (CVal.int 0)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_view "ndim"))).truthy = false → (callCFuncRet (c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn (fuel + 2)) [(CVal.ptr o_view), (CVal.ptr o_indices)] h = (evalBinOp .add (h.fields o_view "buf") (evalBinOp .mul (indexVal h (h.fields o_view "strides") (CVal.int 0)) (h.arr o_indices 0)))))

theorem c_Objects_abstract_c_PyBuffer_GetPointer_L544_thm : c_Objects_abstract_c_PyBuffer_GetPointer_L544_spec := by unfold c_Objects_abstract_c_PyBuffer_GetPointer_L544_spec c_Objects_abstract_c_PyBuffer_GetPointer_L544_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1456-1463` (`PyNumber_Index`). -/
def c_Objects_abstract_c_PyNumber_Index_L1456_fn : CFunc :=
  { name := "PyNumber_Index"
    pyFile := "Objects/abstract.c"
    lineStart := 1456
    lineEnd := 1463
    params := ["item"]
    body := (.seq (.callAssign "result" "_PyNumber_Index" [(.var "item")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "result") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "result"), (.unop .addr (.var "PyLong_Type"))]))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_PyLong_Copy" [(.var "result")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "result")))) }

def c_Objects_abstract_c_PyNumber_Index_L1456_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal),
    (let s_1 := defaultCEnv "_PyNumber_Index" [a_item] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Index_L1456_fn [a_item] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyNumber_Index" [a_item] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyNumber_Index_L1456_fn [a_item] h = s_1.1)))

theorem c_Objects_abstract_c_PyNumber_Index_L1456_thm : c_Objects_abstract_c_PyNumber_Index_L1456_spec := by unfold c_Objects_abstract_c_PyNumber_Index_L1456_spec c_Objects_abstract_c_PyNumber_Index_L1456_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1690-1710` (`PySequence_Size`). -/
def c_Objects_abstract_c_PySequence_Size_L1690_fn : CFunc :=
  { name := "PySequence_Size"
    pyFile := "Objects/abstract.c"
    lineStart := 1690
    lineEnd := 1710
    params := ["s"]
    body := (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_length")) (.seq (.callAssign "len" "sq_length" [(.var "s")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "len")))) .nop) (.seq (.ifElse (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_mapping") (.field (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_mapping") "mp_length")) (.seq (.exprStmt (.call "type_error" [(.str "%.200s is not a sequence"), (.var "s")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "type_error" [(.str "object of type '%.200s' has no len()"), (.var "s")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Objects_abstract_c_PySequence_Size_L1690_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalBinOp .eq a_s (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Size_L1690_fn [a_s] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "sq_length" [a_s] s_1.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_length"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Size_L1690_fn [a_s] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_s] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_s] s_2.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_length"))).truthy = false → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "tp_as_mapping") (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_mapping") "mp_length"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Size_L1690_fn [a_s] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_s] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_s] s_2.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_length"))).truthy = false → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "tp_as_mapping") (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_mapping") "mp_length"))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Size_L1690_fn [a_s] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_abstract_c_PySequence_Size_L1690_thm : c_Objects_abstract_c_PySequence_Size_L1690_spec := by unfold c_Objects_abstract_c_PySequence_Size_L1690_spec c_Objects_abstract_c_PySequence_Size_L1690_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1721-1744` (`PySequence_Concat`). -/
def c_Objects_abstract_c_PySequence_Concat_L1721_fn : CFunc :=
  { name := "PySequence_Concat"
    pyFile := "Objects/abstract.c"
    lineStart := 1721
    lineEnd := 1744
    params := ["s", "o"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "s") (.int 0)) (.binop .eq (.var "o") (.int 0))) (.ret (.call "null_error" [])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_concat")) (.seq (.callAssign "res" "sq_concat" [(.var "s"), (.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .and (.call "PySequence_Check" [(.var "s")]) (.call "PySequence_Check" [(.var "o")])) (.seq (.callAssign "result" "binary_op1" [(.var "s"), (.var "o"), (.opaque "OffsetOfExpr" []), (.str "+")]) (.seq (.ifElse (.binop .ne (.var "result") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "result")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "result")])))) .nop) (.ret (.call "type_error" [(.str "'%.200s' object can't be concatenated"), (.var "s")])))))) }

def c_Objects_abstract_c_PySequence_Concat_L1721_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Concat_L1721_fn [a_s, a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "sq_concat" [a_s, a_o] s_1.2; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_concat"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Concat_L1721_fn [a_s, a_o] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "PySequence_Check" [a_s] s_1.2; let s_3 := defaultCEnv "PySequence_Check" [a_o] s_2.2; let s_4 := defaultCEnv "binary_op1" [a_s, a_o, (CVal.opaque "OffsetOfExpr" []), (CVal.str "+")] s_3.2; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_concat"))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = true → ((evalBinOp .ne s_4.1 (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Concat_L1721_fn [a_s, a_o] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "PySequence_Check" [a_s] s_1.2; let s_3 := defaultCEnv "PySequence_Check" [a_o] s_2.2; let s_4 := defaultCEnv "binary_op1" [a_s, a_o, (CVal.opaque "OffsetOfExpr" []), (CVal.str "+")] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_4.1] s_4.2; let s_6 := defaultCEnv "type_error" [(CVal.str "'%.200s' object can't be concatenated"), a_s] s_5.2; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_concat"))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = true → ((evalBinOp .ne s_4.1 (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Concat_L1721_fn [a_s, a_o] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "PySequence_Check" [a_s] s_1.2; let s_3 := defaultCEnv "PySequence_Check" [a_o] s_2.2; let s_4 := defaultCEnv "type_error" [(CVal.str "'%.200s' object can't be concatenated"), a_s] s_3.2; (((evalBinOp .or (evalBinOp .eq a_s (CVal.int 0)) (evalBinOp .eq a_o (CVal.int 0)))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_concat"))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Concat_L1721_fn [a_s, a_o] h = s_4.1)))

theorem c_Objects_abstract_c_PySequence_Concat_L1721_thm : c_Objects_abstract_c_PySequence_Concat_L1721_spec := by unfold c_Objects_abstract_c_PySequence_Concat_L1721_spec c_Objects_abstract_c_PySequence_Concat_L1721_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1747-1775` (`PySequence_Repeat`). -/
def c_Objects_abstract_c_PySequence_Repeat_L1747_fn : CFunc :=
  { name := "PySequence_Repeat"
    pyFile := "Objects/abstract.c"
    lineStart := 1747
    lineEnd := 1775
    params := ["o", "count"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.assignLocal "m" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_repeat")) (.seq (.callAssign "res" "sq_repeat" [(.var "o"), (.var "count")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.call "PySequence_Check" [(.var "o")]) (.seq (.callAssign "n" "PyLong_FromSsize_t" [(.var "count")]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "binary_op1" [(.var "o"), (.var "n"), (.opaque "OffsetOfExpr" []), (.str "*")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "n")])) (.seq (.ifElse (.binop .ne (.var "result") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.ret (.var "result")) .nop) (.exprStmt (.call "Py_DECREF" [(.var "result")]))))))) .nop) (.ret (.call "type_error" [(.str "'%.200s' object can't be repeated"), (.var "o")])))))) }

def c_Objects_abstract_c_PySequence_Repeat_L1747_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_count : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "sq_repeat" [a_o, a_count] s_1.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PySequence_Check" [a_o] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [a_count] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PySequence_Check" [a_o] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [a_count] s_2.2; let s_4 := defaultCEnv "binary_op1" [a_o, s_3.1, (CVal.opaque "OffsetOfExpr" []), (CVal.str "*")] s_3.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PySequence_Check" [a_o] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [a_count] s_2.2; let s_4 := defaultCEnv "binary_op1" [a_o, s_3.1, (CVal.opaque "OffsetOfExpr" []), (CVal.str "*")] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [s_4.1] s_5.2; let s_7 := defaultCEnv "type_error" [(CVal.str "'%.200s' object can't be repeated"), a_o] s_6.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "PySequence_Check" [a_o] s_1.2; let s_3 := defaultCEnv "type_error" [(CVal.str "'%.200s' object can't be repeated"), a_o] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_sequence") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_sequence") "sq_repeat"))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Repeat_L1747_fn [a_o, a_count] h = s_3.1)))

theorem c_Objects_abstract_c_PySequence_Repeat_L1747_thm : c_Objects_abstract_c_PySequence_Repeat_L1747_spec := by unfold c_Objects_abstract_c_PySequence_Repeat_L1747_spec c_Objects_abstract_c_PySequence_Repeat_L1747_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1871-1890` (`PySequence_GetSlice`). -/
def c_Objects_abstract_c_PySequence_GetSlice_L1871_fn : CFunc :=
  { name := "PySequence_GetSlice"
    pyFile := "Objects/abstract.c"
    lineStart := 1871
    lineEnd := 1890
    params := ["s", "i1", "i2"]
    body := (.seq (.ifElse (.unop .not (.var "s")) (.ret (.call "null_error" [])) .nop) (.seq (.assignLocal "mp" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "mp") (.field (.var "mp") "mp_subscript")) (.seq (.callAssign "slice" "_PySlice_FromIndices" [(.var "i1"), (.var "i2")]) (.seq (.ifElse (.unop .not (.var "slice")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "mp_subscript" [(.var "s"), (.var "slice")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slice")])) (.ret (.var "res"))))))) .nop) (.ret (.call "type_error" [(.str "'%.200s' object is unsliceable"), (.var "s")]))))) }

def c_Objects_abstract_c_PySequence_GetSlice_L1871_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_i1 : CVal) (a_i2 : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalUnOp .not a_s)).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_GetSlice_L1871_fn [a_s, a_i1, a_i2] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; (((evalUnOp .not a_s)).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_GetSlice_L1871_fn [a_s, a_i1, a_i2] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; let s_3 := defaultCEnv "mp_subscript" [a_s, s_2.1] s_2.2; (((evalUnOp .not a_s)).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_GetSlice_L1871_fn [a_s, a_i1, a_i2] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "type_error" [(CVal.str "'%.200s' object is unsliceable"), a_s] s_1.2; (((evalUnOp .not a_s)).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_subscript"))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_GetSlice_L1871_fn [a_s, a_i1, a_i2] h = s_2.1)))

theorem c_Objects_abstract_c_PySequence_GetSlice_L1871_thm : c_Objects_abstract_c_PySequence_GetSlice_L1871_spec := by unfold c_Objects_abstract_c_PySequence_GetSlice_L1871_spec c_Objects_abstract_c_PySequence_GetSlice_L1871_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1959-1979` (`PySequence_SetSlice`). -/
def c_Objects_abstract_c_PySequence_SetSlice_L1959_fn : CFunc :=
  { name := "PySequence_SetSlice"
    pyFile := "Objects/abstract.c"
    lineStart := 1959
    lineEnd := 1979
    params := ["s", "i1", "i2", "o"]
    body := (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "mp" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "mp") (.field (.var "mp") "mp_ass_subscript")) (.seq (.callAssign "slice" "_PySlice_FromIndices" [(.var "i1"), (.var "i2")]) (.seq (.ifElse (.unop .not (.var "slice")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "mp_ass_subscript" [(.var "s"), (.var "slice"), (.var "o")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slice")])) (.ret (.var "res"))))))) .nop) (.seq (.exprStmt (.call "type_error" [(.str "'%.200s' object doesn't support slice assignment"), (.var "s")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_abstract_c_PySequence_SetSlice_L1959_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_i1 : CVal) (a_i2 : CVal) (a_o : CVal),
    (((evalBinOp .eq a_s (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_SetSlice_L1959_fn [a_s, a_i1, a_i2, a_o] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_SetSlice_L1959_fn [a_s, a_i1, a_i2, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; let s_3 := defaultCEnv "mp_ass_subscript" [a_s, s_2.1, a_o] s_2.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_SetSlice_L1959_fn [a_s, a_i1, a_i2, a_o] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_SetSlice_L1959_fn [a_s, a_i1, a_i2, a_o] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_abstract_c_PySequence_SetSlice_L1959_thm : c_Objects_abstract_c_PySequence_SetSlice_L1959_spec := by unfold c_Objects_abstract_c_PySequence_SetSlice_L1959_spec c_Objects_abstract_c_PySequence_SetSlice_L1959_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:1982-2002` (`PySequence_DelSlice`). -/
def c_Objects_abstract_c_PySequence_DelSlice_L1982_fn : CFunc :=
  { name := "PySequence_DelSlice"
    pyFile := "Objects/abstract.c"
    lineStart := 1982
    lineEnd := 2002
    params := ["s", "i1", "i2"]
    body := (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "mp" (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "mp") (.field (.var "mp") "mp_ass_subscript")) (.seq (.callAssign "slice" "_PySlice_FromIndices" [(.var "i1"), (.var "i2")]) (.seq (.ifElse (.unop .not (.var "slice")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "mp_ass_subscript" [(.var "s"), (.var "slice"), (.int 0)]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slice")])) (.ret (.var "res"))))))) .nop) (.seq (.exprStmt (.call "type_error" [(.str "'%.200s' object doesn't support slice deletion"), (.var "s")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_abstract_c_PySequence_DelSlice_L1982_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_i1 : CVal) (a_i2 : CVal),
    (((evalBinOp .eq a_s (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_DelSlice_L1982_fn [a_s, a_i1, a_i2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_DelSlice_L1982_fn [a_s, a_i1, a_i2] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; let s_2 := defaultCEnv "_PySlice_FromIndices" [a_i1, a_i2] s_1.2; let s_3 := defaultCEnv "mp_ass_subscript" [a_s, s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_DelSlice_L1982_fn [a_s, a_i1, a_i2] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_s] h; (((evalBinOp .eq a_s (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_1.2 s_1.1 "tp_as_mapping") (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_mapping") "mp_ass_subscript"))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_DelSlice_L1982_fn [a_s, a_i1, a_i2] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_abstract_c_PySequence_DelSlice_L1982_thm : c_Objects_abstract_c_PySequence_DelSlice_L1982_spec := by unfold c_Objects_abstract_c_PySequence_DelSlice_L1982_spec c_Objects_abstract_c_PySequence_DelSlice_L1982_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2104-2129` (`PySequence_Fast`). -/
def c_Objects_abstract_c_PySequence_Fast_L2104_fn : CFunc :=
  { name := "PySequence_Fast"
    pyFile := "Objects/abstract.c"
    lineStart := 2104
    lineEnd := 2129
    params := ["v", "m"]
    body := (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyList_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyTuple_Type"))])) (.ret (.call "_Py_NewRef" [(.var "v")])) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_TypeError")]) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.var "m")])) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "v" "PySequence_List" [(.var "it")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.var "v")))))))) }

def c_Objects_abstract_c_PySequence_Fast_L2104_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_m : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Fast_L2104_fn [a_v, a_m] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_v] s_2.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Fast_L2104_fn [a_v, a_m] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [a_v] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_4.1, CVal.null] s_4.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Fast_L2104_fn [a_v, a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [a_v] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_4.1, CVal.null] s_4.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Fast_L2104_fn [a_v, a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [a_v] s_2.2; let s_4 := defaultCEnv "PySequence_List" [s_3.1] s_3.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_Fast_L2104_fn [a_v, a_m] h = s_4.1)))

theorem c_Objects_abstract_c_PySequence_Fast_L2104_thm : c_Objects_abstract_c_PySequence_Fast_L2104_spec := by unfold c_Objects_abstract_c_PySequence_Fast_L2104_spec c_Objects_abstract_c_PySequence_Fast_L2104_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2433-2457` (`method_output_as_list`). -/
def c_Objects_abstract_c_method_output_as_list_L2433_fn : CFunc :=
  { name := "method_output_as_list"
    pyFile := "Objects/abstract.c"
    lineStart := 2433
    lineEnd := 2457
    params := ["o", "meth"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "meth_output" "PyObject_CallMethodNoArgs" [(.var "o"), (.var "meth")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "meth_output") (.int 0)) (.call "_Py_IS_TYPE_impl" [(.var "meth_output"), (.unop .addr (.var "PyList_Type"))])) (.ret (.var "meth_output")) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "meth_output")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_TypeError")]) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%T.%U() must return an iterable, not %T"), (.var "o"), (.var "meth"), (.var "meth_output")])) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "meth_output")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "meth_output")])) (.seq (.callAssign "result" "PySequence_List" [(.var "it")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "it")])) (.ret (.var "result")))))))))) }

def c_Objects_abstract_c_method_output_as_list_L2433_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_meth : CVal),
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [a_o, a_meth] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_method_output_as_list_L2433_fn [a_o, a_meth] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [a_o, a_meth] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_4.1, CVal.null] s_4.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = true → (callCFuncRet c_Objects_abstract_c_method_output_as_list_L2433_fn [a_o, a_meth] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [a_o, a_meth] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_4.1, CVal.null] s_4.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = false → (callCFuncRet c_Objects_abstract_c_method_output_as_list_L2433_fn [a_o, a_meth] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [a_o, a_meth] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetIter" [s_1.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "PySequence_List" [s_3.1] s_4.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_method_output_as_list_L2433_fn [a_o, a_meth] h = s_5.1)))

theorem c_Objects_abstract_c_method_output_as_list_L2433_thm : c_Objects_abstract_c_method_output_as_list_L2433_spec := by unfold c_Objects_abstract_c_method_output_as_list_L2433_spec c_Objects_abstract_c_method_output_as_list_L2433_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2460-2469` (`PyMapping_Keys`). -/
def c_Objects_abstract_c_PyMapping_Keys_L2460_fn : CFunc :=
  { name := "PyMapping_Keys"
    pyFile := "Objects/abstract.c"
    lineStart := 2460
    lineEnd := 2469
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ret (.call "PyDict_Keys" [(.var "o")])) .nop) (.ret (.call "method_output_as_list" [(.var "o"), (.unop .addr (.opaque "_Py_ID:keys" []))])))) }

def c_Objects_abstract_c_PyMapping_Keys_L2460_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Keys_L2460_fn [a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Keys" [a_o] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Keys_L2460_fn [a_o] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "method_output_as_list" [a_o, (evalUnOp .addr (CVal.opaque "_Py_ID:keys" []))] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_Keys_L2460_fn [a_o] h = s_3.1)))

theorem c_Objects_abstract_c_PyMapping_Keys_L2460_thm : c_Objects_abstract_c_PyMapping_Keys_L2460_spec := by unfold c_Objects_abstract_c_PyMapping_Keys_L2460_spec c_Objects_abstract_c_PyMapping_Keys_L2460_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2472-2481` (`PyMapping_Items`). -/
def c_Objects_abstract_c_PyMapping_Items_L2472_fn : CFunc :=
  { name := "PyMapping_Items"
    pyFile := "Objects/abstract.c"
    lineStart := 2472
    lineEnd := 2481
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ret (.call "PyDict_Items" [(.var "o")])) .nop) (.ret (.call "method_output_as_list" [(.var "o"), (.unop .addr (.opaque "_Py_ID:items" []))])))) }

def c_Objects_abstract_c_PyMapping_Items_L2472_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Items_L2472_fn [a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Items" [a_o] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Items_L2472_fn [a_o] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "method_output_as_list" [a_o, (evalUnOp .addr (CVal.opaque "_Py_ID:items" []))] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_Items_L2472_fn [a_o] h = s_3.1)))

theorem c_Objects_abstract_c_PyMapping_Items_L2472_thm : c_Objects_abstract_c_PyMapping_Items_L2472_spec := by unfold c_Objects_abstract_c_PyMapping_Items_L2472_spec c_Objects_abstract_c_PyMapping_Items_L2472_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2484-2493` (`PyMapping_Values`). -/
def c_Objects_abstract_c_PyMapping_Values_L2484_fn : CFunc :=
  { name := "PyMapping_Values"
    pyFile := "Objects/abstract.c"
    lineStart := 2484
    lineEnd := 2493
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "o"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ret (.call "PyDict_Values" [(.var "o")])) .nop) (.ret (.call "method_output_as_list" [(.var "o"), (.unop .addr (.opaque "_Py_ID:values" []))])))) }

def c_Objects_abstract_c_PyMapping_Values_L2484_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "null_error" [] h; (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Values_L2484_fn [a_o] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Values" [a_o] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyMapping_Values_L2484_fn [a_o] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_o, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "method_output_as_list" [a_o, (evalUnOp .addr (CVal.opaque "_Py_ID:values" []))] s_2.2; (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → ((evalBinOp .or s_1.1 s_2.1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PyMapping_Values_L2484_fn [a_o] h = s_3.1)))

theorem c_Objects_abstract_c_PyMapping_Values_L2484_thm : c_Objects_abstract_c_PyMapping_Values_L2484_spec := by unfold c_Objects_abstract_c_PyMapping_Values_L2484_spec c_Objects_abstract_c_PyMapping_Values_L2484_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:2745-2773` (`builtin_sorted`). -/
def c_Python_bltinmodule_c_builtin_sorted_L2745_fn : CFunc :=
  { name := "builtin_sorted"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2745
    lineEnd := 2773
    params := ["self", "args", "nargs", "kwnames"]
    body := (.seq (.ifElse (.unop .not (.call "_PyArg_UnpackStack" [(.var "args"), (.var "nargs"), (.str "sorted"), (.int 1), (.int 1), (.unop .addr (.var "seq"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "newlist" "PySequence_List" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "newlist") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "callable" "PyObject_GetAttr" [(.var "newlist"), (.unop .addr (.opaque "_Py_ID:sort" []))]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newlist")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "nargs") (.int 1))])) (.seq (.callAssign "v" "PyObject_Vectorcall" [(.var "callable"), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1)), (.var "kwnames")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "callable")])) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "newlist")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.var "newlist")))))))))))) }

def c_Python_bltinmodule_c_builtin_sorted_L2745_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "sorted"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_sorted_L2745_fn [a_self, a_args, a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "sorted"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySequence_List" [CVal.null] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_sorted_L2745_fn [a_self, a_args, a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "sorted"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySequence_List" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:sort" []))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_sorted_L2745_fn [a_self, a_args, a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "sorted"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySequence_List" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:sort" []))] s_2.2; let s_4 := defaultCEnv "PyObject_Vectorcall" [s_3.1, (evalBinOp .add a_args (CVal.int 1)), (evalBinOp .sub a_nargs (CVal.int 1)), a_kwnames] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_sorted_L2745_fn [a_self, a_args, a_nargs, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_UnpackStack" [a_args, a_nargs, (CVal.str "sorted"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySequence_List" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttr" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:sort" []))] s_2.2; let s_4 := defaultCEnv "PyObject_Vectorcall" [s_3.1, (evalBinOp .add a_args (CVal.int 1)), (evalBinOp .sub a_nargs (CVal.int 1)), a_kwnames] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_sorted_L2745_fn [a_self, a_args, a_nargs, a_kwnames] h = s_2.1)))

theorem c_Python_bltinmodule_c_builtin_sorted_L2745_thm : c_Python_bltinmodule_c_builtin_sorted_L2745_spec := by unfold c_Python_bltinmodule_c_builtin_sorted_L2745_spec c_Python_bltinmodule_c_builtin_sorted_L2745_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:2778-2810` (`builtin_vars`). -/
def c_Python_bltinmodule_c_builtin_vars_L2778_fn : CFunc :=
  { name := "builtin_vars"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2778
    lineEnd := 2810
    params := ["self", "args"]
    body := (.seq (.assignLocal "v" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "vars"), (.int 0), (.int 1), (.unop .addr (.var "v"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.callAssign "d" "_PyEval_GetFrameLocals" []) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "d" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.ifElse (.binop .eq (.var "d") (.int 0)) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.seq (.callAssign "d" "_PyEval_GetFrameLocals" []) (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])]))) .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "d")])))))) (.ifElse (.binop .eq (.call "PyObject_GetOptionalAttr" [(.var "v"), (.unop .addr (.opaque "_Py_ID:__dict__" [])), (.unop .addr (.var "d"))]) (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "vars() argument must have __dict__ attribute")])) .nop)) (.ret (.var "d"))))) }

def c_Python_bltinmodule_c_builtin_vars_L2778_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "vars"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_vars_L2778_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "vars"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetFrameLocals" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_vars_L2778_fn [a_self, a_args] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "vars"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyErr_Occurred" [s_3.1] s_4.2; let s_6 := defaultCEnv "_PyEval_GetFrameLocals" [] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_vars_L2778_fn [a_self, a_args] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "vars"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyErr_Occurred" [s_3.1] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_vars_L2778_fn [a_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "vars"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_vars_L2778_fn [a_self, a_args] h = s_4.1)))

theorem c_Python_bltinmodule_c_builtin_vars_L2778_thm : c_Python_bltinmodule_c_builtin_vars_L2778_spec := by unfold c_Python_bltinmodule_c_builtin_vars_L2778_spec c_Python_bltinmodule_c_builtin_vars_L2778_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:79-142` (`_Py_device_encoding`). -/
def c_Python_fileutils_c__Py_device_encoding_L79_fn : CFunc :=
  { name := "_Py_device_encoding"
    pyFile := "Python/fileutils.c"
    lineStart := 79
    lineEnd := 142
    params := ["fd"]
    body := (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "valid" "isatty" [(.var "fd")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.unop .not (.var "valid")) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.field (.field (.var "_PyRuntime") "preconfig") "utf8_mode") (.ret (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_utf_8" []))) .nop) (.ret (.call "_Py_GetLocaleEncodingObject" []))))) }

def c_Python_fileutils_c__Py_device_encoding_L79_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "isatty" [a_fd] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_device_encoding_L79_fn [a_fd] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "isatty" [a_fd] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_3.2 (fieldVal s_3.2 CVal.null "preconfig") "utf8_mode")).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_device_encoding_L79_fn [a_fd] h = (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_utf_8" []))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "isatty" [a_fd] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; let s_4 := defaultCEnv "_Py_GetLocaleEncodingObject" [] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_3.2 (fieldVal s_3.2 CVal.null "preconfig") "utf8_mode")).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_device_encoding_L79_fn [a_fd] h = s_4.1)))

theorem c_Python_fileutils_c__Py_device_encoding_L79_thm : c_Python_fileutils_c__Py_device_encoding_L79_spec := by unfold c_Python_fileutils_c__Py_device_encoding_L79_spec c_Python_fileutils_c__Py_device_encoding_L79_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:172-184` (`_Py_mbstowcs`). -/
def c_Python_fileutils_c__Py_mbstowcs_L172_fn (fuel : Nat) : CFunc :=
  { name := "_Py_mbstowcs"
    pyFile := "Python/fileutils.c"
    lineStart := 172
    lineEnd := 184
    params := ["dest", "src", "n"]
    body := (.seq (.callAssign "count" "mbstowcs" [(.var "dest"), (.var "src"), (.var "n")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "dest") (.int 0)) (.binop .ne (.var "count") (.var "DECODE_ERROR"))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignLocal "ch" (.index (.var "dest") (.var "i"))) (.ifElse (.unop .not (.call "is_valid_wide_char" [(.var "ch")])) (.ret (.var "DECODE_ERROR")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop) (.ret (.var "count")))) }

def c_Python_fileutils_c__Py_mbstowcs_L172_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_dest : Nat) (a_src : CVal) (a_n : CVal),
    (let s_1 := defaultCEnv "mbstowcs" [(CVal.ptr o_dest), a_src, a_n] h; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_dest) (CVal.int 0)) (evalBinOp .ne s_1.1 CVal.null))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_mbstowcs_L172_fn (fuel + 2)) [(CVal.ptr o_dest), a_src, a_n] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "mbstowcs" [(CVal.ptr o_dest), a_src, a_n] h; let s_2 := defaultCEnv "is_valid_wide_char" [(s_1.2.arr o_dest 0)] s_1.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_dest) (CVal.int 0)) (evalBinOp .ne s_1.1 CVal.null))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_fileutils_c__Py_mbstowcs_L172_fn (fuel + 2)) [(CVal.ptr o_dest), a_src, a_n] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "mbstowcs" [(CVal.ptr o_dest), a_src, a_n] h; let s_2 := defaultCEnv "is_valid_wide_char" [(s_1.2.arr o_dest 0)] s_1.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_dest) (CVal.int 0)) (evalBinOp .ne s_1.1 CVal.null))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_mbstowcs_L172_fn (fuel + 2)) [(CVal.ptr o_dest), a_src, a_n] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "mbstowcs" [(CVal.ptr o_dest), a_src, a_n] h; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_dest) (CVal.int 0)) (evalBinOp .ne s_1.1 CVal.null))).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_mbstowcs_L172_fn (fuel + 2)) [(CVal.ptr o_dest), a_src, a_n] h = s_1.1)))

theorem c_Python_fileutils_c__Py_mbstowcs_L172_thm : c_Python_fileutils_c__Py_mbstowcs_L172_spec := by unfold c_Python_fileutils_c__Py_mbstowcs_L172_spec c_Python_fileutils_c__Py_mbstowcs_L172_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:623-662` (`_Py_DecodeLocaleEx`). -/
def c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn : CFunc :=
  { name := "_Py_DecodeLocaleEx"
    pyFile := "Python/fileutils.c"
    lineStart := 623
    lineEnd := 662
    params := ["arg", "wstr", "wlen", "reason", "current_locale", "errors"]
    body := (.seq (.ifElse (.var "current_locale") (.ret (.call "decode_current_locale" [(.var "arg"), (.var "wstr"), (.var "wlen"), (.var "reason"), (.var "errors")])) .nop) (.seq (.assignLocal "use_utf8" (.binop .ge (.field (.field (.var "_PyRuntime") "preconfig") "utf8_mode") (.int 1))) (.seq (.ifElse (.var "use_utf8") (.ret (.call "_Py_DecodeUTF8Ex" [(.var "arg"), (.call "strlen" [(.var "arg")]), (.var "wstr"), (.var "wlen"), (.var "reason"), (.var "errors")])) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.unop .neg (.int 1))) (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.call "check_force_ascii" [])) .nop) (.seq (.ifElse (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.ret (.call "decode_ascii" [(.var "arg"), (.var "wstr"), (.var "wlen"), (.var "reason"), (.var "errors")])) .nop) (.ret (.call "decode_current_locale" [(.var "arg"), (.var "wstr"), (.var "wlen"), (.var "reason"), (.var "errors")]))))))) }

def c_Python_fileutils_c__Py_DecodeLocaleEx_L623_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_wstr : CVal) (a_wlen : CVal) (a_reason : CVal) (a_current_locale : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "decode_current_locale" [a_arg, a_wstr, a_wlen, a_reason, a_errors] h; ((a_current_locale).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "strlen" [a_arg] h; let s_2 := defaultCEnv "_Py_DecodeUTF8Ex" [a_arg, s_1.1, a_wstr, a_wlen, a_reason, a_errors] s_1.2; ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "check_force_ascii" [] h; let s_2 := defaultCEnv "decode_ascii" [a_arg, a_wstr, a_wlen, a_reason, a_errors] (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1); ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((fieldVal (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1) CVal.null "fileutils") "force_ascii")).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "check_force_ascii" [] h; let s_2 := defaultCEnv "decode_current_locale" [a_arg, a_wstr, a_wlen, a_reason, a_errors] (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1); ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((fieldVal (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h CVal.null "fileutils") "force_ascii" s_1.1) CVal.null "fileutils") "force_ascii")).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "decode_ascii" [a_arg, a_wstr, a_wlen, a_reason, a_errors] h; ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii")).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "decode_current_locale" [a_arg, a_wstr, a_wlen, a_reason, a_errors] h; ((a_current_locale).truthy = false → ((evalBinOp .ge (fieldVal h (fieldVal h CVal.null "preconfig") "utf8_mode") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii")).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn [a_arg, a_wstr, a_wlen, a_reason, a_current_locale, a_errors] h = s_1.1)))

theorem c_Python_fileutils_c__Py_DecodeLocaleEx_L623_thm : c_Python_fileutils_c__Py_DecodeLocaleEx_L623_spec := by unfold c_Python_fileutils_c__Py_DecodeLocaleEx_L623_spec c_Python_fileutils_c__Py_DecodeLocaleEx_L623_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2143-2176` (`_Py_wrealpath`). -/
def c_Python_fileutils_c__Py_wrealpath_L2143_fn : CFunc :=
  { name := "_Py_wrealpath"
    pyFile := "Python/fileutils.c"
    lineStart := 2143
    lineEnd := 2176
    params := ["path", "resolved_path", "resolved_path_len"]
    body := (.seq (.callAssign "cpath" "_Py_EncodeLocaleRaw" [(.var "path"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cpath") (.int 0)) (.seq (.exprStmt (.int 22)) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "realpath" [(.var "cpath"), (.int 0)]) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "cpath")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "wresolved_path" "Py_DecodeLocale" [(.var "res"), (.unop .addr (.var "r"))]) (.seq (.exprStmt (.call "free" [(.var "res")])) (.seq (.ifElse (.binop .eq (.var "wresolved_path") (.int 0)) (.seq (.exprStmt (.int 22)) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .le (.var "resolved_path_len") (.var "r")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wresolved_path")])) (.seq (.exprStmt (.int 22)) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "wcsncpy" [(.var "resolved_path"), (.var "wresolved_path"), (.var "resolved_path_len")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "wresolved_path")])) (.ret (.var "resolved_path"))))))))))))) }

def c_Python_fileutils_c__Py_wrealpath_L2143_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_resolved_path : CVal) (a_resolved_path_len : CVal),
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wrealpath_L2143_fn [a_path, a_resolved_path, a_resolved_path_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; let s_2 := defaultCEnv "realpath" [s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wrealpath_L2143_fn [a_path, a_resolved_path, a_resolved_path_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; let s_2 := defaultCEnv "realpath" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DecodeLocale" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wrealpath_L2143_fn [a_path, a_resolved_path, a_resolved_path_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; let s_2 := defaultCEnv "realpath" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DecodeLocale" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .le a_resolved_path_len CVal.null)).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_wrealpath_L2143_fn [a_path, a_resolved_path, a_resolved_path_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_EncodeLocaleRaw" [a_path, (CVal.int 0)] h; let s_2 := defaultCEnv "realpath" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DecodeLocale" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .le a_resolved_path_len CVal.null)).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_wrealpath_L2143_fn [a_path, a_resolved_path, a_resolved_path_len] h = a_resolved_path)))

theorem c_Python_fileutils_c__Py_wrealpath_L2143_thm : c_Python_fileutils_c__Py_wrealpath_L2143_spec := by unfold c_Python_fileutils_c__Py_wrealpath_L2143_spec c_Python_fileutils_c__Py_wrealpath_L2143_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2467-2486` (`_Py_join_relfile`). -/
def c_Python_fileutils_c__Py_join_relfile_L2467_fn : CFunc :=
  { name := "_Py_join_relfile"
    pyFile := "Python/fileutils.c"
    lineStart := 2467
    lineEnd := 2486
    params := ["dirname", "relfile"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "maxlen" (.binop .add (.binop .add (.call "wcslen" [(.var "dirname")]) (.int 1)) (.call "wcslen" [(.var "relfile")]))) (.seq (.assignLocal "bufsize" (.binop .add (.var "maxlen") (.int 1))) (.seq (.callAssign "filename" "PyMem_RawMalloc" [(.binop .mul (.var "bufsize") (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "join_relfile" [(.var "filename"), (.var "bufsize"), (.var "dirname"), (.var "relfile")]) (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "filename")])) (.ret (.int 0))) .nop) (.ret (.var "filename"))))))))))) }

def c_Python_fileutils_c__Py_join_relfile_L2467_spec : Prop :=
  ∀ (h : CHeap) (a_dirname : CVal) (a_relfile : CVal),
    (let s_1 := defaultCEnv "wcslen" [a_dirname] h; let s_2 := defaultCEnv "wcslen" [a_relfile] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) s_2.1) (CVal.int 1)) (CVal.opaque "sizeof_wchar_t" []))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_join_relfile_L2467_fn [a_dirname, a_relfile] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "wcslen" [a_dirname] h; let s_2 := defaultCEnv "wcslen" [a_relfile] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) s_2.1) (CVal.int 1)) (CVal.opaque "sizeof_wchar_t" []))] s_2.2; let s_4 := defaultCEnv "join_relfile" [s_3.1, (evalBinOp .add (evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) s_2.1) (CVal.int 1)), a_dirname, a_relfile] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_join_relfile_L2467_fn [a_dirname, a_relfile] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "wcslen" [a_dirname] h; let s_2 := defaultCEnv "wcslen" [a_relfile] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) s_2.1) (CVal.int 1)) (CVal.opaque "sizeof_wchar_t" []))] s_2.2; let s_4 := defaultCEnv "join_relfile" [s_3.1, (evalBinOp .add (evalBinOp .add (evalBinOp .add s_1.1 (CVal.int 1)) s_2.1) (CVal.int 1)), a_dirname, a_relfile] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_join_relfile_L2467_fn [a_dirname, a_relfile] h = s_3.1)))

theorem c_Python_fileutils_c__Py_join_relfile_L2467_thm : c_Python_fileutils_c__Py_join_relfile_L2467_spec := by unfold c_Python_fileutils_c__Py_join_relfile_L2467_spec c_Python_fileutils_c__Py_join_relfile_L2467_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:2504-2512` (`_Py_find_basename`). -/
def c_Python_fileutils_c__Py_find_basename_L2504_fn (fuel : Nat) : CFunc :=
  { name := "_Py_find_basename"
    pyFile := "Python/fileutils.c"
    lineStart := 2504
    lineEnd := 2512
    params := ["filename"]
    body := (.seq (.seq (.callAssign "i" "wcslen" [(.var "filename")]) (.whileLoop fuel (.binop .gt (.var "i") (.int 0)) (.seq (.ifElse (.binop .eq (.index (.var "filename") (.var "i")) (.int 47)) (.ret (.binop .add (.var "i") (.int 1))) .nop) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_fileutils_c__Py_find_basename_L2504_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_filename : Nat),
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_filename)] h; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_find_basename_L2504_fn (fuel + 2)) [(CVal.ptr o_filename)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_filename)] h; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (CVal.ptr o_filename) s_1.1) (CVal.int 47))).truthy = true → (callCFuncRet (c_Python_fileutils_c__Py_find_basename_L2504_fn (fuel + 2)) [(CVal.ptr o_filename)] h = (evalBinOp .add s_1.1 (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "wcslen" [(CVal.ptr o_filename)] h; (((evalBinOp .gt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (CVal.ptr o_filename) s_1.1) (CVal.int 47))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_fileutils_c__Py_find_basename_L2504_fn (fuel + 2)) [(CVal.ptr o_filename)] h = (CVal.int 0))))

theorem c_Python_fileutils_c__Py_find_basename_L2504_thm : c_Python_fileutils_c__Py_find_basename_L2504_spec := by unfold c_Python_fileutils_c__Py_find_basename_L2504_spec c_Python_fileutils_c__Py_find_basename_L2504_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:2837-2853` (`PyObject_GetAIter`). -/
def c_Objects_abstract_c_PyObject_GetAIter_L2837_fn : CFunc :=
  { name := "PyObject_GetAIter"
    pyFile := "Objects/abstract.c"
    lineStart := 2837
    lineEnd := 2853
    params := ["o"]
    body := (.seq (.callAssign "t" "_Py_TYPE_impl" [(.var "o")]) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "t") "tp_as_async") (.int 0)) (.binop .eq (.field (.field (.var "t") "tp_as_async") "am_aiter") (.int 0))) (.ret (.call "type_error" [(.str "'%.200s' object is not an async iterable"), (.var "o")])) .nop) (.seq (.assignLocal "f" (.field (.field (.var "t") "tp_as_async") "am_aiter")) (.seq (.callAssign "it" "indirect_call" [(.var "o")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "it") (.int 0)) (.unop .not (.call "PyAIter_Check" [(.var "it")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__aiter__() must return an async iterator, not %T"), (.var "o"), (.var "it")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "it"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))) .nop) (.ret (.var "it"))))))) }

def c_Objects_abstract_c_PyObject_GetAIter_L2837_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "type_error" [(CVal.str "'%.200s' object is not an async iterable"), a_o] s_1.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_aiter") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_GetAIter_L2837_fn [a_o] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "indirect_call" [a_o] s_1.2; let s_3 := defaultCEnv "PyAIter_Check" [s_2.1] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_aiter") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_GetAIter_L2837_fn [a_o] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyObject_GetAIter_L2837_fn [a_o] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_o] h; let s_2 := defaultCEnv "indirect_call" [a_o] s_1.2; let s_3 := defaultCEnv "PyAIter_Check" [s_2.1] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_aiter") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_GetAIter_L2837_fn [a_o] h = s_2.1)))

theorem c_Objects_abstract_c_PyObject_GetAIter_L2837_thm : c_Objects_abstract_c_PyObject_GetAIter_L2837_spec := by unfold c_Objects_abstract_c_PyObject_GetAIter_L2837_spec c_Objects_abstract_c_PyObject_GetAIter_L2837_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-interpqueuesmodule-c-globals-init-L1422"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_globals_init"]
    statement := "_globals_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1422-1439"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__globals_init_L1422_spec
    thm := some ``c_Modules__interpqueuesmodule_c__globals_init_L1422_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-globals-fini-L1442"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_globals_fini"]
    statement := "_globals_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1442-1454"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__globals_fini_L1442_spec
    thm := some ``c_Modules__interpqueuesmodule_c__globals_fini_L1442_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-list-all-impl-L1581"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_list_all_impl"]
    statement := "_interpqueues_list_all_impl satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:1581-1611"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_list_all_impl_L1581_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-get-queue-defaults-impl-L1761"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_get_queue_defaults_impl"]
    statement := "_interpqueues_get_queue_defaults_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1761-1772"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_get_queue_defaults_impl_L1761_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetLocals-L2273"
    pyFile := "Objects/frameobject.c"
    pyFns := ["_PyFrame_GetLocals"]
    statement := "_PyFrame_GetLocals satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/frameobject.c:2273-2298"
    status := .proven
    prop := ``c_Objects_frameobject_c__PyFrame_GetLocals_L2273_spec
    thm := some ``c_Objects_frameobject_c__PyFrame_GetLocals_L2273_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-add-exctype-L277"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["add_exctype"]
    statement := "add_exctype satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:277-297"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_add_exctype_L277_spec
    thm := some ``c_Modules__interpqueuesmodule_c_add_exctype_L277_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-add-QueueError-L300"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["add_QueueError"]
    statement := "add_QueueError satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:300-320"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_add_QueueError_L300_spec
    thm := some ``c_Modules__interpqueuesmodule_c_add_QueueError_L300_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-free-all-L470"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_free_all"]
    statement := "_queueitem_free_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:470-477"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_free_all_L470_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-clear-interpreter-L491"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_clear_interpreter"]
    statement := "_queueitem_clear_interpreter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:491-516"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_clear_interpreter_L491_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queuerefs-find-L789"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queuerefs_find"]
    statement := "_queuerefs_find satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:789-804"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queuerefs_find_L789_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queuerefs_find_L789_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-GetOptionalItem-L209"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_GetOptionalItem"]
    statement := "PyMapping_GetOptionalItem satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:209-225"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_spec
    thm := some ``c_Objects_abstract_c_PyMapping_GetOptionalItem_L209_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-AsWriteBuffer-L410"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_AsWriteBuffer"]
    statement := "PyObject_AsWriteBuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:410-434"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_spec
    thm := some ``c_Objects_abstract_c_PyObject_AsWriteBuffer_L410_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-GetBuffer-L439"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_GetBuffer"]
    statement := "PyObject_GetBuffer satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/abstract.c:439-458"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_GetBuffer_L439_spec
    thm := some ``c_Objects_abstract_c_PyObject_GetBuffer_L439_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-GetPointer-L544"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyBuffer_GetPointer"]
    statement := "PyBuffer_GetPointer satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/abstract.c:544-556"
    status := .proven
    prop := ``c_Objects_abstract_c_PyBuffer_GetPointer_L544_spec
    thm := some ``c_Objects_abstract_c_PyBuffer_GetPointer_L544_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Index-L1456"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Index"]
    statement := "PyNumber_Index satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:1456-1463"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_Index_L1456_spec
    thm := some ``c_Objects_abstract_c_PyNumber_Index_L1456_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Size-L1690"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Size"]
    statement := "PySequence_Size satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:1690-1710"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Size_L1690_spec
    thm := some ``c_Objects_abstract_c_PySequence_Size_L1690_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Concat-L1721"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Concat"]
    statement := "PySequence_Concat satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/abstract.c:1721-1744"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Concat_L1721_spec
    thm := some ``c_Objects_abstract_c_PySequence_Concat_L1721_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Repeat-L1747"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Repeat"]
    statement := "PySequence_Repeat satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/abstract.c:1747-1775"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Repeat_L1747_spec
    thm := some ``c_Objects_abstract_c_PySequence_Repeat_L1747_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-GetSlice-L1871"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_GetSlice"]
    statement := "PySequence_GetSlice satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:1871-1890"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_GetSlice_L1871_spec
    thm := some ``c_Objects_abstract_c_PySequence_GetSlice_L1871_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-SetSlice-L1959"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_SetSlice"]
    statement := "PySequence_SetSlice satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:1959-1979"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_SetSlice_L1959_spec
    thm := some ``c_Objects_abstract_c_PySequence_SetSlice_L1959_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-DelSlice-L1982"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_DelSlice"]
    statement := "PySequence_DelSlice satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:1982-2002"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_DelSlice_L1982_spec
    thm := some ``c_Objects_abstract_c_PySequence_DelSlice_L1982_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Fast-L2104"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Fast"]
    statement := "PySequence_Fast satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/abstract.c:2104-2129"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Fast_L2104_spec
    thm := some ``c_Objects_abstract_c_PySequence_Fast_L2104_thm },
  { id := "c-wp-Objects-abstract-c-method-output-as-list-L2433"
    pyFile := "Objects/abstract.c"
    pyFns := ["method_output_as_list"]
    statement := "method_output_as_list satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:2433-2457"
    status := .proven
    prop := ``c_Objects_abstract_c_method_output_as_list_L2433_spec
    thm := some ``c_Objects_abstract_c_method_output_as_list_L2433_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-Keys-L2460"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_Keys"]
    statement := "PyMapping_Keys satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2460-2469"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_Keys_L2460_spec
    thm := some ``c_Objects_abstract_c_PyMapping_Keys_L2460_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-Items-L2472"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_Items"]
    statement := "PyMapping_Items satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2472-2481"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_Items_L2472_spec
    thm := some ``c_Objects_abstract_c_PyMapping_Items_L2472_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-Values-L2484"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyMapping_Values"]
    statement := "PyMapping_Values satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2484-2493"
    status := .proven
    prop := ``c_Objects_abstract_c_PyMapping_Values_L2484_spec
    thm := some ``c_Objects_abstract_c_PyMapping_Values_L2484_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-sorted-L2745"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_sorted"]
    statement := "builtin_sorted satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/bltinmodule.c:2745-2773"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_sorted_L2745_spec
    thm := some ``c_Python_bltinmodule_c_builtin_sorted_L2745_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-vars-L2778"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_vars"]
    statement := "builtin_vars satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/bltinmodule.c:2778-2810"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_vars_L2778_spec
    thm := some ``c_Python_bltinmodule_c_builtin_vars_L2778_thm },
  { id := "c-wp-Python-fileutils-c-Py-device-encoding-L79"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_device_encoding"]
    statement := "_Py_device_encoding satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:79-142"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_device_encoding_L79_spec
    thm := some ``c_Python_fileutils_c__Py_device_encoding_L79_thm },
  { id := "c-wp-Python-fileutils-c-Py-mbstowcs-L172"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_mbstowcs"]
    statement := "_Py_mbstowcs satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/fileutils.c:172-184"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_mbstowcs_L172_spec
    thm := some ``c_Python_fileutils_c__Py_mbstowcs_L172_thm },
  { id := "c-wp-Python-fileutils-c-Py-DecodeLocaleEx-L623"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_DecodeLocaleEx"]
    statement := "_Py_DecodeLocaleEx satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/fileutils.c:623-662"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_DecodeLocaleEx_L623_spec
    thm := some ``c_Python_fileutils_c__Py_DecodeLocaleEx_L623_thm },
  { id := "c-wp-Python-fileutils-c-Py-wrealpath-L2143"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_wrealpath"]
    statement := "_Py_wrealpath satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/fileutils.c:2143-2176"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_wrealpath_L2143_spec
    thm := some ``c_Python_fileutils_c__Py_wrealpath_L2143_thm },
  { id := "c-wp-Python-fileutils-c-Py-join-relfile-L2467"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_join_relfile"]
    statement := "_Py_join_relfile satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:2467-2486"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_join_relfile_L2467_spec
    thm := some ``c_Python_fileutils_c__Py_join_relfile_L2467_thm },
  { id := "c-wp-Python-fileutils-c-Py-find-basename-L2504"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_find_basename"]
    statement := "_Py_find_basename satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/fileutils.c:2504-2512"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_find_basename_L2504_spec
    thm := some ``c_Python_fileutils_c__Py_find_basename_L2504_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-GetAIter-L2837"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_GetAIter"]
    statement := "PyObject_GetAIter satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:2837-2853"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_GetAIter_L2837_spec
    thm := some ``c_Objects_abstract_c_PyObject_GetAIter_L2837_thm }
]

end PyLean.CWP.CWave25f
