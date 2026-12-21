import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/ceval.c:3089-3093` (`is_lazy_import_module_level`). -/
def c_Python_ceval_c_is_lazy_import_module_level_L3089_fn : CFunc :=
  { name := "is_lazy_import_module_level"
    pyFile := "Python/ceval.c"
    lineStart := 3089
    lineEnd := 3093
    params := []
    body := (.seq (.callAssign "frame" "_PyEval_GetFrame" []) (.ret (.binop .and (.binop .ne (.var "frame") (.int 0)) (.binop .eq (.field (.var "frame") "f_globals") (.field (.var "frame") "f_locals"))))) }

def c_Python_ceval_c_is_lazy_import_module_level_L3089_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_is_lazy_import_module_level_L3089_fn [] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "_PyEval_GetFrame" [] h).1 (.int 0)) (evalBinOp .eq (match (defaultCEnv "_PyEval_GetFrame" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyEval_GetFrame" [] h).2.fields o "f_globals" | v => CVal.opaque "field:f_globals" [v]) (match (defaultCEnv "_PyEval_GetFrame" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyEval_GetFrame" [] h).2.fields o "f_locals" | v => CVal.opaque "field:f_locals" [v])))

theorem c_Python_ceval_c_is_lazy_import_module_level_L3089_thm : c_Python_ceval_c_is_lazy_import_module_level_L3089_spec := by unfold c_Python_ceval_c_is_lazy_import_module_level_L3089_spec c_Python_ceval_c_is_lazy_import_module_level_L3089_fn; c_wp

/-- Mirror of `Python/ceval.c:3547-3550` (`Py_EnterRecursiveCall`). -/
def c_Python_ceval_c_Py_EnterRecursiveCall_L3547_fn : CFunc :=
  { name := "Py_EnterRecursiveCall"
    pyFile := "Python/ceval.c"
    lineStart := 3547
    lineEnd := 3550
    params := ["where"]
    body := (.ret (.call "_Py_EnterRecursiveCall" [(.var "where")])) }

def c_Python_ceval_c_Py_EnterRecursiveCall_L3547_spec : Prop :=
  ∀ (h : CHeap) (a_where : CVal),
    callCFuncRet c_Python_ceval_c_Py_EnterRecursiveCall_L3547_fn [a_where] h = (defaultCEnv "_Py_EnterRecursiveCall" [a_where] h).1

theorem c_Python_ceval_c_Py_EnterRecursiveCall_L3547_thm : c_Python_ceval_c_Py_EnterRecursiveCall_L3547_spec := by unfold c_Python_ceval_c_Py_EnterRecursiveCall_L3547_spec c_Python_ceval_c_Py_EnterRecursiveCall_L3547_fn; c_wp

/-- Mirror of `Python/ceval.c:3552-3555` (`Py_LeaveRecursiveCall`). -/
def c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_fn : CFunc :=
  { name := "Py_LeaveRecursiveCall"
    pyFile := "Python/ceval.c"
    lineStart := 3552
    lineEnd := 3555
    params := []
    body := (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) }

def c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_fn [] h).fields = ((defaultCEnv "_Py_LeaveRecursiveCall" [] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_fn [] h).exc = ((defaultCEnv "_Py_LeaveRecursiveCall" [] h).2).exc

theorem c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_thm : c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_spec := by unfold c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_spec c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_fn; c_wp

/-- Mirror of `Python/ceval.c:3743-3749` (`type_has_special_method`). -/
def c_Python_ceval_c_type_has_special_method_L3743_fn : CFunc :=
  { name := "type_has_special_method"
    pyFile := "Python/ceval.c"
    lineStart := 3743
    lineEnd := 3749
    params := ["cls", "name"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "r" "_PyType_Lookup" [(.var "cls"), (.var "name")]) (.ret (.binop .and (.binop .ne (.var "r") (.int 0)) (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "r")]) "tp_descr_get") (.int 0)))))) }

def c_Python_ceval_c_type_has_special_method_L3743_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_name : CVal),
    callCFuncRet c_Python_ceval_c_type_has_special_method_L3743_fn [a_cls, a_name] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "_PyType_Lookup" [a_cls, a_name] h).1 (.int 0)) (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyType_Lookup" [a_cls, a_name] h).1] (defaultCEnv "_PyType_Lookup" [a_cls, a_name] h).2).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyType_Lookup" [a_cls, a_name] h).1] (defaultCEnv "_PyType_Lookup" [a_cls, a_name] h).2).2.fields o "tp_descr_get" | v => CVal.opaque "field:tp_descr_get" [v]) (.int 0)))

theorem c_Python_ceval_c_type_has_special_method_L3743_thm : c_Python_ceval_c_type_has_special_method_L3743_spec := by unfold c_Python_ceval_c_type_has_special_method_L3743_spec c_Python_ceval_c_type_has_special_method_L3743_fn; c_wp

/-- Mirror of `Python/ceval.c:2612-2616` (`_PyEval_GetFrame`). -/
def c_Python_ceval_c__PyEval_GetFrame_L2612_fn : CFunc :=
  { name := "_PyEval_GetFrame"
    pyFile := "Python/ceval.c"
    lineStart := 2612
    lineEnd := 2616
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyThreadState_GetFrame" [(.var "tstate")]))) }

def c_Python_ceval_c__PyEval_GetFrame_L2612_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c__PyEval_GetFrame_L2612_fn [] h = (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_ceval_c__PyEval_GetFrame_L2612_thm : c_Python_ceval_c__PyEval_GetFrame_L2612_spec := by unfold c_Python_ceval_c__PyEval_GetFrame_L2612_spec c_Python_ceval_c__PyEval_GetFrame_L2612_fn; c_wp

/-- Mirror of `Python/ceval.c:2619-2630` (`PyEval_GetFrame`). -/
def c_Python_ceval_c_PyEval_GetFrame_L2619_fn : CFunc :=
  { name := "PyEval_GetFrame"
    pyFile := "Python/ceval.c"
    lineStart := 2619
    lineEnd := 2630
    params := []
    body := (.seq (.callAssign "frame" "_PyEval_GetFrame" []) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "f" "_PyFrame_GetFrameObject" [(.var "frame")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ret (.var "f")))))) }

def c_Python_ceval_c_PyEval_GetFrame_L2619_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyEval_GetFrame" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFrame_L2619_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyEval_GetFrame" [] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyEval_GetFrame" [] h).1] (defaultCEnv "_PyEval_GetFrame" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_c_PyEval_GetFrame_L2619_fn [] h).exc = none ∧ callCFuncRet c_Python_ceval_c_PyEval_GetFrame_L2619_fn [] h = (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyEval_GetFrame" [] h).1] (defaultCEnv "_PyEval_GetFrame" [] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyEval_GetFrame" [] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyEval_GetFrame" [] h).1] (defaultCEnv "_PyEval_GetFrame" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_GetFrame_L2619_fn [] h = (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyEval_GetFrame" [] h).1] (defaultCEnv "_PyEval_GetFrame" [] h).2).1))

theorem c_Python_ceval_c_PyEval_GetFrame_L2619_thm : c_Python_ceval_c_PyEval_GetFrame_L2619_spec := by unfold c_Python_ceval_c_PyEval_GetFrame_L2619_spec c_Python_ceval_c_PyEval_GetFrame_L2619_fn; c_wp

/-- Mirror of `Python/ceval.c:2643-2647` (`PyEval_GetBuiltins`). -/
def c_Python_ceval_c_PyEval_GetBuiltins_L2643_fn : CFunc :=
  { name := "PyEval_GetBuiltins"
    pyFile := "Python/ceval.c"
    lineStart := 2643
    lineEnd := 2647
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyEval_GetBuiltins" [(.var "tstate")]))) }

def c_Python_ceval_c_PyEval_GetBuiltins_L2643_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_PyEval_GetBuiltins_L2643_fn [] h = (defaultCEnv "_PyEval_GetBuiltins" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_ceval_c_PyEval_GetBuiltins_L2643_thm : c_Python_ceval_c_PyEval_GetBuiltins_L2643_spec := by unfold c_Python_ceval_c_PyEval_GetBuiltins_L2643_spec c_Python_ceval_c_PyEval_GetBuiltins_L2643_fn; c_wp

/-- Mirror of `Python/ceval.c:2745-2752` (`_PyEval_GetGlobals`). -/
def c_Python_ceval_c__PyEval_GetGlobals_L2745_fn : CFunc :=
  { name := "_PyEval_GetGlobals"
    pyFile := "Python/ceval.c"
    lineStart := 2745
    lineEnd := 2752
    params := ["tstate"]
    body := (.seq (.callAssign "current_frame" "_PyThreadState_GetFrame" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "current_frame") (.int 0)) (.ret (.int 0)) .nop) (.ret (.field (.var "current_frame") "f_globals")))) }

def c_Python_ceval_c__PyEval_GetGlobals_L2745_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c__PyEval_GetGlobals_L2745_fn [a_tstate] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c__PyEval_GetGlobals_L2745_fn [a_tstate] h = (match (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h).2.fields o "f_globals" | v => CVal.opaque "field:f_globals" [v])))

theorem c_Python_ceval_c__PyEval_GetGlobals_L2745_thm : c_Python_ceval_c__PyEval_GetGlobals_L2745_spec := by unfold c_Python_ceval_c__PyEval_GetGlobals_L2745_spec c_Python_ceval_c__PyEval_GetGlobals_L2745_fn; c_wp

/-- Mirror of `Python/ceval.c:2755-2759` (`PyEval_GetGlobals`). -/
def c_Python_ceval_c_PyEval_GetGlobals_L2755_fn : CFunc :=
  { name := "PyEval_GetGlobals"
    pyFile := "Python/ceval.c"
    lineStart := 2755
    lineEnd := 2759
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyEval_GetGlobals" [(.var "tstate")]))) }

def c_Python_ceval_c_PyEval_GetGlobals_L2755_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_PyEval_GetGlobals_L2755_fn [] h = (defaultCEnv "_PyEval_GetGlobals" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_ceval_c_PyEval_GetGlobals_L2755_thm : c_Python_ceval_c_PyEval_GetGlobals_L2755_spec := by unfold c_Python_ceval_c_PyEval_GetGlobals_L2755_spec c_Python_ceval_c_PyEval_GetGlobals_L2755_fn; c_wp

/-- Mirror of `Python/ceval.c:2873-2876` (`PyEval_GetFrameLocals`). -/
def c_Python_ceval_c_PyEval_GetFrameLocals_L2873_fn : CFunc :=
  { name := "PyEval_GetFrameLocals"
    pyFile := "Python/ceval.c"
    lineStart := 2873
    lineEnd := 2876
    params := []
    body := (.ret (.call "_PyEval_GetFrameLocals" [])) }

def c_Python_ceval_c_PyEval_GetFrameLocals_L2873_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_PyEval_GetFrameLocals_L2873_fn [] h = (defaultCEnv "_PyEval_GetFrameLocals" [] h).1

theorem c_Python_ceval_c_PyEval_GetFrameLocals_L2873_thm : c_Python_ceval_c_PyEval_GetFrameLocals_L2873_spec := by unfold c_Python_ceval_c_PyEval_GetFrameLocals_L2873_spec c_Python_ceval_c_PyEval_GetFrameLocals_L2873_fn; c_wp

/-- Mirror of `Python/ceval.c:2878-2886` (`PyEval_GetFrameGlobals`). -/
def c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_fn : CFunc :=
  { name := "PyEval_GetFrameGlobals"
    pyFile := "Python/ceval.c"
    lineStart := 2878
    lineEnd := 2886
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "current_frame" "_PyThreadState_GetFrame" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "current_frame") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_XNewRef" [(.field (.var "current_frame") "f_globals")]))))) }

def c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_fn [] h = (defaultCEnv "_Py_XNewRef" [(match (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2.fields o "f_globals" | v => CVal.opaque "field:f_globals" [v])] (defaultCEnv "_PyThreadState_GetFrame" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1))

theorem c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_thm : c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_spec := by unfold c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_spec c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_fn; c_wp

/-- Mirror of `Python/ceval.c:2888-2892` (`PyEval_GetFrameBuiltins`). -/
def c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_fn : CFunc :=
  { name := "PyEval_GetFrameBuiltins"
    pyFile := "Python/ceval.c"
    lineStart := 2888
    lineEnd := 2892
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_Py_XNewRef" [(.call "_PyEval_GetBuiltins" [(.var "tstate")])]))) }

def c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_fn [] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "_PyEval_GetBuiltins" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_PyEval_GetBuiltins" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_thm : c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_spec := by unfold c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_spec c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_fn; c_wp

/-- Mirror of `Python/ceval.c:2930-2940` (`PyEval_GetFuncDesc`). -/
def c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn : CFunc :=
  { name := "PyEval_GetFuncDesc"
    pyFile := "Python/ceval.c"
    lineStart := 2930
    lineEnd := 2940
    params := ["func"]
    body := (.ifElse (.binop .eq (.field (.var "func") "ob_type") (.unop .addr (.var "PyMethod_Type"))) (.ret (.str "()")) (.ifElse (.binop .eq (.field (.var "func") "ob_type") (.unop .addr (.var "PyFunction_Type"))) (.ret (.str "()")) (.ifElse (.call "PyObject_TypeCheck" [(.var "func"), (.unop .addr (.var "PyCFunction_Type"))]) (.ret (.str "()")) (.ret (.str " object"))))) }

def c_Python_ceval_c_PyEval_GetFuncDesc_L2930_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat),
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn [(.ptr o_func)] h = (.str "()"))) ∧
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = false → ((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn [(.ptr o_func)] h = (.str "()"))) ∧
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = false → ((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(.ptr o_func), (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn [(.ptr o_func)] h = (.str "()"))) ∧
    (((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = false → ((evalBinOp .eq (h.fields o_func "ob_type") (evalUnOp .addr .null))).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(.ptr o_func), (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn [(.ptr o_func)] h = (.str " object")))

theorem c_Python_ceval_c_PyEval_GetFuncDesc_L2930_thm : c_Python_ceval_c_PyEval_GetFuncDesc_L2930_spec := by unfold c_Python_ceval_c_PyEval_GetFuncDesc_L2930_spec c_Python_ceval_c_PyEval_GetFuncDesc_L2930_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:480-488` (`_queueitem_popped`). -/
def c_Modules__interpqueuesmodule_c__queueitem_popped_L480_fn : CFunc :=
  { name := "_queueitem_popped"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 480
    lineEnd := 488
    params := ["item", "p_data", "p_unboundop"]
    body := (.seq (.exprStmt (.field (.var "item") "data")) (.seq (.exprStmt (.field (.var "item") "unboundop")) (.seq (.assignField (.var "item") "data" (.int 0)) (.exprStmt (.call "_queueitem_free" [(.var "item")]))))) }

def c_Modules__interpqueuesmodule_c__queueitem_popped_L480_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_p_data : CVal) (a_p_unboundop : CVal),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_popped_L480_fn [(.ptr o_item), a_p_data, a_p_unboundop] h).fields = ((defaultCEnv "_queueitem_free" [(.ptr o_item)] (h.setField o_item "data" (.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_popped_L480_fn [(.ptr o_item), a_p_data, a_p_unboundop] h).exc = ((defaultCEnv "_queueitem_free" [(.ptr o_item)] (h.setField o_item "data" (.int 0))).2).exc

theorem c_Modules__interpqueuesmodule_c__queueitem_popped_L480_thm : c_Modules__interpqueuesmodule_c__queueitem_popped_L480_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_popped_L480_spec c_Modules__interpqueuesmodule_c__queueitem_popped_L480_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:557-565` (`_queue_clear`). -/
def c_Modules__interpqueuesmodule_c__queue_clear_L557_fn : CFunc :=
  { name := "_queue_clear"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 557
    lineEnd := 565
    params := ["queue"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "queue") "alive"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "queue") "num_waiters") (.int 0))])) (.seq (.exprStmt (.call "_queueitem_free_all" [(.field (.field (.var "queue") "items") "first")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "queue") "mutex") (.int 0))])) (.seq (.exprStmt (.call "PyThread_free_lock" [(.field (.var "queue") "mutex")])) (.exprStmt (.opaque "compound_lit" []))))))) }

def c_Modules__interpqueuesmodule_c__queue_clear_L557_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_clear_L557_fn [(.ptr o_queue)] h).fields = ((defaultCEnv "PyThread_free_lock" [((defaultCEnv "_queueitem_free_all" [(match (h.fields o_queue "items") with | CVal.ptr o => h.fields o "first" | v => CVal.opaque "field:first" [v])] h).2.fields o_queue "mutex")] (defaultCEnv "_queueitem_free_all" [(match (h.fields o_queue "items") with | CVal.ptr o => h.fields o "first" | v => CVal.opaque "field:first" [v])] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_clear_L557_fn [(.ptr o_queue)] h).exc = ((defaultCEnv "PyThread_free_lock" [((defaultCEnv "_queueitem_free_all" [(match (h.fields o_queue "items") with | CVal.ptr o => h.fields o "first" | v => CVal.opaque "field:first" [v])] h).2.fields o_queue "mutex")] (defaultCEnv "_queueitem_free_all" [(match (h.fields o_queue "items") with | CVal.ptr o => h.fields o "first" | v => CVal.opaque "field:first" [v])] h).2).2).exc

theorem c_Modules__interpqueuesmodule_c__queue_clear_L557_thm : c_Modules__interpqueuesmodule_c__queue_clear_L557_spec := by unfold c_Modules__interpqueuesmodule_c__queue_clear_L557_spec c_Modules__interpqueuesmodule_c__queue_clear_L557_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:614-623` (`_queue_lock`). -/
def c_Modules__interpqueuesmodule_c__queue_lock_L614_fn : CFunc :=
  { name := "_queue_lock"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 614
    lineEnd := 623
    params := ["queue"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queue") "mutex"), (.int 1)])) (.seq (.ifElse (.unop .not (.field (.var "queue") "alive")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queue") "mutex")])) (.ret (.unop .neg (.int 14)))) .nop) (.ret (.int 0)))) }

def c_Modules__interpqueuesmodule_c__queue_lock_L614_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat),
    (((evalUnOp .not ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queue "mutex"), (.int 1)] h).2.fields o_queue "alive"))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_lock_L614_fn [(.ptr o_queue)] h = (evalUnOp .neg (.int 14)))) ∧
    (((evalUnOp .not ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queue "mutex"), (.int 1)] h).2.fields o_queue "alive"))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_lock_L614_fn [(.ptr o_queue)] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c__queue_lock_L614_thm : c_Modules__interpqueuesmodule_c__queue_lock_L614_spec := by unfold c_Modules__interpqueuesmodule_c__queue_lock_L614_spec c_Modules__interpqueuesmodule_c__queue_lock_L614_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:626-629` (`_queue_unlock`). -/
def c_Modules__interpqueuesmodule_c__queue_unlock_L626_fn : CFunc :=
  { name := "_queue_unlock"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 626
    lineEnd := 629
    params := ["queue"]
    body := (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queue") "mutex")])) }

def c_Modules__interpqueuesmodule_c__queue_unlock_L626_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unlock_L626_fn [(.ptr o_queue)] h).fields = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queue "mutex")] h).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_unlock_L626_fn [(.ptr o_queue)] h).exc = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queue "mutex")] h).2).exc

theorem c_Modules__interpqueuesmodule_c__queue_unlock_L626_thm : c_Modules__interpqueuesmodule_c__queue_unlock_L626_spec := by unfold c_Modules__interpqueuesmodule_c__queue_unlock_L626_spec c_Modules__interpqueuesmodule_c__queue_unlock_L626_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:694-705` (`_queue_get_maxsize`). -/
def c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_fn : CFunc :=
  { name := "_queue_get_maxsize"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 694
    lineEnd := 705
    params := ["queue", "p_maxsize"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.field (.field (.var "queue") "items") "maxsize")) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.int 0)))))) }

def c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_p_maxsize : CVal),
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_fn [(.ptr o_queue), a_p_maxsize] h = (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_fn [(.ptr o_queue), a_p_maxsize] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_thm : c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_spec := by unfold c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_spec c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:726-737` (`_queue_get_count`). -/
def c_Modules__interpqueuesmodule_c__queue_get_count_L726_fn : CFunc :=
  { name := "_queue_get_count"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 726
    lineEnd := 737
    params := ["queue", "p_count"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.field (.field (.var "queue") "items") "count")) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.int 0)))))) }

def c_Modules__interpqueuesmodule_c__queue_get_count_L726_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_p_count : CVal),
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_get_count_L726_fn [(.ptr o_queue), a_p_count] h = (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queue_lock" [(.ptr o_queue)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_get_count_L726_fn [(.ptr o_queue), a_p_count] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c__queue_get_count_L726_thm : c_Modules__interpqueuesmodule_c__queue_get_count_L726_spec := by unfold c_Modules__interpqueuesmodule_c__queue_get_count_L726_spec c_Modules__interpqueuesmodule_c__queue_get_count_L726_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:856-870` (`_queues_fini`). -/
def c_Modules__interpqueuesmodule_c__queues_fini_L856_fn : CFunc :=
  { name := "_queues_fini"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 856
    lineEnd := 870
    params := ["queues", "p_mutex"]
    body := (.seq (.assignLocal "mutex" (.field (.var "queues") "mutex")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mutex") (.int 0))])) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "mutex"), (.int 1)])) (.seq (.ifElse (.binop .gt (.field (.var "queues") "count") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "queues") "head") (.int 0))])) (.exprStmt (.call "_queuerefs_clear" [(.field (.var "queues") "head")]))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.exprStmt (.var "mutex")))))))) }

def c_Modules__interpqueuesmodule_c__queues_fini_L856_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_p_mutex : CVal),
    (((evalBinOp .gt ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2.fields o_queues "count") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queues_fini_L856_fn [(.ptr o_queues), a_p_mutex] h).fields = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queues "mutex")] (defaultCEnv "_queuerefs_clear" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2.fields o_queues "head")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queues_fini_L856_fn [(.ptr o_queues), a_p_mutex] h).exc = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queues "mutex")] (defaultCEnv "_queuerefs_clear" [((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2.fields o_queues "head")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2).2).2).exc)) ∧
    (((evalBinOp .gt ((defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2.fields o_queues "count") (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queues_fini_L856_fn [(.ptr o_queues), a_p_mutex] h).fields = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queues "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queues_fini_L856_fn [(.ptr o_queues), a_p_mutex] h).exc = ((defaultCEnv "PyThread_release_lock" [(h.fields o_queues "mutex")] (defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (.int 1)] h).2).2).exc))

theorem c_Modules__interpqueuesmodule_c__queues_fini_L856_thm : c_Modules__interpqueuesmodule_c__queues_fini_L856_spec := by unfold c_Modules__interpqueuesmodule_c__queues_fini_L856_spec c_Modules__interpqueuesmodule_c__queues_fini_L856_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:939-956` (`_queues_remove_ref`). -/
def c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn : CFunc :=
  { name := "_queues_remove_ref"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 939
    lineEnd := 956
    params := ["queues", "ref", "prev", "p_queue"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "ref") "queue") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "ref") (.field (.var "queues") "head")) (.assignField (.var "queues") "head" (.field (.var "ref") "next")) (.assignField (.var "prev") "next" (.field (.var "ref") "next"))) (.seq (.assignField (.var "ref") "next" (.int 0)) (.seq (.assignField (.var "queues") "count" (.binop .sub (.field (.var "queues") "count") (.int 1))) (.seq (.exprStmt (.field (.var "ref") "queue")) (.seq (.assignField (.var "ref") "queue" (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.var "ref")])))))))) }

def c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (o_ref : Nat) (o_prev : Nat) (a_p_queue : CVal),
    (((evalBinOp .eq (.ptr o_ref) (h.fields o_queues "head"))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn [(.ptr o_queues), (.ptr o_ref), (.ptr o_prev), a_p_queue] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] ((((h.setField o_queues "head" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).setField o_queues "count" (evalBinOp .sub (((h.setField o_queues "head" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).fields o_queues "count") (.int 1))).setField o_ref "queue" (.int 0))).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn [(.ptr o_queues), (.ptr o_ref), (.ptr o_prev), a_p_queue] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] ((((h.setField o_queues "head" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).setField o_queues "count" (evalBinOp .sub (((h.setField o_queues "head" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).fields o_queues "count") (.int 1))).setField o_ref "queue" (.int 0))).2).exc)) ∧
    (((evalBinOp .eq (.ptr o_ref) (h.fields o_queues "head"))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn [(.ptr o_queues), (.ptr o_ref), (.ptr o_prev), a_p_queue] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] ((((h.setField o_prev "next" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).setField o_queues "count" (evalBinOp .sub (((h.setField o_prev "next" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).fields o_queues "count") (.int 1))).setField o_ref "queue" (.int 0))).2).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn [(.ptr o_queues), (.ptr o_ref), (.ptr o_prev), a_p_queue] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_ref)] ((((h.setField o_prev "next" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).setField o_queues "count" (evalBinOp .sub (((h.setField o_prev "next" (h.fields o_ref "next")).setField o_ref "next" (.int 0)).fields o_queues "count") (.int 1))).setField o_ref "queue" (.int 0))).2).exc))

theorem c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_thm : c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_spec := by unfold c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_spec c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:71-76` (`_get_current_interp`). -/
def c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn : CFunc :=
  { name := "_get_current_interp"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 71
    lineEnd := 76
    params := []
    body := (.ret (.call "PyInterpreterState_Get" [])) }

def c_Modules__interpqueuesmodule_c__get_current_interp_L71_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn [] h = (defaultCEnv "PyInterpreterState_Get" [] h).1

theorem c_Modules__interpqueuesmodule_c__get_current_interp_L71_thm : c_Modules__interpqueuesmodule_c__get_current_interp_L71_spec := by unfold c_Modules__interpqueuesmodule_c__get_current_interp_L71_spec c_Modules__interpqueuesmodule_c__get_current_interp_L71_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:79-92` (`_get_current_module`). -/
def c_Modules__interpqueuesmodule_c__get_current_module_L79_fn : CFunc :=
  { name := "_get_current_module"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 79
    lineEnd := 92
    params := []
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.str "_interpqueues")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyImport_GetModule" [(.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))])) (.ret (.var "mod")))))))) }

def c_Modules__interpqueuesmodule_c__get_current_module_L79_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__get_current_module_L79_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__get_current_module_L79_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__get_current_module_L79_fn [] h = (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpqueues")] h).2).1))

theorem c_Modules__interpqueuesmodule_c__get_current_module_L79_thm : c_Modules__interpqueuesmodule_c__get_current_module_L79_spec := by unfold c_Modules__interpqueuesmodule_c__get_current_module_L79_spec c_Modules__interpqueuesmodule_c__get_current_module_L79_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:142-151` (`ensure_highlevel_module_loaded`). -/
def c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn : CFunc :=
  { name := "ensure_highlevel_module_loaded"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 142
    lineEnd := 151
    params := []
    body := (.seq (.callAssign "highlevel" "PyImport_ImportModule" [(.str "concurrent.interpreters._queues")]) (.seq (.ifElse (.binop .eq (.var "highlevel") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "highlevel")])) (.ret (.int 0))))) }

def c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "concurrent.interpreters._queues")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn [] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "concurrent.interpreters._queues")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn [] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_thm : c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_spec := by unfold c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_spec c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:168-174` (`get_module_state`). -/
def c_Modules__interpqueuesmodule_c_get_module_state_L168_fn : CFunc :=
  { name := "get_module_state"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 168
    lineEnd := 174
    params := ["mod"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.int 0))])) (.seq (.callAssign "state" "PyModule_GetState" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state"))))) }

def c_Modules__interpqueuesmodule_c_get_module_state_L168_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpqueuesmodule_c_get_module_state_L168_fn [a_mod] h = (defaultCEnv "PyModule_GetState" [a_mod] h).1

theorem c_Modules__interpqueuesmodule_c_get_module_state_L168_thm : c_Modules__interpqueuesmodule_c_get_module_state_L168_spec := by unfold c_Modules__interpqueuesmodule_c_get_module_state_L168_spec c_Modules__interpqueuesmodule_c_get_module_state_L168_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:192-207` (`clear_module_state`). -/
def c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn : CFunc :=
  { name := "clear_module_state"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 192
    lineEnd := 207
    params := ["state"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "state") "queue_type") (.int 0)) (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "queue_type")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "queue_type"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueNotFoundError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueEmpty"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "QueueFull"))])) (.ret (.int 0)))))))) }

def c_Modules__interpqueuesmodule_c_clear_module_state_L192_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((evalBinOp .ne (h.fields o_state "queue_type") (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn [(.ptr o_state)] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_state "queue_type") (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn [(.ptr o_state)] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c_clear_module_state_L192_thm : c_Modules__interpqueuesmodule_c_clear_module_state_L192_spec := by unfold c_Modules__interpqueuesmodule_c_clear_module_state_L192_spec c_Modules__interpqueuesmodule_c_clear_module_state_L192_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:342-357` (`ensure_external_exc_types`). -/
def c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_fn : CFunc :=
  { name := "ensure_external_exc_types"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 342
    lineEnd := 357
    params := ["state"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "state") "QueueEmpty") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "QueueFull") (.int 0))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "QueueFull") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "ensure_highlevel_module_loaded" []) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "QueueEmpty") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "QueueFull") (.int 0))])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((evalBinOp .ne (h.fields o_state "QueueEmpty") (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_fn [(.ptr o_state)] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_state "QueueEmpty") (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_highlevel_module_loaded" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_fn [(.ptr o_state)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_state "QueueEmpty") (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "ensure_highlevel_module_loaded" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_fn [(.ptr o_state)] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_thm : c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_spec := by unfold c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_spec c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:433-441` (`_queueitem_clear_data`). -/
def c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_fn : CFunc :=
  { name := "_queueitem_clear_data"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 433
    lineEnd := 441
    params := ["item"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "item") "data") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "_release_xid_data" [(.field (.var "item") "data"), (.binop .bor (.int 1) (.int 2))])) (.assignField (.var "item") "data" (.int 0)))) }

def c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .eq (h.fields o_item "data") (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_fn [(.ptr o_item)] h = .void)) ∧
    (((evalBinOp .eq (h.fields o_item "data") (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_fn [(.ptr o_item)] h).fields = (((defaultCEnv "_release_xid_data" [(h.fields o_item "data"), (evalBinOp .bor (.int 1) (.int 2))] h).2.setField o_item "data" (.int 0))).fields ∧ (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_fn [(.ptr o_item)] h).exc = (((defaultCEnv "_release_xid_data" [(h.fields o_item "data"), (evalBinOp .bor (.int 1) (.int 2))] h).2.setField o_item "data" (.int 0))).exc))

theorem c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_thm : c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_spec c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:444-448` (`_queueitem_clear`). -/
def c_Modules__interpqueuesmodule_c__queueitem_clear_L444_fn : CFunc :=
  { name := "_queueitem_clear"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 444
    lineEnd := 448
    params := ["item"]
    body := (.seq (.assignField (.var "item") "next" (.int 0)) (.exprStmt (.call "_queueitem_clear_data" [(.var "item")]))) }

def c_Modules__interpqueuesmodule_c__queueitem_clear_L444_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_clear_L444_fn [(.ptr o_item)] h).fields = ((defaultCEnv "_queueitem_clear_data" [(.ptr o_item)] (h.setField o_item "next" (.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_clear_L444_fn [(.ptr o_item)] h).exc = ((defaultCEnv "_queueitem_clear_data" [(.ptr o_item)] (h.setField o_item "next" (.int 0))).2).exc

theorem c_Modules__interpqueuesmodule_c__queueitem_clear_L444_thm : c_Modules__interpqueuesmodule_c__queueitem_clear_L444_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_clear_L444_spec c_Modules__interpqueuesmodule_c__queueitem_clear_L444_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:451-460` (`_queueitem_new`). -/
def c_Modules__interpqueuesmodule_c__queueitem_new_L451_fn : CFunc :=
  { name := "_queueitem_new"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 451
    lineEnd := 460
    params := ["interpid", "data", "unboundop"]
    body := (.seq (.callAssign "item" "PyMem_RawMalloc" [(.opaque "sizeof__queueitem" [])]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_queueitem_init" [(.var "item"), (.var "interpid"), (.var "data"), (.var "unboundop")])) (.ret (.var "item"))))) }

def c_Modules__interpqueuesmodule_c__queueitem_new_L451_spec : Prop :=
  ∀ (h : CHeap) (a_interpid : CVal) (a_data : CVal) (a_unboundop : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__queueitem" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_new_L451_fn [a_interpid, a_data, a_unboundop] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_new_L451_fn [a_interpid, a_data, a_unboundop] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__queueitem" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queueitem_new_L451_fn [a_interpid, a_data, a_unboundop] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__queueitem" [])] h).1))

theorem c_Modules__interpqueuesmodule_c__queueitem_new_L451_thm : c_Modules__interpqueuesmodule_c__queueitem_new_L451_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_new_L451_spec c_Modules__interpqueuesmodule_c__queueitem_new_L451_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:463-467` (`_queueitem_free`). -/
def c_Modules__interpqueuesmodule_c__queueitem_free_L463_fn : CFunc :=
  { name := "_queueitem_free"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 463
    lineEnd := 467
    params := ["item"]
    body := (.seq (.exprStmt (.call "_queueitem_clear" [(.var "item")])) (.exprStmt (.call "PyMem_RawFree" [(.var "item")]))) }

def c_Modules__interpqueuesmodule_c__queueitem_free_L463_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_free_L463_fn [a_item] h).fields = ((defaultCEnv "PyMem_RawFree" [a_item] (defaultCEnv "_queueitem_clear" [a_item] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queueitem_free_L463_fn [a_item] h).exc = ((defaultCEnv "PyMem_RawFree" [a_item] (defaultCEnv "_queueitem_clear" [a_item] h).2).2).exc

theorem c_Modules__interpqueuesmodule_c__queueitem_free_L463_thm : c_Modules__interpqueuesmodule_c__queueitem_free_L463_spec := by unfold c_Modules__interpqueuesmodule_c__queueitem_free_L463_spec c_Modules__interpqueuesmodule_c__queueitem_free_L463_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1082-1086` (`_queue_free`). -/
def c_Modules__interpqueuesmodule_c__queue_free_L1082_fn : CFunc :=
  { name := "_queue_free"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1082
    lineEnd := 1086
    params := ["queue"]
    body := (.seq (.exprStmt (.call "_queue_clear" [(.var "queue")])) (.exprStmt (.call "PyMem_RawFree" [(.var "queue")]))) }

def c_Modules__interpqueuesmodule_c__queue_free_L1082_spec : Prop :=
  ∀ (h : CHeap) (a_queue : CVal),
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_free_L1082_fn [a_queue] h).fields = ((defaultCEnv "PyMem_RawFree" [a_queue] (defaultCEnv "_queue_clear" [a_queue] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpqueuesmodule_c__queue_free_L1082_fn [a_queue] h).exc = ((defaultCEnv "PyMem_RawFree" [a_queue] (defaultCEnv "_queue_clear" [a_queue] h).2).2).exc

theorem c_Modules__interpqueuesmodule_c__queue_free_L1082_thm : c_Modules__interpqueuesmodule_c__queue_free_L1082_spec := by unfold c_Modules__interpqueuesmodule_c__queue_free_L1082_spec c_Modules__interpqueuesmodule_c__queue_free_L1082_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1113-1123` (`queue_destroy`). -/
def c_Modules__interpqueuesmodule_c_queue_destroy_L1113_fn : CFunc :=
  { name := "queue_destroy"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1113
    lineEnd := 1123
    params := ["queues", "qid"]
    body := (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_remove" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "_queue_kill_and_wait" [(.var "queue")])) (.seq (.exprStmt (.call "_queue_free" [(.var "queue")])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c_queue_destroy_L1113_spec : Prop :=
  ∀ (h : CHeap) (a_queues : CVal) (a_qid : CVal),
    (((evalBinOp .lt (defaultCEnv "_queues_remove" [a_queues, a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_destroy_L1113_fn [a_queues, a_qid] h = (defaultCEnv "_queues_remove" [a_queues, a_qid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_remove" [a_queues, a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_destroy_L1113_fn [a_queues, a_qid] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c_queue_destroy_L1113_thm : c_Modules__interpqueuesmodule_c_queue_destroy_L1113_spec := by unfold c_Modules__interpqueuesmodule_c_queue_destroy_L1113_spec c_Modules__interpqueuesmodule_c_queue_destroy_L1113_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1220-1231` (`queue_get_defaults`). -/
def c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_fn : CFunc :=
  { name := "queue_get_defaults"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1220
    lineEnd := 1231
    params := ["queues", "qid", "p_defaults"]
    body := (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.field (.var "queue") "defaults")) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_p_defaults : CVal),
    (((evalBinOp .ne (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_fn [(.ptr o_queues), a_qid, a_p_defaults] h = (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_fn [(.ptr o_queues), a_qid, a_p_defaults] h = (.int 0)))

theorem c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_thm : c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_spec := by unfold c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_spec c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_fn; c_wp

/-- Mirror of `Modules/_interpqueuesmodule.c:1234-1244` (`queue_get_maxsize`). -/
def c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_fn : CFunc :=
  { name := "queue_get_maxsize"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1234
    lineEnd := 1244
    params := ["queues", "qid", "p_maxsize"]
    body := (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.callAssign "err" "_queue_get_maxsize" [(.var "queue"), (.var "p_maxsize")]) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.ret (.var "err"))))))) }

def c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_p_maxsize : CVal),
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_fn [(.ptr o_queues), a_qid, a_p_maxsize] h = (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_fn [(.ptr o_queues), a_qid, a_p_maxsize] h = (defaultCEnv "_queue_get_maxsize" [(.int 0), a_p_maxsize] (defaultCEnv "_queues_lookup" [(.ptr o_queues), a_qid, (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_thm : c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_spec := by unfold c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_spec c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-ceval-c-is-lazy-import-module-level-L3089"
    pyFile := "Python/ceval.c"
    pyFns := ["is_lazy_import_module_level"]
    statement := "is_lazy_import_module_level satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:3089-3093"
    status := .proven
    prop := ``c_Python_ceval_c_is_lazy_import_module_level_L3089_spec
    thm := some ``c_Python_ceval_c_is_lazy_import_module_level_L3089_thm },
  { id := "c-wp-Python-ceval-c-Py-EnterRecursiveCall-L3547"
    pyFile := "Python/ceval.c"
    pyFns := ["Py_EnterRecursiveCall"]
    statement := "Py_EnterRecursiveCall satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:3547-3550"
    status := .proven
    prop := ``c_Python_ceval_c_Py_EnterRecursiveCall_L3547_spec
    thm := some ``c_Python_ceval_c_Py_EnterRecursiveCall_L3547_thm },
  { id := "c-wp-Python-ceval-c-Py-LeaveRecursiveCall-L3552"
    pyFile := "Python/ceval.c"
    pyFns := ["Py_LeaveRecursiveCall"]
    statement := "Py_LeaveRecursiveCall satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval.c:3552-3555"
    status := .proven
    prop := ``c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_spec
    thm := some ``c_Python_ceval_c_Py_LeaveRecursiveCall_L3552_thm },
  { id := "c-wp-Python-ceval-c-type-has-special-method-L3743"
    pyFile := "Python/ceval.c"
    pyFns := ["type_has_special_method"]
    statement := "type_has_special_method satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:3743-3749"
    status := .proven
    prop := ``c_Python_ceval_c_type_has_special_method_L3743_spec
    thm := some ``c_Python_ceval_c_type_has_special_method_L3743_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFrame-L2612"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetFrame"]
    statement := "_PyEval_GetFrame satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2612-2616"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetFrame_L2612_spec
    thm := some ``c_Python_ceval_c__PyEval_GetFrame_L2612_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFrame-L2619"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFrame"]
    statement := "PyEval_GetFrame satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval.c:2619-2630"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFrame_L2619_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFrame_L2619_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetBuiltins-L2643"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetBuiltins"]
    statement := "PyEval_GetBuiltins satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2643-2647"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetBuiltins_L2643_spec
    thm := some ``c_Python_ceval_c_PyEval_GetBuiltins_L2643_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetGlobals-L2745"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_GetGlobals"]
    statement := "_PyEval_GetGlobals satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2745-2752"
    status := .proven
    prop := ``c_Python_ceval_c__PyEval_GetGlobals_L2745_spec
    thm := some ``c_Python_ceval_c__PyEval_GetGlobals_L2745_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetGlobals-L2755"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetGlobals"]
    statement := "PyEval_GetGlobals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2755-2759"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetGlobals_L2755_spec
    thm := some ``c_Python_ceval_c_PyEval_GetGlobals_L2755_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFrameLocals-L2873"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFrameLocals"]
    statement := "PyEval_GetFrameLocals satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2873-2876"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFrameLocals_L2873_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFrameLocals_L2873_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFrameGlobals-L2878"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFrameGlobals"]
    statement := "PyEval_GetFrameGlobals satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval.c:2878-2886"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFrameGlobals_L2878_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFrameBuiltins-L2888"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFrameBuiltins"]
    statement := "PyEval_GetFrameBuiltins satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval.c:2888-2892"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFrameBuiltins_L2888_thm },
  { id := "c-wp-Python-ceval-c-PyEval-GetFuncDesc-L2930"
    pyFile := "Python/ceval.c"
    pyFns := ["PyEval_GetFuncDesc"]
    statement := "PyEval_GetFuncDesc satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval.c:2930-2940"
    status := .proven
    prop := ``c_Python_ceval_c_PyEval_GetFuncDesc_L2930_spec
    thm := some ``c_Python_ceval_c_PyEval_GetFuncDesc_L2930_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-popped-L480"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_popped"]
    statement := "_queueitem_popped satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:480-488"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_popped_L480_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_popped_L480_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-clear-L557"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_clear"]
    statement := "_queue_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:557-565"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_clear_L557_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_clear_L557_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-lock-L614"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_lock"]
    statement := "_queue_lock satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:614-623"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_lock_L614_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_lock_L614_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-unlock-L626"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_unlock"]
    statement := "_queue_unlock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:626-629"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_unlock_L626_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_unlock_L626_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-maxsize-L694"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_get_maxsize"]
    statement := "_queue_get_maxsize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:694-705"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_get_maxsize_L694_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-count-L726"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_get_count"]
    statement := "_queue_get_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:726-737"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_get_count_L726_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_get_count_L726_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-fini-L856"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_fini"]
    statement := "_queues_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:856-870"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_fini_L856_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_fini_L856_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-remove-ref-L939"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_remove_ref"]
    statement := "_queues_remove_ref satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:939-956"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_remove_ref_L939_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-get-current-interp-L71"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_get_current_interp"]
    statement := "_get_current_interp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:71-76"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__get_current_interp_L71_spec
    thm := some ``c_Modules__interpqueuesmodule_c__get_current_interp_L71_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-get-current-module-L79"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_get_current_module"]
    statement := "_get_current_module satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:79-92"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__get_current_module_L79_spec
    thm := some ``c_Modules__interpqueuesmodule_c__get_current_module_L79_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-ensure-highlevel-module-loaded-L142"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["ensure_highlevel_module_loaded"]
    statement := "ensure_highlevel_module_loaded satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:142-151"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_spec
    thm := some ``c_Modules__interpqueuesmodule_c_ensure_highlevel_module_loaded_L142_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-get-module-state-L168"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["get_module_state"]
    statement := "get_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpqueuesmodule.c:168-174"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_get_module_state_L168_spec
    thm := some ``c_Modules__interpqueuesmodule_c_get_module_state_L168_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-clear-module-state-L192"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["clear_module_state"]
    statement := "clear_module_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:192-207"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_clear_module_state_L192_spec
    thm := some ``c_Modules__interpqueuesmodule_c_clear_module_state_L192_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-ensure-external-exc-types-L342"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["ensure_external_exc_types"]
    statement := "ensure_external_exc_types satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:342-357"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_spec
    thm := some ``c_Modules__interpqueuesmodule_c_ensure_external_exc_types_L342_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-clear-data-L433"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_clear_data"]
    statement := "_queueitem_clear_data satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:433-441"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_clear_data_L433_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-clear-L444"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_clear"]
    statement := "_queueitem_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:444-448"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_clear_L444_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_clear_L444_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-new-L451"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_new"]
    statement := "_queueitem_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:451-460"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_new_L451_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_new_L451_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueitem-free-L463"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueitem_free"]
    statement := "_queueitem_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:463-467"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueitem_free_L463_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueitem_free_L463_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-free-L1082"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_free"]
    statement := "_queue_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpqueuesmodule.c:1082-1086"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_free_L1082_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_free_L1082_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-destroy-L1113"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_destroy"]
    statement := "queue_destroy satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1113-1123"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_destroy_L1113_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_destroy_L1113_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-defaults-L1220"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_get_defaults"]
    statement := "queue_get_defaults satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1220-1231"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_get_defaults_L1220_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-maxsize-L1234"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_get_maxsize"]
    statement := "queue_get_maxsize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1234-1244"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_get_maxsize_L1234_thm }
]

end PyLean.CWP.CWave11c
