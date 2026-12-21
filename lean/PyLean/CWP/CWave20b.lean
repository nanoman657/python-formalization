import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_decimal/_decimal.c:1602-1612` (`init_basic_context`). -/
def c_Modules__decimal__decimal_c_init_basic_context_L1602_fn : CFunc :=
  { name := "init_basic_context"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1602
    lineEnd := 1612
    params := ["v"]
    body := (.seq (.assignLocal "ctx" (.var "dflt_ctx")) (.seq (.assignField (.var "ctx") "prec" (.int 9)) (.seq (.assignField (.var "ctx") "traps" (.binop .bor (.field (.var "ctx") "traps") (.binop .bor (.int 16384) (.int 1)))) (.seq (.assignField (.var "ctx") "round" (.int 4)) (.seq (.exprStmt (.var "ctx")) (.assignField (.var "v") "capitals" (.int 1))))))) }

def c_Modules__decimal__decimal_c_init_basic_context_L1602_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat),
    (callCFuncHeap c_Modules__decimal__decimal_c_init_basic_context_L1602_fn [(CVal.ptr o_v)] h).fields = (((setFieldVal (setFieldVal (setFieldVal h CVal.null "prec" (CVal.int 9)) CVal.null "traps" (evalBinOp .bor (fieldVal (setFieldVal h CVal.null "prec" (CVal.int 9)) CVal.null "traps") (evalBinOp .bor (CVal.int 16384) (CVal.int 1)))) CVal.null "round" (CVal.int 4)).setField o_v "capitals" (CVal.int 1))).fields ∧
    (callCFuncHeap c_Modules__decimal__decimal_c_init_basic_context_L1602_fn [(CVal.ptr o_v)] h).exc = (((setFieldVal (setFieldVal (setFieldVal h CVal.null "prec" (CVal.int 9)) CVal.null "traps" (evalBinOp .bor (fieldVal (setFieldVal h CVal.null "prec" (CVal.int 9)) CVal.null "traps") (evalBinOp .bor (CVal.int 16384) (CVal.int 1)))) CVal.null "round" (CVal.int 4)).setField o_v "capitals" (CVal.int 1))).exc

theorem c_Modules__decimal__decimal_c_init_basic_context_L1602_thm : c_Modules__decimal__decimal_c_init_basic_context_L1602_spec := by unfold c_Modules__decimal__decimal_c_init_basic_context_L1602_spec c_Modules__decimal__decimal_c_init_basic_context_L1602_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:1672-1686` (`context_copy`). -/
def c_Modules__decimal__decimal_c_context_copy_L1672_fn : CFunc :=
  { name := "context_copy"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1672
    lineEnd := 1686
    params := ["state", "v"]
    body := (.seq (.callAssign "copy" "PyObject_CallObject" [(.field (.var "state") "PyDecContext_Type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.unop .deref (.unop .addr (.field (.var "v") "ctx")))) (.seq (.assignField (.unop .addr (.field (.var "copy") "ctx")) "newtrap" (.int 0)) (.seq (.assignField (.var "copy") "capitals" (.field (.var "v") "capitals")) (.ret (.var "copy"))))))) }

def c_Modules__decimal__decimal_c_context_copy_L1672_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_v : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallObject" [(h.fields o_state "PyDecContext_Type"), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_copy_L1672_fn [(CVal.ptr o_state), (CVal.ptr o_v)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallObject" [(h.fields o_state "PyDecContext_Type"), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_copy_L1672_fn [(CVal.ptr o_state), (CVal.ptr o_v)] h = (defaultCEnv "PyObject_CallObject" [(h.fields o_state "PyDecContext_Type"), (CVal.int 0)] h).1))

theorem c_Modules__decimal__decimal_c_context_copy_L1672_thm : c_Modules__decimal__decimal_c_context_copy_L1672_spec := by unfold c_Modules__decimal__decimal_c_context_copy_L1672_spec c_Modules__decimal__decimal_c_context_copy_L1672_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:2166-2177` (`ctxmanager_restore_global`). -/
def c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_fn : CFunc :=
  { name := "ctxmanager_restore_global"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2166
    lineEnd := 2177
    params := ["op", "_unused_args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "ret" "PyDec_SetCurrentContext" [(.call "PyType_GetModule" [(.call "_Py_TYPE_impl" [(.var "self")])]), (.field (.var "self") "global")]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ret")])) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_args : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDec_SetCurrentContext" [(defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).1, ((defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2.fields o_op "global")] (defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_fn [(CVal.ptr o_op), a__unused_args] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDec_SetCurrentContext" [(defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).1, ((defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2.fields o_op "global")] (defaultCEnv "PyType_GetModule" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_fn [(CVal.ptr o_op), a__unused_args] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_thm : c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_spec := by unfold c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_spec c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:2328-2346` (`PyDecType_FromCString`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_fn : CFunc :=
  { name := "PyDecType_FromCString"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2328
    lineEnd := 2346
    params := ["type", "s", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "dec" "PyDecType_New" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qset_string" [(.unop .addr (.opaque "RecoveryExpr" [])), (.var "s"), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec")))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_s : CVal) (o_context : Nat),
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_fn [a_type, a_s, (CVal.ptr o_context)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).1 (CVal.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] (defaultCEnv "mpd_qset_string" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), a_s, (evalUnOp .addr ((defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_fn [a_type, a_s, (CVal.ptr o_context)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).1 (CVal.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] (defaultCEnv "mpd_qset_string" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), a_s, (evalUnOp .addr ((defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_fn [a_type, a_s, (CVal.ptr o_context)] h = (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h).2).1))

theorem c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_thm : c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_spec c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:2420-2438` (`_dec_settriple`). -/
def c_Modules__decimal__decimal_c__dec_settriple_L2420_fn : CFunc :=
  { name := "_dec_settriple"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2420
    lineEnd := 2438
    params := ["dec", "sign", "v", "exp"]
    body := (.seq (.assignIndex (.opaque "CXXDependentScopeMemberExpr" []) (.int 1) (.var "q")) (.seq (.assignIndex (.opaque "CXXDependentScopeMemberExpr" []) (.int 0) (.var "r")) (.seq (.exprStmt (.ite (.var "q") (.int 2) (.int 1))) (.seq (.exprStmt (.call "mpd_set_flags" [(.unop .addr (.opaque "RecoveryExpr" [])), (.var "sign")])) (.seq (.exprStmt (.opaque "RecoveryExpr" [])) (.exprStmt (.call "mpd_setdigits" [(.unop .addr (.opaque "RecoveryExpr" []))]))))))) }

def c_Modules__decimal__decimal_c__dec_settriple_L2420_spec : Prop :=
  ∀ (h : CHeap) (a_dec : CVal) (a_sign : CVal) (a_v : CVal) (a_exp : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c__dec_settriple_L2420_fn [a_dec, a_sign, a_v, a_exp] h).fields = ((defaultCEnv "mpd_setdigits" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] (defaultCEnv "mpd_set_flags" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), a_sign] (if (CVal.null).truthy then ((CVal.int 2), (setIndexVal (setIndexVal h (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 1) CVal.null) (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 0) CVal.null)) else ((CVal.int 1), (setIndexVal (setIndexVal h (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 1) CVal.null) (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 0) CVal.null))).2).2).2).fields ∧
    (callCFuncHeap c_Modules__decimal__decimal_c__dec_settriple_L2420_fn [a_dec, a_sign, a_v, a_exp] h).exc = ((defaultCEnv "mpd_setdigits" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] (defaultCEnv "mpd_set_flags" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), a_sign] (if (CVal.null).truthy then ((CVal.int 2), (setIndexVal (setIndexVal h (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 1) CVal.null) (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 0) CVal.null)) else ((CVal.int 1), (setIndexVal (setIndexVal h (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 1) CVal.null) (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.int 0) CVal.null))).2).2).2).exc

theorem c_Modules__decimal__decimal_c__dec_settriple_L2420_thm : c_Modules__decimal__decimal_c__dec_settriple_L2420_spec := by unfold c_Modules__decimal__decimal_c__dec_settriple_L2420_spec c_Modules__decimal__decimal_c__dec_settriple_L2420_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:2463-2483` (`PyDecType_FromSsizeExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_fn : CFunc :=
  { name := "PyDecType_FromSsizeExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2463
    lineEnd := 2483
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "dec" "PyDecType_New" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_maxcontext" [(.unop .addr (.var "maxctx"))])) (.seq (.exprStmt (.call "indirect_call" [(.unop .addr (.opaque "RecoveryExpr" [])), (.opaque "RecoveryExpr" []), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec"))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_fn [a_type, a_v, a_context] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).1 (CVal.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] (defaultCEnv "indirect_call" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (CVal.opaque "RecoveryExpr" []), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "mpd_maxcontext" [(evalUnOp .addr CVal.null)] (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).2).2).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_fn [a_type, a_v, a_context] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).1 (CVal.int 0))).truthy = false → ((defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] (defaultCEnv "indirect_call" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (CVal.opaque "RecoveryExpr" []), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "mpd_maxcontext" [(evalUnOp .addr CVal.null)] (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).2).2).2).1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_fn [a_type, a_v, a_context] h = (defaultCEnv "PyDecType_New" [(defaultCEnv "get_module_state_from_ctx" [a_context] h).1, a_type] (defaultCEnv "get_module_state_from_ctx" [a_context] h).2).1))

theorem c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_thm : c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_spec c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:2765-2776` (`sequence_as_tuple`). -/
def c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn : CFunc :=
  { name := "sequence_as_tuple"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2765
    lineEnd := 2776
    params := ["v", "ex", "mesg"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 26))]) (.ret (.call "_Py_NewRef" [(.var "v")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 25))]) (.ret (.call "PyList_AsTuple" [(.var "v")])) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "ex"), (.var "mesg")])) (.ret (.int 0))))) }

def c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_ex : CVal) (a_mesg : CVal),
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn [a_v, a_ex, a_mesg] h = (defaultCEnv "_Py_NewRef" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1)) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] (defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn [a_v, a_ex, a_mesg] h = (defaultCEnv "PyList_AsTuple" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] (defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).2).2).1)) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).1).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] (defaultCEnv "_Py_TYPE_impl" [a_v] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_v] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_v] h).2).2).2).1).truthy = false → ((callCFuncHeap c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn [a_v, a_ex, a_mesg] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn [a_v, a_ex, a_mesg] h = (CVal.int 0)))

theorem c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_thm : c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_spec := by unfold c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_spec c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:2580-2610` (`_enter_session`). -/
def c_Python_crossinterp_c__enter_session_L2580_fn : CFunc :=
  { name := "_enter_session"
    pyFile := "Python/crossinterp.c"
    lineStart := 2580
    lineEnd := 2610
    params := ["session", "interp"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "session") "status") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "session") "own_init_tstate"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "session") "init_tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "session") "prev_tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "session") "running"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "session") "main_ns") (.int 0))])) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.assignLocal "prev" (.var "tstate")) (.seq (.assignLocal "same_interp" (.binop .eq (.var "interp") (.field (.var "tstate") "interp"))) (.seq (.ifElse (.unop .not (.var "same_interp")) (.seq (.callAssign "tstate" "_PyThreadState_NewBound" [(.var "interp"), (.int 5)]) (.seq (.callAssign "swapped" "PyThreadState_Swap" [(.var "tstate")]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "swapped") (.var "prev"))])))) .nop) (.exprStmt (.opaque "compound_lit" [])))))))))))) }

def c_Python_crossinterp_c__enter_session_L2580_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_interp : CVal),
    (((evalUnOp .not (evalBinOp .eq a_interp (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "interp")))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__enter_session_L2580_fn [(CVal.ptr o_session), a_interp] h).fields = ((defaultCEnv "PyThreadState_Swap" [(defaultCEnv "_PyThreadState_NewBound" [a_interp, (CVal.int 5)] (defaultCEnv "PyThreadState_Get" [] h).2).1] (defaultCEnv "_PyThreadState_NewBound" [a_interp, (CVal.int 5)] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__enter_session_L2580_fn [(CVal.ptr o_session), a_interp] h).exc = ((defaultCEnv "PyThreadState_Swap" [(defaultCEnv "_PyThreadState_NewBound" [a_interp, (CVal.int 5)] (defaultCEnv "PyThreadState_Get" [] h).2).1] (defaultCEnv "_PyThreadState_NewBound" [a_interp, (CVal.int 5)] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).exc)) ∧
    (((evalUnOp .not (evalBinOp .eq a_interp (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "interp")))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__enter_session_L2580_fn [(CVal.ptr o_session), a_interp] h).fields = ((defaultCEnv "PyThreadState_Get" [] h).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__enter_session_L2580_fn [(CVal.ptr o_session), a_interp] h).exc = ((defaultCEnv "PyThreadState_Get" [] h).2).exc))

theorem c_Python_crossinterp_c__enter_session_L2580_thm : c_Python_crossinterp_c__enter_session_L2580_spec := by unfold c_Python_crossinterp_c__enter_session_L2580_spec c_Python_crossinterp_c__enter_session_L2580_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:3166-3182` (`_Py_xi_state_fini`). -/
def c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn : CFunc :=
  { name := "_Py_xi_state_fini"
    pyFile := "Python/crossinterp.c"
    lineStart := 3166
    lineEnd := 3182
    params := ["state", "interp"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "interp") (.int 0)) (.binop .eq (.var "state") (.unop .addr (.field (.var "interp") "xi"))))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "state") "pickle") "dumps"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "state") "pickle") "loads"))])) (.seq (.exprStmt (.call "fini_heap_exctypes" [(.unop .addr (.field (.var "state") "exceptions"))])) (.seq (.ifElse (.binop .ne (.var "interp") (.int 0)) (.exprStmt (.call "fini_static_exctypes" [(.unop .addr (.field (.var "state") "exceptions")), (.var "interp")])) .nop) (.exprStmt (.call "xid_lookup_fini" [(.unop .addr (.field (.var "state") "data_lookup"))])))))))) }

def c_Python_crossinterp_c__Py_xi_state_fini_L3166_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_interp : Nat),
    (((evalBinOp .ne (CVal.ptr o_interp) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn [(CVal.ptr o_state), (CVal.ptr o_interp)] h).fields = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr ((defaultCEnv "fini_static_exctypes" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "exceptions")), (CVal.ptr o_interp)] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2.fields o_state "data_lookup"))] (defaultCEnv "fini_static_exctypes" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "exceptions")), (CVal.ptr o_interp)] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn [(CVal.ptr o_state), (CVal.ptr o_interp)] h).exc = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr ((defaultCEnv "fini_static_exctypes" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "exceptions")), (CVal.ptr o_interp)] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2.fields o_state "data_lookup"))] (defaultCEnv "fini_static_exctypes" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "exceptions")), (CVal.ptr o_interp)] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2).2).exc)) ∧
    (((evalBinOp .ne (CVal.ptr o_interp) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn [(CVal.ptr o_state), (CVal.ptr o_interp)] h).fields = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "data_lookup"))] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn [(CVal.ptr o_state), (CVal.ptr o_interp)] h).exc = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr ((defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2.fields o_state "data_lookup"))] (defaultCEnv "fini_heap_exctypes" [(evalUnOp .addr (h.fields o_state "exceptions"))] h).2).2).exc))

theorem c_Python_crossinterp_c__Py_xi_state_fini_L3166_thm : c_Python_crossinterp_c__Py_xi_state_fini_L3166_spec := by unfold c_Python_crossinterp_c__Py_xi_state_fini_L3166_spec c_Python_crossinterp_c__Py_xi_state_fini_L3166_fn; c_wp_ext

/-- Mirror of `Python/crossinterp.c:3223-3240` (`_PyXI_Fini`). -/
def c_Python_crossinterp_c__PyXI_Fini_L3223_fn : CFunc :=
  { name := "_PyXI_Fini"
    pyFile := "Python/crossinterp.c"
    lineStart := 3223
    lineEnd := 3240
    params := ["interp"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "xi"))) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret .void)) .nop) (.seq (.exprStmt (.call "_Py_xi_state_fini" [(.var "state"), (.int 0)])) (.ifElse (.call "_Py_IsMainInterpreter" [(.var "interp")]) (.seq (.assignLocal "global_state" (.unop .addr (.field (.field (.var "interp") "runtime") "xi"))) (.exprStmt (.call "_Py_xi_global_state_fini" [(.var "global_state")]))) .nop)))) }

def c_Python_crossinterp_c__PyXI_Fini_L3223_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (evalUnOp .addr (h.fields o_interp "xi")) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Fini_L3223_fn [(CVal.ptr o_interp)] h = CVal.void)) ∧
    (((evalBinOp .eq (evalUnOp .addr (h.fields o_interp "xi")) (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).1).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_Fini_L3223_fn [(CVal.ptr o_interp)] h).fields = ((defaultCEnv "_Py_xi_global_state_fini" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2 ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2.fields o_interp "runtime") "xi"))] (defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_Fini_L3223_fn [(CVal.ptr o_interp)] h).exc = ((defaultCEnv "_Py_xi_global_state_fini" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2 ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2.fields o_interp "runtime") "xi"))] (defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (evalUnOp .addr (h.fields o_interp "xi")) (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).1).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__PyXI_Fini_L3223_fn [(CVal.ptr o_interp)] h).fields = ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXI_Fini_L3223_fn [(CVal.ptr o_interp)] h).exc = ((defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] (defaultCEnv "_Py_xi_state_fini" [(evalUnOp .addr (h.fields o_interp "xi")), (CVal.int 0)] h).2).2).exc))

theorem c_Python_crossinterp_c__PyXI_Fini_L3223_thm : c_Python_crossinterp_c__PyXI_Fini_L3223_spec := by unfold c_Python_crossinterp_c__PyXI_Fini_L3223_spec c_Python_crossinterp_c__PyXI_Fini_L3223_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:374-378` (`value_error_int`). -/
def c_Modules__decimal__decimal_c_value_error_int_L374_fn : CFunc :=
  { name := "value_error_int"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 374
    lineEnd := 378
    params := ["mesg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.var "mesg")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__decimal__decimal_c_value_error_int_L374_spec : Prop :=
  ∀ (h : CHeap) (a_mesg : CVal),
    (callCFuncHeap c_Modules__decimal__decimal_c_value_error_int_L374_fn [a_mesg] h).exc.isSome = true ∧
    callCFuncRet c_Modules__decimal__decimal_c_value_error_int_L374_fn [a_mesg] h = (evalUnOp .neg (CVal.int 1))

theorem c_Modules__decimal__decimal_c_value_error_int_L374_thm : c_Modules__decimal__decimal_c_value_error_int_L374_spec := by unfold c_Modules__decimal__decimal_c_value_error_int_L374_spec c_Modules__decimal__decimal_c_value_error_int_L374_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:5202-5221` (`_decimal_Decimal_copy_abs_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn : CFunc :=
  { name := "_decimal_Decimal_copy_abs_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5202
    lineEnd := 5221
    params := ["self", "cls"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.call "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qcopy_abs" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.ifElse (.binop .band (.var "status") (.int 512)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.ret (.var "result"))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn [a_self, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .band (CVal.int 0) (CVal.int 512))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn [a_self, a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn [a_self, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .band (CVal.int 0) (CVal.int 512))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn [a_self, a_cls] h = CVal.null))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_thm : c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_spec c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:5233-5252` (`_decimal_Decimal_copy_negate_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn : CFunc :=
  { name := "_decimal_Decimal_copy_negate_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5233
    lineEnd := 5252
    params := ["self", "cls"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.call "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qcopy_negate" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.ifElse (.binop .band (.var "status") (.int 512)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.ret (.var "result"))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn [a_self, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .band (CVal.int 0) (CVal.int 512))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn [a_self, a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn [a_self, a_cls] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDecType_New" [(defaultCEnv "PyType_GetModuleState" [a_cls] h).1, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .band (CVal.int 0) (CVal.int 512))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn [a_self, a_cls] h = CVal.null))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_thm : c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_spec c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:5754-5772` (`_decimal_Decimal___complex___impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn : CFunc :=
  { name := "_decimal_Decimal___complex___impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5754
    lineEnd := 5772
    params := ["self"]
    body := (.seq (.callAssign "f" "PyDec_AsFloat" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "x" "PyFloat_AsDouble" [(.var "f")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyComplex_FromDoubles" [(.var "x"), (.int 0)]))))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDec_AsFloat" [a_self] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDec_AsFloat" [a_self] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).1 (evalUnOp .neg (CVal.opaque "float_1" []))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).2).2).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDec_AsFloat" [a_self] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).1 (evalUnOp .neg (CVal.opaque "float_1" []))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).2).2).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn [a_self] h = (defaultCEnv "PyComplex_FromDoubles" [(defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).1, (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyFloat_AsDouble" [(defaultCEnv "PyDec_AsFloat" [a_self] h).1] (defaultCEnv "PyDec_AsFloat" [a_self] h).2).2).2).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_thm : c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_spec c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:5935-5943` (`dec_hash`). -/
def c_Modules__decimal__decimal_c_dec_hash_L5935_fn : CFunc :=
  { name := "dec_hash"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5935
    lineEnd := 5943
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "hash") (.unop .neg (.int 1))) (.assignField (.var "self") "hash" (.call "_dec_hash" [(.var "self")])) .nop) (.ret (.field (.var "self") "hash")))) }

def c_Modules__decimal__decimal_c_dec_hash_L5935_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "hash") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dec_hash_L5935_fn [(CVal.ptr o_op)] h).fields o_op "hash" = (defaultCEnv "_dec_hash" [(CVal.ptr o_op)] h).1 ∧ (∀ f' : String, f' ≠ "hash" → (callCFuncHeap c_Modules__decimal__decimal_c_dec_hash_L5935_fn [(CVal.ptr o_op)] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Modules__decimal__decimal_c_dec_hash_L5935_fn [(CVal.ptr o_op)] h = (((defaultCEnv "_dec_hash" [(CVal.ptr o_op)] h).2.setField o_op "hash" (defaultCEnv "_dec_hash" [(CVal.ptr o_op)] h).1).fields o_op "hash"))) ∧
    (((evalBinOp .eq (h.fields o_op "hash") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_hash_L5935_fn [(CVal.ptr o_op)] h = (h.fields o_op "hash")))

theorem c_Modules__decimal__decimal_c_dec_hash_L5935_thm : c_Modules__decimal__decimal_c_dec_hash_L5935_spec := by unfold c_Modules__decimal__decimal_c_dec_hash_L5935_spec c_Modules__decimal__decimal_c_dec_hash_L5935_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:7021-7033` (`_decimal_Context_canonical_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn : CFunc :=
  { name := "_decimal_Context_canonical_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7021
    lineEnd := 7033
    params := ["context", "cls", "x"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "x"), (.field (.var "state") "PyDec_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be a Decimal")])) (.ret (.int 0))) .nop) (.ret (.call "_Py_NewRef" [(.var "x")])))) }

def c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_x, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn [a_context, a_cls, a_x] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn [a_context, a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_x, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn [a_context, a_cls, a_x] h = (defaultCEnv "_Py_NewRef" [a_x] (defaultCEnv "PyObject_TypeCheck" [a_x, (fieldVal (defaultCEnv "PyType_GetModuleState" [a_cls] h).2 (defaultCEnv "PyType_GetModuleState" [a_cls] h).1 "PyDec_Type")] (defaultCEnv "PyType_GetModuleState" [a_cls] h).2).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_thm : c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_spec c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_fn; c_wp_ext

/-- Mirror of `Modules/_decimal/_decimal.c:7159-7172` (`_decimal_Context_number_class_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_fn : CFunc :=
  { name := "_decimal_Context_number_class_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7159
    lineEnd := 7172
    params := ["context", "cls", "x"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.callAssign "cp" "mpd_class" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.ret (.call "PyUnicode_FromString" [(.var "cp")]))))) }

def c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_spec : Prop :=
  ∀ (h : CHeap) (o_context : Nat) (a_cls : CVal) (a_x : CVal),
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_fn [(CVal.ptr o_context), a_cls, a_x] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_fn [(CVal.ptr o_context), a_cls, a_x] h = (defaultCEnv "PyUnicode_FromString" [(defaultCEnv "mpd_class" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr ((defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).2.fields o_context "ctx"))] (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).2).1] (defaultCEnv "Py_DECREF" [CVal.null] (defaultCEnv "mpd_class" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr ((defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).2.fields o_context "ctx"))] (defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, (CVal.ptr o_context)] h).2).2).2).1))

theorem c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_thm : c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_spec c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:3448-3464` (`PyUnicode_FromObject`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn : CFunc :=
  { name := "PyUnicode_FromObject"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3448
    lineEnd := 3464
    params := ["obj"]
    body := (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyUnicode_Type"))]) (.ret (.call "_Py_NewRef" [(.var "obj")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "_PyUnicode_Copy" [(.var "obj")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Can't convert '%.100s' object to str implicitly"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))))) }

def c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn [a_obj] h = (defaultCEnv "_Py_NewRef" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn [a_obj] h = (defaultCEnv "_PyUnicode_Copy" [a_obj] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn [a_obj] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn [a_obj] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_thm : c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_spec c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:10519-10534` (`anylib_find`). -/
def c_Objects_unicodeobject_c_anylib_find_L10519_fn : CFunc :=
  { name := "anylib_find"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 10519
    lineEnd := 10534
    params := ["kind", "str1", "buf1", "len1", "str2", "buf2", "len2", "offset"]
    body := (.seq (.switch (.var "kind") [(1, (.ifElse (.binop .and (.call "PyUnicode_IS_ASCII" [(.var "str1")]) (.call "PyUnicode_IS_ASCII" [(.var "str2")])) (.ret (.call "asciilib_find" [(.var "buf1"), (.var "len1"), (.var "buf2"), (.var "len2"), (.var "offset")])) (.ret (.call "ucs1lib_find" [(.var "buf1"), (.var "len1"), (.var "buf2"), (.var "len2"), (.var "offset")])))), (2, (.ret (.call "ucs2lib_find" [(.var "buf1"), (.var "len1"), (.var "buf2"), (.var "len2"), (.var "offset")]))), (4, (.ret (.call "ucs4lib_find" [(.var "buf1"), (.var "len1"), (.var "buf2"), (.var "len2"), (.var "offset")])))] .nop) (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Objects_unicodeobject_c_anylib_find_L10519_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int) (a_str1 : CVal) (a_buf1 : CVal) (a_len1 : CVal) (a_str2 : CVal) (a_buf2 : CVal) (a_len2 : CVal) (a_offset : CVal),
    (i_kind = 1 → ((evalBinOp .and (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).1 (defaultCEnv "PyUnicode_IS_ASCII" [a_str2] (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h = (defaultCEnv "asciilib_find" [a_buf1, a_len1, a_buf2, a_len2, a_offset] (defaultCEnv "PyUnicode_IS_ASCII" [a_str2] (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).2).2).1)) ∧
    (i_kind = 1 → ((evalBinOp .and (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).1 (defaultCEnv "PyUnicode_IS_ASCII" [a_str2] (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h = (defaultCEnv "ucs1lib_find" [a_buf1, a_len1, a_buf2, a_len2, a_offset] (defaultCEnv "PyUnicode_IS_ASCII" [a_str2] (defaultCEnv "PyUnicode_IS_ASCII" [a_str1] h).2).2).1)) ∧
    (i_kind = 2 → (callCFuncRet c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h = (defaultCEnv "ucs2lib_find" [a_buf1, a_len1, a_buf2, a_len2, a_offset] h).1)) ∧
    (i_kind = 4 → (callCFuncRet c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h = (defaultCEnv "ucs4lib_find" [a_buf1, a_len1, a_buf2, a_len2, a_offset] h).1)) ∧
    ((i_kind == 1) = false → (i_kind == 2) = false → (i_kind == 4) = false → ((callCFuncHeap c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_anylib_find_L10519_fn [(CVal.int i_kind), a_str1, a_buf1, a_len1, a_str2, a_buf2, a_len2, a_offset] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Objects_unicodeobject_c_anylib_find_L10519_thm : c_Objects_unicodeobject_c_anylib_find_L10519_spec := by unfold c_Objects_unicodeobject_c_anylib_find_L10519_spec c_Objects_unicodeobject_c_anylib_find_L10519_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:10537-10549` (`anylib_count`). -/
def c_Objects_unicodeobject_c_anylib_count_L10537_fn : CFunc :=
  { name := "anylib_count"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 10537
    lineEnd := 10549
    params := ["kind", "sstr", "sbuf", "slen", "str1", "buf1", "len1", "maxcount"]
    body := (.seq (.switch (.var "kind") [(1, (.ret (.call "ucs1lib_count" [(.var "sbuf"), (.var "slen"), (.var "buf1"), (.var "len1"), (.var "maxcount")]))), (2, (.ret (.call "ucs2lib_count" [(.var "sbuf"), (.var "slen"), (.var "buf1"), (.var "len1"), (.var "maxcount")]))), (4, (.ret (.call "ucs4lib_count" [(.var "sbuf"), (.var "slen"), (.var "buf1"), (.var "len1"), (.var "maxcount")])))] .nop) (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Objects_unicodeobject_c_anylib_count_L10537_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int) (a_sstr : CVal) (a_sbuf : CVal) (a_slen : CVal) (a_str1 : CVal) (a_buf1 : CVal) (a_len1 : CVal) (a_maxcount : CVal),
    (i_kind = 1 → (callCFuncRet c_Objects_unicodeobject_c_anylib_count_L10537_fn [(CVal.int i_kind), a_sstr, a_sbuf, a_slen, a_str1, a_buf1, a_len1, a_maxcount] h = (defaultCEnv "ucs1lib_count" [a_sbuf, a_slen, a_buf1, a_len1, a_maxcount] h).1)) ∧
    (i_kind = 2 → (callCFuncRet c_Objects_unicodeobject_c_anylib_count_L10537_fn [(CVal.int i_kind), a_sstr, a_sbuf, a_slen, a_str1, a_buf1, a_len1, a_maxcount] h = (defaultCEnv "ucs2lib_count" [a_sbuf, a_slen, a_buf1, a_len1, a_maxcount] h).1)) ∧
    (i_kind = 4 → (callCFuncRet c_Objects_unicodeobject_c_anylib_count_L10537_fn [(CVal.int i_kind), a_sstr, a_sbuf, a_slen, a_str1, a_buf1, a_len1, a_maxcount] h = (defaultCEnv "ucs4lib_count" [a_sbuf, a_slen, a_buf1, a_len1, a_maxcount] h).1)) ∧
    ((i_kind == 1) = false → (i_kind == 2) = false → (i_kind == 4) = false → ((callCFuncHeap c_Objects_unicodeobject_c_anylib_count_L10537_fn [(CVal.int i_kind), a_sstr, a_sbuf, a_slen, a_str1, a_buf1, a_len1, a_maxcount] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_anylib_count_L10537_fn [(CVal.int i_kind), a_sstr, a_sbuf, a_slen, a_str1, a_buf1, a_len1, a_maxcount] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Objects_unicodeobject_c_anylib_count_L10537_thm : c_Objects_unicodeobject_c_anylib_count_L10537_spec := by unfold c_Objects_unicodeobject_c_anylib_count_L10537_spec c_Objects_unicodeobject_c_anylib_count_L10537_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:10552-10574` (`replace_1char_inplace`). -/
def c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn : CFunc :=
  { name := "replace_1char_inplace"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 10552
    lineEnd := 10574
    params := ["u", "pos", "u1", "u2", "maxcount"]
    body := (.seq (.assignLocal "kind" (.field (.field (.var "u") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "u")]) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "u")]) (.ifElse (.binop .eq (.var "kind") (.int 1)) (.exprStmt (.call "ucs1lib_replace_1char_inplace" [(.binop .add (.var "data") (.var "pos")), (.binop .add (.var "data") (.var "len")), (.var "u1"), (.var "u2"), (.var "maxcount")])) (.ifElse (.binop .eq (.var "kind") (.int 2)) (.exprStmt (.call "ucs2lib_replace_1char_inplace" [(.binop .add (.var "data") (.var "pos")), (.binop .add (.var "data") (.var "len")), (.var "u1"), (.var "u2"), (.var "maxcount")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "ucs4lib_replace_1char_inplace" [(.binop .add (.var "data") (.var "pos")), (.binop .add (.var "data") (.var "len")), (.var "u1"), (.var "u2"), (.var "maxcount")])))))))) }

def c_Objects_unicodeobject_c_replace_1char_inplace_L10552_spec : Prop :=
  ∀ (h : CHeap) (o_u : Nat) (a_pos : CVal) (a_u1 : CVal) (a_u2 : CVal) (a_maxcount : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_u "state") "kind") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).fields = ((defaultCEnv "ucs1lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).exc = ((defaultCEnv "ucs1lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_u "state") "kind") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_u "state") "kind") (CVal.int 2))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).fields = ((defaultCEnv "ucs2lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).exc = ((defaultCEnv "ucs2lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_u "state") "kind") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_u "state") "kind") (CVal.int 2))).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).fields = ((defaultCEnv "ucs4lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn [(CVal.ptr o_u), a_pos, a_u1, a_u2, a_maxcount] h).exc = ((defaultCEnv "ucs4lib_replace_1char_inplace" [(evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 a_pos), (evalBinOp .add (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).1 (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).1), a_u1, a_u2, a_maxcount] (defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_u)] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_u)] h).2).2).2).exc))

theorem c_Objects_unicodeobject_c_replace_1char_inplace_L10552_thm : c_Objects_unicodeobject_c_replace_1char_inplace_L10552_spec := by unfold c_Objects_unicodeobject_c_replace_1char_inplace_L10552_spec c_Objects_unicodeobject_c_replace_1char_inplace_L10552_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:11089-11103` (`PyUnicode_Equal`). -/
def c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn : CFunc :=
  { name := "PyUnicode_Equal"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11089
    lineEnd := 11103
    params := ["str1", "str2"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "str1")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "first argument must be str, not %T"), (.var "str1")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "str2")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "second argument must be str, not %T"), (.var "str2")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyUnicode_Equal" [(.var "str1"), (.var "str2")])))) }

def c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_spec : Prop :=
  ∀ (h : CHeap) (a_str1 : CVal) (a_str2 : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn [a_str1, a_str2] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn [a_str1, a_str2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).2).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn [a_str1, a_str2] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn [a_str1, a_str2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn [a_str1, a_str2] h = (defaultCEnv "_PyUnicode_Equal" [a_str1, a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str2] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_str1] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_str1] h).2).2).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_thm : c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_spec c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:12615-12624` (`PyUnicode_Replace`). -/
def c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_fn : CFunc :=
  { name := "PyUnicode_Replace"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12615
    lineEnd := 12624
    params := ["str", "substr", "replstr", "maxcount"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "str")]) (.int 0)) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "substr")]) (.int 0))) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "replstr")]) (.int 0))) (.ret (.int 0)) .nop) (.ret (.call "replace" [(.var "str"), (.var "substr"), (.var "replstr"), (.var "maxcount")]))) }

def c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_replstr : CVal) (a_maxcount : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0))) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_replstr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_fn [a_str, a_substr, a_replstr, a_maxcount] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0))) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_replstr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).2).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_fn [a_str, a_substr, a_replstr, a_maxcount] h = (defaultCEnv "replace" [a_str, a_substr, a_replstr, a_maxcount] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_replstr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_thm : c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_spec c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:12901-12913` (`unicode_split_impl`). -/
def c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn : CFunc :=
  { name := "unicode_split_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12901
    lineEnd := 12913
    params := ["self", "sep", "maxsplit"]
    body := (.seq (.ifElse (.binop .eq (.var "sep") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "split" [(.var "self"), (.int 0), (.var "maxsplit")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "sep")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "split" [(.var "self"), (.var "sep"), (.var "maxsplit")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "must be str or None, not %.100s"), (.field (.call "_Py_TYPE_impl" [(.var "sep")]) "tp_name")])) (.ret (.int 0))))) }

def c_Objects_unicodeobject_c_unicode_split_impl_L12901_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sep : CVal) (a_maxsplit : CVal),
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn [a_self, a_sep, a_maxsplit] h = (defaultCEnv "split" [a_self, (CVal.int 0), a_maxsplit] h).1)) ∧
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn [a_self, a_sep, a_maxsplit] h = (defaultCEnv "split" [a_self, a_sep, a_maxsplit] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).2).1)) ∧
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).1).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn [a_self, a_sep, a_maxsplit] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn [a_self, a_sep, a_maxsplit] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_unicode_split_impl_L12901_thm : c_Objects_unicodeobject_c_unicode_split_impl_L12901_spec := by unfold c_Objects_unicodeobject_c_unicode_split_impl_L12901_spec c_Objects_unicodeobject_c_unicode_split_impl_L12901_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:13081-13093` (`unicode_rsplit_impl`). -/
def c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn : CFunc :=
  { name := "unicode_rsplit_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13081
    lineEnd := 13093
    params := ["self", "sep", "maxsplit"]
    body := (.seq (.ifElse (.binop .eq (.var "sep") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "rsplit" [(.var "self"), (.int 0), (.var "maxsplit")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "sep")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "rsplit" [(.var "self"), (.var "sep"), (.var "maxsplit")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "must be str or None, not %.100s"), (.field (.call "_Py_TYPE_impl" [(.var "sep")]) "tp_name")])) (.ret (.int 0))))) }

def c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_sep : CVal) (a_maxsplit : CVal),
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn [a_self, a_sep, a_maxsplit] h = (defaultCEnv "rsplit" [a_self, (CVal.int 0), a_maxsplit] h).1)) ∧
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn [a_self, a_sep, a_maxsplit] h = (defaultCEnv "rsplit" [a_self, a_sep, a_maxsplit] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).2).1)) ∧
    (((evalBinOp .eq a_sep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_sep] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_sep] h).2).1).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn [a_self, a_sep, a_maxsplit] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn [a_self, a_sep, a_maxsplit] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_thm : c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_spec := by unfold c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_spec c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:13504-13519` (`unicode___format___impl`). -/
def c_Objects_unicodeobject_c_unicode___format___impl_L13504_fn : CFunc :=
  { name := "unicode___format___impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13504
    lineEnd := 13519
    params := ["self", "format_spec"]
    body := (.seq (.exprStmt (.call "_PyUnicodeWriter_Init" [(.unop .addr (.var "writer"))])) (.seq (.callAssign "ret" "_PyUnicode_FormatAdvancedWriter" [(.unop .addr (.var "writer")), (.var "self"), (.var "format_spec"), (.int 0), (.call "PyUnicode_GET_LENGTH" [(.var "format_spec")])]) (.seq (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_PyUnicodeWriter_Dealloc" [(.unop .addr (.var "writer"))])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicodeWriter_Finish" [(.unop .addr (.var "writer"))]))))) }

def c_Objects_unicodeobject_c_unicode___format___impl_L13504_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_format_spec : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyUnicode_FormatAdvancedWriter" [(evalUnOp .addr CVal.null), a_self, a_format_spec, (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode___format___impl_L13504_fn [a_self, a_format_spec] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyUnicode_FormatAdvancedWriter" [(evalUnOp .addr CVal.null), a_self, a_format_spec, (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode___format___impl_L13504_fn [a_self, a_format_spec] h = (defaultCEnv "_PyUnicodeWriter_Finish" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyUnicode_FormatAdvancedWriter" [(evalUnOp .addr CVal.null), a_self, a_format_spec, (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Objects_unicodeobject_c_unicode___format___impl_L13504_thm : c_Objects_unicodeobject_c_unicode___format___impl_L13504_spec := by unfold c_Objects_unicodeobject_c_unicode___format___impl_L13504_spec c_Objects_unicodeobject_c_unicode___format___impl_L13504_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:14280-14287` (`can_immortalize_safely`). -/
def c_Objects_unicodeobject_c_can_immortalize_safely_L14280_fn : CFunc :=
  { name := "can_immortalize_safely"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 14280
    lineEnd := 14287
    params := ["s"]
    body := (.seq (.ifElse (.binop .or (.call "_Py_IsOwnedByCurrentThread" [(.var "s")]) (.call "_Py_IsImmortal" [(.var "s")])) (.ret (.int 1)) .nop) (.seq (.callAssign "shared" "_Py_atomic_load_ssize" [(.unop .addr (.field (.var "s") "ob_ref_shared"))]) (.ret (.call "_Py_REF_IS_MERGED" [(.var "shared")])))) }

def c_Objects_unicodeobject_c_can_immortalize_safely_L14280_spec : Prop :=
  ∀ (h : CHeap) (o_s : Nat),
    (((evalBinOp .or (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).1 (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_can_immortalize_safely_L14280_fn [(CVal.ptr o_s)] h = (CVal.int 1))) ∧
    (((evalBinOp .or (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).1 (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_can_immortalize_safely_L14280_fn [(CVal.ptr o_s)] h = (defaultCEnv "_Py_REF_IS_MERGED" [(defaultCEnv "_Py_atomic_load_ssize" [(evalUnOp .addr ((defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).2.fields o_s "ob_ref_shared"))] (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).2).1] (defaultCEnv "_Py_atomic_load_ssize" [(evalUnOp .addr ((defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).2.fields o_s "ob_ref_shared"))] (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_s)] (defaultCEnv "_Py_IsOwnedByCurrentThread" [(CVal.ptr o_s)] h).2).2).2).1))

theorem c_Objects_unicodeobject_c_can_immortalize_safely_L14280_thm : c_Objects_unicodeobject_c_can_immortalize_safely_L14280_spec := by unfold c_Objects_unicodeobject_c_can_immortalize_safely_L14280_spec c_Objects_unicodeobject_c_can_immortalize_safely_L14280_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:202-206` (`_PyUnicode_GetEmpty`). -/
def c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_fn : CFunc :=
  { name := "_PyUnicode_GetEmpty"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 202
    lineEnd := 206
    params := []
    body := (.ret (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_empty") "_ascii") "ob_base"))) }

def c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_fn [] h = (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_empty") "_ascii") "ob_base"))

theorem c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_thm : c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_spec c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:223-227` (`_PyUnicode_InternedSize`). -/
def c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_fn : CFunc :=
  { name := "_PyUnicode_InternedSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 223
    lineEnd := 227
    params := []
    body := (.seq (.callAssign "dict" "get_interned_dict" [(.call "_PyInterpreterState_GET" [])]) (.ret (.binop .add (.call "_Py_hashtable_len" [(.field (.field (.var "_PyRuntime") "cached_objects") "interned_strings")]) (.call "PyDict_GET_SIZE" [(.var "dict")])))) }

def c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_fn [] h).fields = ((defaultCEnv "PyDict_GET_SIZE" [(defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_Py_hashtable_len" [(fieldVal (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (fieldVal (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 CVal.null "cached_objects") "interned_strings")] (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_fn [] h).exc = ((defaultCEnv "PyDict_GET_SIZE" [(defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_Py_hashtable_len" [(fieldVal (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (fieldVal (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 CVal.null "cached_objects") "interned_strings")] (defaultCEnv "get_interned_dict" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).2).exc

theorem c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_thm : c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_spec c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:1748-1766` (`_PyUnicode_IsModifiable`). -/
def c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn : CFunc :=
  { name := "_PyUnicode_IsModifiable"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1748
    lineEnd := 1766
    params := ["unicode"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "unicode"), (.unop .addr (.var "PyUnicode_Type"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "_PyObject_IsUniquelyReferenced" [(.var "unicode")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "PyUnstable_Unicode_GET_CACHED_HASH" [(.var "unicode")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyUnicode_CHECK_INTERNED" [(.var "unicode")]) (.ret (.int 0)) .nop) (.ret (.int 1))))))) }

def c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_unicode] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_unicode] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((defaultCEnv "PyUnicode_CHECK_INTERNED" [a_unicode] (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_unicode] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).2).2).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_unicode] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((defaultCEnv "PyUnicode_CHECK_INTERNED" [a_unicode] (defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [a_unicode] (defaultCEnv "_PyObject_IsUniquelyReferenced" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).2).2).1).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn [a_unicode] h = (CVal.int 1)))

theorem c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_thm : c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_spec c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:1827-1831` (`get_latin1_char`). -/
def c_Objects_unicodeobject_c_get_latin1_char_L1827_fn : CFunc :=
  { name := "get_latin1_char"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1827
    lineEnd := 1831
    params := ["ch"]
    body := (.seq (.assignLocal "o" (.ite (.binop .lt (.var "ch") (.int 128)) (.unop .addr (.index (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "ascii") (.var "ch"))) (.unop .addr (.index (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "latin1") (.binop .sub (.var "ch") (.int 128)))))) (.ret (.var "o"))) }

def c_Objects_unicodeobject_c_get_latin1_char_L1827_spec : Prop :=
  ∀ (h : CHeap) (i_ch : Int),
    callCFuncRet c_Objects_unicodeobject_c_get_latin1_char_L1827_fn [(CVal.int i_ch)] h = (if ((evalBinOp .lt (CVal.int i_ch) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "ascii") (CVal.int i_ch))), h) else ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "latin1") (evalBinOp .sub (CVal.int i_ch) (CVal.int 128)))), h)).1

theorem c_Objects_unicodeobject_c_get_latin1_char_L1827_thm : c_Objects_unicodeobject_c_get_latin1_char_L1827_spec := by unfold c_Objects_unicodeobject_c_get_latin1_char_L1827_spec c_Objects_unicodeobject_c_get_latin1_char_L1827_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:2334-2351` (`PyUnicode_FromKindAndData`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn : CFunc :=
  { name := "PyUnicode_FromKindAndData"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2334
    lineEnd := 2351
    params := ["kind", "buffer", "size"]
    body := (.seq (.ifElse (.binop .lt (.var "size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "size must be positive")])) (.ret (.int 0))) .nop) (.switch (.var "kind") [(1, (.ret (.call "_PyUnicode_FromUCS1" [(.var "buffer"), (.var "size")]))), (2, (.ret (.call "_PyUnicode_FromUCS2" [(.var "buffer"), (.var "size")]))), (4, (.ret (.call "_PyUnicode_FromUCS4" [(.var "buffer"), (.var "size")])))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "invalid kind")])) (.ret (.int 0))))) }

def c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int) (a_buffer : CVal) (a_size : CVal),
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → i_kind = 1 → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h = (defaultCEnv "_PyUnicode_FromUCS1" [a_buffer, a_size] h).1)) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → i_kind = 2 → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h = (defaultCEnv "_PyUnicode_FromUCS2" [a_buffer, a_size] h).1)) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → i_kind = 4 → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h = (defaultCEnv "_PyUnicode_FromUCS4" [a_buffer, a_size] h).1)) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → (i_kind == 1) = false → (i_kind == 2) = false → (i_kind == 4) = false → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn [(CVal.int i_kind), a_buffer, a_size] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_thm : c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_spec c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_fn; c_wp_ext

/-- Mirror of `Objects/unicodeobject.c:3388-3407` (`_PyUnicode_WideCharString_Converter`). -/
def c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn : CFunc :=
  { name := "_PyUnicode_WideCharString_Converter"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3388
    lineEnd := 3407
    params := ["obj", "ptr"]
    body := (.seq (.assignLocal "p" (.var "ptr")) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.unop .deref (.var "p"))])) (.seq (.exprStmt (.int 0)) (.ret (.int 1)))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.exprStmt (.call "PyUnicode_AsWideCharString" [(.var "obj"), (.int 0)])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 131072)))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument must be str, not %.50s"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0)))))) }

def c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_ptr : CVal),
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn [a_obj, a_ptr] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn [a_obj, a_ptr] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn [a_obj, a_ptr] h = (CVal.int 131072))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn [a_obj, a_ptr] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn [a_obj, a_ptr] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_thm : c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_spec c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:4854-4866` (`pickler_get_optional_attr`). -/
def c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn : CFunc :=
  { name := "pickler_get_optional_attr"
    pyFile := "Modules/_pickle.c"
    lineStart := 4854
    lineEnd := 4866
    params := ["self", "name", "result"]
    body := (.seq (.ifElse (.binop .eq (.field (.call "__cwp_Py_TYPE" [(.var "self")]) "tp_getattro") (.var "Pickler_getattr")) (.seq (.exprStmt (.call "_PyObject_GenericGetAttrWithDict" [(.var "self"), (.var "name"), (.int 0), (.int 1)])) (.seq (.ifElse (.binop .ne (.unop .deref (.var "result")) (.int 0)) (.ret (.int 1)) .nop) (.ret (.ite (.call "PyErr_Occurred" []) (.unop .neg (.int 1)) (.int 0))))) .nop) (.ret (.call "PyObject_GetOptionalAttr" [(.var "self"), (.var "name"), (.var "result")]))) }

def c_Modules__pickle_c_pickler_get_optional_attr_L4854_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_name : CVal) (a_result : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "__type__") "tp_getattro") CVal.null)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn [(CVal.ptr o_self), a_name, a_result] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "__type__") "tp_getattro") CVal.null)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn [(CVal.ptr o_self), a_name, a_result] h = (if ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_GenericGetAttrWithDict" [(CVal.ptr o_self), a_name, (CVal.int 0), (CVal.int 1)] h).2).1).truthy then ((evalUnOp .neg (CVal.int 1)), (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_GenericGetAttrWithDict" [(CVal.ptr o_self), a_name, (CVal.int 0), (CVal.int 1)] h).2).2) else ((CVal.int 0), (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_GenericGetAttrWithDict" [(CVal.ptr o_self), a_name, (CVal.int 0), (CVal.int 1)] h).2).2)).1)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "__type__") "tp_getattro") CVal.null)).truthy = false → (callCFuncRet c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn [(CVal.ptr o_self), a_name, a_result] h = (defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_self), a_name, a_result] h).1))

theorem c_Modules__pickle_c_pickler_get_optional_attr_L4854_thm : c_Modules__pickle_c_pickler_get_optional_attr_L4854_spec := by unfold c_Modules__pickle_c_pickler_get_optional_attr_L4854_spec c_Modules__pickle_c_pickler_get_optional_attr_L4854_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:5202-5208` (`_pickle_PicklerMemoProxy_clear_impl`). -/
def c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_fn : CFunc :=
  { name := "_pickle_PicklerMemoProxy_clear_impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 5202
    lineEnd := 5208
    params := ["self"]
    body := (.seq (.ifElse (.field (.field (.var "self") "pickler") "memo") (.exprStmt (.call "PyMemoTable_Clear" [(.field (.field (.var "self") "pickler") "memo")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((fieldVal h (h.fields o_self "pickler") "memo")).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" []))) ∧
    (((fieldVal h (h.fields o_self "pickler") "memo")).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_thm : c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_spec := by unfold c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_spec c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-decimal-decimal-c-init-basic-context-L1602"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["init_basic_context"]
    statement := "init_basic_context satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:1602-1612"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_init_basic_context_L1602_spec
    thm := some ``c_Modules__decimal__decimal_c_init_basic_context_L1602_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-copy-L1672"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_copy"]
    statement := "context_copy satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1672-1686"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_copy_L1672_spec
    thm := some ``c_Modules__decimal__decimal_c_context_copy_L1672_thm },
  { id := "c-wp-Modules-decimal-decimal-c-ctxmanager-restore-global-L2166"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["ctxmanager_restore_global"]
    statement := "ctxmanager_restore_global satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2166-2177"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_spec
    thm := some ``c_Modules__decimal__decimal_c_ctxmanager_restore_global_L2166_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromCString-L2328"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromCString"]
    statement := "PyDecType_FromCString satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2328-2346"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromCString_L2328_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-settriple-L2420"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_dec_settriple"]
    statement := "_dec_settriple satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:2420-2438"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__dec_settriple_L2420_spec
    thm := some ``c_Modules__decimal__decimal_c__dec_settriple_L2420_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromSsizeExact-L2463"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromSsizeExact"]
    statement := "PyDecType_FromSsizeExact satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2463-2483"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromSsizeExact_L2463_thm },
  { id := "c-wp-Modules-decimal-decimal-c-sequence-as-tuple-L2765"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["sequence_as_tuple"]
    statement := "sequence_as_tuple satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2765-2776"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_spec
    thm := some ``c_Modules__decimal__decimal_c_sequence_as_tuple_L2765_thm },
  { id := "c-wp-Python-crossinterp-c-enter-session-L2580"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_enter_session"]
    statement := "_enter_session satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:2580-2610"
    status := .proven
    prop := ``c_Python_crossinterp_c__enter_session_L2580_spec
    thm := some ``c_Python_crossinterp_c__enter_session_L2580_thm },
  { id := "c-wp-Python-crossinterp-c-Py-xi-state-fini-L3166"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_xi_state_fini"]
    statement := "_Py_xi_state_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:3166-3182"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_xi_state_fini_L3166_spec
    thm := some ``c_Python_crossinterp_c__Py_xi_state_fini_L3166_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-Fini-L3223"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_Fini"]
    statement := "_PyXI_Fini satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:3223-3240"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_Fini_L3223_spec
    thm := some ``c_Python_crossinterp_c__PyXI_Fini_L3223_thm },
  { id := "c-wp-Modules-decimal-decimal-c-value-error-int-L374"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["value_error_int"]
    statement := "value_error_int satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_decimal/_decimal.c:374-378"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_value_error_int_L374_spec
    thm := some ``c_Modules__decimal__decimal_c_value_error_int_L374_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-copy-abs-impl-L5202"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_copy_abs_impl"]
    statement := "_decimal_Decimal_copy_abs_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5202-5221"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_abs_impl_L5202_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-copy-negate-impl-L5233"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_copy_negate_impl"]
    statement := "_decimal_Decimal_copy_negate_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5233-5252"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_copy_negate_impl_L5233_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-complex-impl-L5754"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal___complex___impl"]
    statement := "_decimal_Decimal___complex___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5754-5772"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal___complex___impl_L5754_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-hash-L5935"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_hash"]
    statement := "dec_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5935-5943"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_hash_L5935_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_hash_L5935_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-canonical-impl-L7021"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_canonical_impl"]
    statement := "_decimal_Context_canonical_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7021-7033"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_canonical_impl_L7021_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-number-class-impl-L7159"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_number_class_impl"]
    statement := "_decimal_Context_number_class_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7159-7172"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_number_class_impl_L7159_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromObject-L3448"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromObject"]
    statement := "PyUnicode_FromObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:3448-3464"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromObject_L3448_thm },
  { id := "c-wp-Objects-unicodeobject-c-anylib-find-L10519"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["anylib_find"]
    statement := "anylib_find satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unicodeobject.c:10519-10534"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_anylib_find_L10519_spec
    thm := some ``c_Objects_unicodeobject_c_anylib_find_L10519_thm },
  { id := "c-wp-Objects-unicodeobject-c-anylib-count-L10537"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["anylib_count"]
    statement := "anylib_count satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unicodeobject.c:10537-10549"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_anylib_count_L10537_spec
    thm := some ``c_Objects_unicodeobject_c_anylib_count_L10537_thm },
  { id := "c-wp-Objects-unicodeobject-c-replace-1char-inplace-L10552"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["replace_1char_inplace"]
    statement := "replace_1char_inplace satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:10552-10574"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_replace_1char_inplace_L10552_spec
    thm := some ``c_Objects_unicodeobject_c_replace_1char_inplace_L10552_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Equal-L11089"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Equal"]
    statement := "PyUnicode_Equal satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:11089-11103"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Equal_L11089_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Replace-L12615"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Replace"]
    statement := "PyUnicode_Replace satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:12615-12624"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Replace_L12615_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-split-impl-L12901"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_split_impl"]
    statement := "unicode_split_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:12901-12913"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_split_impl_L12901_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_split_impl_L12901_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-rsplit-impl-L13081"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_rsplit_impl"]
    statement := "unicode_rsplit_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:13081-13093"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_rsplit_impl_L13081_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-format-impl-L13504"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode___format___impl"]
    statement := "unicode___format___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:13504-13519"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode___format___impl_L13504_spec
    thm := some ``c_Objects_unicodeobject_c_unicode___format___impl_L13504_thm },
  { id := "c-wp-Objects-unicodeobject-c-can-immortalize-safely-L14280"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["can_immortalize_safely"]
    statement := "can_immortalize_safely satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:14280-14287"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_can_immortalize_safely_L14280_spec
    thm := some ``c_Objects_unicodeobject_c_can_immortalize_safely_L14280_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-GetEmpty-L202"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_GetEmpty"]
    statement := "_PyUnicode_GetEmpty satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:202-206"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_GetEmpty_L202_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-InternedSize-L223"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_InternedSize"]
    statement := "_PyUnicode_InternedSize satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicodeobject.c:223-227"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_InternedSize_L223_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-IsModifiable-L1748"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_IsModifiable"]
    statement := "_PyUnicode_IsModifiable satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unicodeobject.c:1748-1766"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_IsModifiable_L1748_thm },
  { id := "c-wp-Objects-unicodeobject-c-get-latin1-char-L1827"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["get_latin1_char"]
    statement := "get_latin1_char satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:1827-1831"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_get_latin1_char_L1827_spec
    thm := some ``c_Objects_unicodeobject_c_get_latin1_char_L1827_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromKindAndData-L2334"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromKindAndData"]
    statement := "PyUnicode_FromKindAndData satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unicodeobject.c:2334-2351"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromKindAndData_L2334_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-WideCharString-Converter-L3388"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_WideCharString_Converter"]
    statement := "_PyUnicode_WideCharString_Converter satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unicodeobject.c:3388-3407"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_WideCharString_Converter_L3388_thm },
  { id := "c-wp-Modules-pickle-c-pickler-get-optional-attr-L4854"
    pyFile := "Modules/_pickle.c"
    pyFns := ["pickler_get_optional_attr"]
    statement := "pickler_get_optional_attr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:4854-4866"
    status := .proven
    prop := ``c_Modules__pickle_c_pickler_get_optional_attr_L4854_spec
    thm := some ``c_Modules__pickle_c_pickler_get_optional_attr_L4854_thm },
  { id := "c-wp-Modules-pickle-c-pickle-PicklerMemoProxy-clear-impl-L5202"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_PicklerMemoProxy_clear_impl"]
    statement := "_pickle_PicklerMemoProxy_clear_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:5202-5208"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_spec
    thm := some ``c_Modules__pickle_c__pickle_PicklerMemoProxy_clear_impl_L5202_thm }
]

end PyLean.CWP.CWave20b
