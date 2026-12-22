import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_decimal/_decimal.c:1932-1948` (`init_current_context`). -/
def c_Modules__decimal__decimal_c_init_current_context_L1932_fn : CFunc :=
  { name := "init_current_context"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1932
    lineEnd := 1948
    params := ["state"]
    body := (.seq (.callAssign "tl_context" "context_copy" [(.var "state"), (.field (.var "state") "default_context_template")]) (.seq (.ifElse (.binop .eq (.var "tl_context") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.unop .addr (.field (.var "tl_context") "ctx")) "status" (.int 0)) (.seq (.callAssign "tok" "PyContextVar_Set" [(.field (.var "state") "current_context_var"), (.var "tl_context")]) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tl_context")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tok")])) (.ret (.var "tl_context")))))))) }

def c_Modules__decimal__decimal_c_init_current_context_L1932_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "context_copy" [(CVal.ptr o_state), (h.fields o_state "default_context_template")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_init_current_context_L1932_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "context_copy" [(CVal.ptr o_state), (h.fields o_state "default_context_template")] h; let s_2 := defaultCEnv "PyContextVar_Set" [((setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 s_1.1 "ctx")) "status" (CVal.int 0)).fields o_state "current_context_var"), s_1.1] (setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 s_1.1 "ctx")) "status" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_init_current_context_L1932_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "context_copy" [(CVal.ptr o_state), (h.fields o_state "default_context_template")] h; let s_2 := defaultCEnv "PyContextVar_Set" [((setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 s_1.1 "ctx")) "status" (CVal.int 0)).fields o_state "current_context_var"), s_1.1] (setFieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 s_1.1 "ctx")) "status" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_init_current_context_L1932_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules__decimal__decimal_c_init_current_context_L1932_thm : c_Modules__decimal__decimal_c_init_current_context_L1932_spec := by unfold c_Modules__decimal__decimal_c_init_current_context_L1932_spec c_Modules__decimal__decimal_c_init_current_context_L1932_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2152-2163` (`ctxmanager_set_local`). -/
def c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_fn : CFunc :=
  { name := "ctxmanager_set_local"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2152
    lineEnd := 2163
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "ret" "PyDec_SetCurrentContext" [(.call "PyType_GetModule" [(.call "_Py_TYPE_impl" [(.var "self")])]), (.field (.var "self") "local")]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ret")])) (.ret (.call "_Py_NewRef" [(.field (.var "self") "local")])))))) }

def c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyType_GetModule" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDec_SetCurrentContext" [s_2.1, (s_2.2.fields o_op "local")] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyType_GetModule" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDec_SetCurrentContext" [s_2.1, (s_2.2.fields o_op "local")] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(s_4.2.fields o_op "local")] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_fn [(CVal.ptr o_op), a__unused_dummy] h = s_5.1)))

theorem c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_thm : c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_spec := by unfold c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_spec c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2209-2237` (`PyDecType_New`). -/
def c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn : CFunc :=
  { name := "PyDecType_New"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2209
    lineEnd := 2237
    params := ["state", "type"]
    body := (.seq (.ifElse (.binop .eq (.var "type") (.field (.var "state") "PyDec_Type")) (.callAssign "dec" "_PyObject_GC_New" [(.field (.var "state") "PyDec_Type")]) (.callAssign "dec" "tp_alloc" [(.var "type"), (.int 0)])) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "dec") "hash" (.unop .neg (.int 1))) (.seq (.exprStmt (.binop .bor (.int 16) (.int 32))) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 4)) (.seq (.exprStmt (.opaque "RecoveryExpr" [])) (.seq (.ifElse (.binop .eq (.var "type") (.field (.var "state") "PyDec_Type")) (.exprStmt (.call "PyObject_GC_Track" [(.var "dec")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "dec"))))))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_New_L2209_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_type : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "PyDec_Type")] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "PyDec_Type")] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_type ((setFieldVal s_1.2 s_1.1 "hash" (evalUnOp .neg (CVal.int 1))).fields o_state "PyDec_Type"))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "PyDec_Type")] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_type ((setFieldVal s_1.2 s_1.1 "hash" (evalUnOp .neg (CVal.int 1))).fields o_state "PyDec_Type"))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_type ((setFieldVal s_1.2 s_1.1 "hash" (evalUnOp .neg (CVal.int 1))).fields o_state "PyDec_Type"))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq a_type (h.fields o_state "PyDec_Type"))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_type ((setFieldVal s_1.2 s_1.1 "hash" (evalUnOp .neg (CVal.int 1))).fields o_state "PyDec_Type"))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn [(CVal.ptr o_state), a_type] h = s_1.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_New_L2209_thm : c_Modules__decimal__decimal_c_PyDecType_New_L2209_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_New_L2209_spec c_Modules__decimal__decimal_c_PyDecType_New_L2209_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2442-2459` (`PyDecType_FromSsize`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_fn : CFunc :=
  { name := "PyDecType_FromSsize"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2442
    lineEnd := 2459
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "dec" "PyDecType_New" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "indirect_call" [(.unop .addr (.opaque "RecoveryExpr" [])), (.opaque "RecoveryExpr" []), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec")))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_fn [a_type, a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_1.2; let s_3 := defaultCEnv "indirect_call" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (CVal.opaque "RecoveryExpr" []), (evalUnOp .addr (s_2.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_fn [a_type, a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_1.2; let s_3 := defaultCEnv "indirect_call" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (CVal.opaque "RecoveryExpr" []), (evalUnOp .addr (s_2.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_fn [a_type, a_v, (CVal.ptr o_context)] h = s_2.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_thm : c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_spec c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2534-2556` (`PyDecType_FromLong`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn : CFunc :=
  { name := "PyDecType_FromLong"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2534
    lineEnd := 2556
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be an integer")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "dec" "dec_from_long" [(.var "state"), (.var "type"), (.var "v"), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec")))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn [a_type, a_v, (CVal.ptr o_context)] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn [a_type, a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] s_2.2; let s_4 := defaultCEnv "dec_from_long" [s_3.1, a_type, a_v, (evalUnOp .addr (s_3.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn [a_type, a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] s_2.2; let s_4 := defaultCEnv "dec_from_long" [s_3.1, a_type, a_v, (evalUnOp .addr (s_3.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn [a_type, a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] s_2.2; let s_4 := defaultCEnv "dec_from_long" [s_3.1, a_type, a_v, (evalUnOp .addr (s_3.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn [a_type, a_v, (CVal.ptr o_context)] h = s_4.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_thm : c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_spec c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2561-2591` (`PyDecType_FromLongExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn : CFunc :=
  { name := "PyDecType_FromLongExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2561
    lineEnd := 2591
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be an integer")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_maxcontext" [(.unop .addr (.var "maxctx"))])) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "dec" "dec_from_long" [(.var "state"), (.var "type"), (.var "v"), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .band (.var "status") (.binop .bor (.binop .bor (.int 64) (.int 4096)) (.int 1))) (.exprStmt (.call "mpd_seterror" [(.unop .addr (.opaque "RecoveryExpr" [])), (.int 256), (.unop .addr (.var "status"))])) .nop) (.seq (.assignLocal "status" (.binop .band (.var "status") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 2) (.int 8)) (.int 16)) (.int 32)) (.int 128)) (.int 256)) (.int 512)) (.int 4)))) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec"))))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn [a_type, a_v, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "mpd_maxcontext" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "get_module_state_from_ctx" [a_context] s_3.2; let s_5 := defaultCEnv "dec_from_long" [s_4.1, a_type, a_v, (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn [a_type, a_v, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_thm : c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_spec c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2740-2762` (`PyDecType_FromDecimalExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn : CFunc :=
  { name := "PyDecType_FromDecimalExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2740
    lineEnd := 2762
    params := ["type", "v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "type") (.field (.var "state") "PyDec_Type")) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.field (.var "state") "PyDec_Type")])) (.ret (.call "_Py_NewRef" [(.var "v")])) .nop) (.seq (.callAssign "dec" "PyDecType_New" [(.var "state"), (.var "type")]) (.seq (.ifElse (.binop .eq (.var "dec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qcopy" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dec")])) (.ret (.int 0))) .nop) (.ret (.var "dec"))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_v] s_2.2; (((evalBinOp .and (evalBinOp .eq a_type (fieldVal s_1.2 s_1.1 "PyDec_Type")) s_2.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn [a_type, a_v, a_context] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_2.2; (((evalBinOp .and (evalBinOp .eq a_type (fieldVal s_1.2 s_1.1 "PyDec_Type")) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_2.2; let s_4 := defaultCEnv "mpd_qcopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq a_type (fieldVal s_1.2 s_1.1 "PyDec_Type")) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_1.1, a_type] s_2.2; let s_4 := defaultCEnv "mpd_qcopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq a_type (fieldVal s_1.2 s_1.1 "PyDec_Type")) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn [a_type, a_v, a_context] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_thm : c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_spec c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2929-2952` (`PyDecType_FromSequence`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_fn : CFunc :=
  { name := "PyDecType_FromSequence"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2929
    lineEnd := 2952
    params := ["type", "v", "context"]
    body := (.seq (.callAssign "dectuple" "sequence_as_tuple" [(.var "v"), (.var "PyExc_TypeError"), (.str "argument must be a tuple or list")]) (.seq (.ifElse (.binop .eq (.var "dectuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "s" "dectuple_as_str" [(.var "dectuple")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dectuple")])) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dec" "PyDecType_FromCString" [(.var "type"), (.var "s"), (.var "context")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "s")])) (.ret (.var "dec"))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; let s_2 := defaultCEnv "dectuple_as_str" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; let s_2 := defaultCEnv "dectuple_as_str" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromCString" [a_type, s_2.1, a_context] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_fn [a_type, a_v, a_context] h = s_4.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_thm : c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_spec c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:2956-2979` (`PyDecType_FromSequenceExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_fn : CFunc :=
  { name := "PyDecType_FromSequenceExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 2956
    lineEnd := 2979
    params := ["type", "v", "context"]
    body := (.seq (.callAssign "dectuple" "sequence_as_tuple" [(.var "v"), (.var "PyExc_TypeError"), (.str "argument must be a tuple or list")]) (.seq (.ifElse (.binop .eq (.var "dectuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "s" "dectuple_as_str" [(.var "dectuple")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dectuple")])) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dec" "PyDecType_FromCStringExact" [(.var "type"), (.var "s"), (.var "context")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "s")])) (.ret (.var "dec"))))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; let s_2 := defaultCEnv "dectuple_as_str" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_fn [a_type, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sequence_as_tuple" [a_v, CVal.null, (CVal.str "argument must be a tuple or list")] h; let s_2 := defaultCEnv "dectuple_as_str" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromCStringExact" [a_type, s_2.1, a_context] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_fn [a_type, a_v, a_context] h = s_4.1)))

theorem c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_thm : c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_spec c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3038-3054` (`_decimal_Decimal_from_float_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_fn : CFunc :=
  { name := "_decimal_Decimal_from_float_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3038
    lineEnd := 3054
    params := ["type", "cls", "pyfloat"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.callAssign "result" "PyDecType_FromFloatExact" [(.field (.var "state") "PyDec_Type"), (.var "pyfloat"), (.var "context")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "type") (.field (.var "state") "PyDec_Type")) (.binop .ne (.var "result") (.int 0))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyObject_CallFunctionObjArgs" [(.var "type"), (.var "result"), (.int 0)])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_pyfloat : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_fn [a_type, a_cls, a_pyfloat] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromFloatExact" [(fieldVal s_3.2 s_1.1 "PyDec_Type"), a_pyfloat, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (fieldVal s_4.2 s_1.1 "PyDec_Type")) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_fn [a_type, a_cls, a_pyfloat] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromFloatExact" [(fieldVal s_3.2 s_1.1 "PyDec_Type"), a_pyfloat, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (fieldVal s_4.2 s_1.1 "PyDec_Type")) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_fn [a_type, a_cls, a_pyfloat] h = s_4.1)))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_thm : c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_spec c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3060-3083` (`PyDecType_FromNumberExact`). -/
def c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn : CFunc :=
  { name := "PyDecType_FromNumberExact"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3060
    lineEnd := 3083
    params := ["type", "cls", "v", "context"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDec_Type")]) (.ret (.call "PyDecType_FromDecimalExact" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.ret (.call "PyDecType_FromLongExact" [(.var "type"), (.var "v"), (.var "context")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.int 1024)]) (.ret (.int 0)) .nop) (.ret (.call "PyDecType_FromFloatExact" [(.var "type"), (.var "v"), (.var "context")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "conversion from %s to Decimal is not supported"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name")])) (.ret (.int 0)))))))) }

def c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_FromDecimalExact" [a_type, a_v, a_context] s_2.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; let s_5 := defaultCEnv "PyDecType_FromLongExact" [a_type, a_v, a_context] s_4.2; ((s_2.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 1024)] s_5.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = true → (s_6.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 1024)] s_5.2; let s_7 := defaultCEnv "PyDecType_FromFloatExact" [a_type, a_v, a_context] s_6.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = true → (s_6.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_v, (evalUnOp .addr CVal.null)] s_4.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = false → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn [a_type, a_cls, a_v, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_thm : c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_spec := by unfold c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_spec c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3106-3122` (`_decimal_Decimal_from_number_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_fn : CFunc :=
  { name := "_decimal_Decimal_from_number_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3106
    lineEnd := 3122
    params := ["type", "cls", "number"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.callAssign "result" "PyDecType_FromNumberExact" [(.field (.var "state") "PyDec_Type"), (.var "cls"), (.var "number"), (.var "context")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "type") (.field (.var "state") "PyDec_Type")) (.binop .ne (.var "result") (.int 0))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyObject_CallFunctionObjArgs" [(.var "type"), (.var "result"), (.int 0)])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_number : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_fn [a_type, a_cls, a_number] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromNumberExact" [(fieldVal s_3.2 s_1.1 "PyDec_Type"), a_cls, a_number, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (fieldVal s_4.2 s_1.1 "PyDec_Type")) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_fn [a_type, a_cls, a_number] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromNumberExact" [(fieldVal s_3.2 s_1.1 "PyDec_Type"), a_cls, a_number, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (fieldVal s_4.2 s_1.1 "PyDec_Type")) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_fn [a_type, a_cls, a_number] h = s_4.1)))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_thm : c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_spec c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3152-3176` (`dec_apply`). -/
def c_Modules__decimal__decimal_c_dec_apply_L3152_fn : CFunc :=
  { name := "dec_apply"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3152
    lineEnd := 3176
    params := ["v", "context"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "mpd_qcopy" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_qfinalize" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx")), (.unop .addr (.var "status"))])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))) }

def c_Modules__decimal__decimal_c_dec_apply_L3152_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_apply_L3152_fn [a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qcopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_apply_L3152_fn [a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qcopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "mpd_qfinalize" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (s_4.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_apply_L3152_fn [a_v, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_context)] h; let s_2 := defaultCEnv "PyDecType_New" [s_1.1, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qcopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "mpd_qfinalize" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (s_4.2.fields o_context "ctx")), (evalUnOp .addr (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [(CVal.ptr o_context), (CVal.int 0)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_apply_L3152_fn [a_v, (CVal.ptr o_context)] h = s_2.1)))

theorem c_Modules__decimal__decimal_c_dec_apply_L3152_thm : c_Modules__decimal__decimal_c_dec_apply_L3152_spec := by unfold c_Modules__decimal__decimal_c_dec_apply_L3152_spec c_Modules__decimal__decimal_c_dec_apply_L3152_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3280-3287` (`dec_new_impl`). -/
def c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn : CFunc :=
  { name := "dec_new_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3280
    lineEnd := 3287
    params := ["type", "value", "context"]
    body := (.seq (.callAssign "state" "get_module_state_by_def" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.ret (.call "PyDecType_FromObjectExact" [(.var "type"), (.var "value"), (.var "context")])))) }

def c_Modules__decimal__decimal_c_dec_new_impl_L3280_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_value : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "get_module_state_by_def" [a_type] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn [a_type, a_value, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_def" [a_type] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDecType_FromObjectExact" [a_type, a_value, s_2.1] s_3.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn [a_type, a_value, a_context] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_def" [a_type] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn [a_type, a_value, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn [a_type, a_value, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_def" [a_type] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; let s_3 := defaultCEnv "PyDecType_FromObjectExact" [a_type, a_value, a_context] s_2.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn [a_type, a_value, a_context] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_dec_new_impl_L3280_thm : c_Modules__decimal__decimal_c_dec_new_impl_L3280_spec := by unfold c_Modules__decimal__decimal_c_dec_new_impl_L3280_spec c_Modules__decimal__decimal_c_dec_new_impl_L3280_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3319-3344` (`convert_op`). -/
def c_Modules__decimal__decimal_c_convert_op_L3319_fn : CFunc :=
  { name := "convert_op"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3319
    lineEnd := 3344
    params := ["type_err", "conv", "v", "context"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "v"), (.field (.var "state") "PyDec_Type")]) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "v")])) (.ret (.int 1))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.exprStmt (.call "PyDecType_FromLongExact" [(.field (.var "state") "PyDec_Type"), (.var "v"), (.var "context")])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "conv")) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 1)))) .nop) (.seq (.ifElse (.var "type_err") (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "conversion from %s to Decimal is not supported"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name")])) (.exprStmt (.call "_Py_NewRef" [(.unop .addr (.var "_Py_NotImplementedStruct"))]))) (.ret (.int 0)))))) }

def c_Modules__decimal__decimal_c_convert_op_L3319_spec : Prop :=
  ∀ (h : CHeap) (a_type_err : CVal) (a_conv : CVal) (a_v : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_conv) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_conv) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (a_type_err).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [a_context] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_v, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (a_type_err).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_convert_op_L3319_fn [a_type_err, a_conv, a_v, a_context] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_convert_op_L3319_thm : c_Modules__decimal__decimal_c_convert_op_L3319_spec := by unfold c_Modules__decimal__decimal_c_convert_op_L3319_spec c_Modules__decimal__decimal_c_convert_op_L3319_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3410-3468` (`multiply_by_denominator`). -/
def c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn : CFunc :=
  { name := "multiply_by_denominator"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3410
    lineEnd := 3468
    params := ["v", "r", "context"]
    body := (.seq (.assignLocal "tmp" (.int 0)) (.seq (.assignLocal "denom" (.int 0)) (.seq (.assignLocal "status" (.int 0)) (.seq (.callAssign "tmp" "PyObject_GetAttrString" [(.var "r"), (.str "denominator")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "context")]) (.seq (.callAssign "denom" "PyDecType_FromLongExact" [(.field (.var "state") "PyDec_Type"), (.var "tmp"), (.var "context")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.seq (.ifElse (.binop .eq (.var "denom") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "vv" "mpd_qncopy" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.ifElse (.binop .eq (.var "vv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "denom")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "denom")])) (.seq (.exprStmt (.call "mpd_del" [(.var "vv")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "mpd_maxcontext" [(.unop .addr (.var "maxctx"))])) (.seq (.assignField (.var "vv") "exp" (.int 0)) (.seq (.exprStmt (.call "mpd_qmul" [(.unop .addr (.opaque "RecoveryExpr" [])), (.var "vv"), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "maxctx")), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.var "exp")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "denom")])) (.seq (.exprStmt (.call "mpd_del" [(.var "vv")])) (.seq (.ifElse (.var "status") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "exact conversion for comparison failed")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.ret (.var "result")))))))))))))))))))))) }

def c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_r : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_r, (CVal.str "denominator")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_r, (CVal.str "denominator")] h; let s_2 := defaultCEnv "get_module_state_from_ctx" [a_context] s_1.2; let s_3 := defaultCEnv "PyDecType_FromLongExact" [(fieldVal s_2.2 s_2.1 "PyDec_Type"), s_1.1, a_context] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_r, (CVal.str "denominator")] h; let s_2 := defaultCEnv "get_module_state_from_ctx" [a_context] s_1.2; let s_3 := defaultCEnv "PyDecType_FromLongExact" [(fieldVal s_2.2 s_2.1 "PyDec_Type"), s_1.1, a_context] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "mpd_qncopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_r, (CVal.str "denominator")] h; let s_2 := defaultCEnv "get_module_state_from_ctx" [a_context] s_1.2; let s_3 := defaultCEnv "PyDecType_FromLongExact" [(fieldVal s_2.2 s_2.1 "PyDec_Type"), s_1.1, a_context] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "mpd_qncopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_4.2; let s_6 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_5.2 s_2.1 "PyDec_Type")] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_r, (CVal.str "denominator")] h; let s_2 := defaultCEnv "get_module_state_from_ctx" [a_context] s_1.2; let s_3 := defaultCEnv "PyDecType_FromLongExact" [(fieldVal s_2.2 s_2.1 "PyDec_Type"), s_1.1, a_context] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "mpd_qncopy" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_4.2; let s_6 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_5.2 s_2.1 "PyDec_Type")] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn [a_v, a_r, a_context] h = s_6.1)))

theorem c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_thm : c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_spec := by unfold c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_spec c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3612-3627` (`dec_repr`). -/
def c_Modules__decimal__decimal_c_dec_repr_L3612_fn : CFunc :=
  { name := "dec_repr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3612
    lineEnd := 3627
    params := ["dec"]
    body := (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "dec")])]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.seq (.callAssign "cp" "mpd_to_sci" [(.unop .addr (.opaque "RecoveryExpr" [])), (.field (.var "context") "capitals")]) (.seq (.ifElse (.binop .eq (.var "cp") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "Decimal('%s')"), (.var "cp")]) (.seq (.exprStmt (.call "mpd_free" [(.var "cp")])) (.ret (.var "res")))))))) }

def c_Modules__decimal__decimal_c_dec_repr_L3612_spec : Prop :=
  ∀ (h : CHeap) (a_dec : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dec] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_context" [s_2.1] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_repr_L3612_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dec] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_3.1] s_3.2; let s_5 := defaultCEnv "mpd_to_sci" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (fieldVal s_4.2 s_3.1 "capitals")] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_dec_repr_L3612_fn [a_dec] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_dec_repr_L3612_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dec] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_3.1] s_3.2; let s_5 := defaultCEnv "mpd_to_sci" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (fieldVal s_4.2 s_3.1 "capitals")] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Decimal('%s')"), s_5.1] s_5.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_repr_L3612_fn [a_dec] h = s_6.1)))

theorem c_Modules__decimal__decimal_c_dec_repr_L3612_thm : c_Modules__decimal__decimal_c_dec_repr_L3612_spec := by unfold c_Modules__decimal__decimal_c_dec_repr_L3612_spec c_Modules__decimal__decimal_c_dec_repr_L3612_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:3680-3702` (`dict_get_item_string`). -/
def c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn : CFunc :=
  { name := "dict_get_item_string"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 3680
    lineEnd := 3702
    params := ["dict", "key", "valueobj", "valuestr"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.callAssign "keyobj" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "keyobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "value" "PyDict_GetItemWithError" [(.var "dict"), (.var "keyobj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keyobj")])) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "value" "PyUnicode_AsUTF8String" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.var "value")) (.seq (.exprStmt (.call "PyBytes_AS_STRING" [(.var "value")])) (.ret (.int 0)))))))))))) }

def c_Modules__decimal__decimal_c_dict_get_item_string_L3680_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal) (a_valueobj : CVal) (a_valuestr : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_key] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn [a_dict, a_key, a_valueobj, a_valuestr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_key] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn [a_dict, a_key, a_valueobj, a_valuestr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_key] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn [a_dict, a_key, a_valueobj, a_valuestr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_key] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8String" [s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn [a_dict, a_key, a_valueobj, a_valuestr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_key] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [a_dict, s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsUTF8String" [s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn [a_dict, a_key, a_valueobj, a_valuestr] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_dict_get_item_string_L3680_thm : c_Modules__decimal__decimal_c_dict_get_item_string_L3680_spec := by unfold c_Modules__decimal__decimal_c_dict_get_item_string_L3680_spec c_Modules__decimal__decimal_c_dict_get_item_string_L3680_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4212-4241` (`PyDec_AsFloat`). -/
def c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn : CFunc :=
  { name := "PyDec_AsFloat"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4212
    lineEnd := 4241
    params := ["dec"]
    body := (.seq (.ifElse (.call "mpd_isnan" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.ifElse (.call "mpd_issnan" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot convert signaling NaN to float")])) (.ret (.int 0))) .nop) (.ifElse (.call "mpd_isnegative" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.callAssign "s" "PyUnicode_FromString" [(.str "-nan")]) (.callAssign "s" "PyUnicode_FromString" [(.str "nan")]))) (.callAssign "s" "dec_str" [(.var "dec")])) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "f" "PyFloat_FromString" [(.var "s")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "s")])) (.ret (.var "f")))))) }

def c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_spec : Prop :=
  ∀ (h : CHeap) (a_dec : CVal),
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_issnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; ((s_1.1).truthy = true → (s_2.1).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_issnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "mpd_isnegative" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(CVal.str "-nan")] s_3.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_issnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "mpd_isnegative" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(CVal.str "-nan")] s_3.2; let s_5 := defaultCEnv "PyFloat_FromString" [s_4.1] s_4.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_issnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "mpd_isnegative" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(CVal.str "nan")] s_3.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "mpd_issnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "mpd_isnegative" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(CVal.str "nan")] s_3.2; let s_5 := defaultCEnv "PyFloat_FromString" [s_4.1] s_4.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → (s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "dec_str" [a_dec] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mpd_isnan" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] h; let s_2 := defaultCEnv "dec_str" [a_dec] s_1.2; let s_3 := defaultCEnv "PyFloat_FromString" [s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn [a_dec] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_thm : c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_spec := by unfold c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_spec c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:4612-4618` (`nm_dec_as_long`). -/
def c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_fn : CFunc :=
  { name := "nm_dec_as_long"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 4612
    lineEnd := 4618
    params := ["dec"]
    body := (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "dec")])]) (.seq (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ret (.call "dec_as_long" [(.var "dec"), (.var "context"), (.int 1)])))) }

def c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_spec : Prop :=
  ∀ (h : CHeap) (a_dec : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dec] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_context" [s_2.1] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_fn [a_dec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_dec] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_context" [s_2.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_3.1] s_3.2; let s_5 := defaultCEnv "dec_as_long" [a_dec, s_3.1, (CVal.int 1)] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_fn [a_dec] h = s_5.1)))

theorem c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_thm : c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_spec := by unfold c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_spec c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:5311-5322` (`_decimal_Decimal_number_class_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn : CFunc :=
  { name := "_decimal_Decimal_number_class_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5311
    lineEnd := 5322
    params := ["self", "cls", "context"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.callAssign "cp" "mpd_class" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.field (.var "context") "ctx"))]) (.ret (.call "PyUnicode_FromString" [(.var "cp")]))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (o_context : Nat),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn [a_self, a_cls, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "mpd_class" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (fieldVal s_3.2 s_2.1 "ctx"))] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromString" [s_4.1] s_4.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn [a_self, a_cls, (CVal.ptr o_context)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_context), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn [a_self, a_cls, (CVal.ptr o_context)] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn [a_self, a_cls, (CVal.ptr o_context)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_context), (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; let s_3 := defaultCEnv "mpd_class" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (s_2.2.fields o_context "ctx"))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [s_3.1] s_3.2; (((evalBinOp .eq (CVal.ptr o_context) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn [a_self, a_cls, (CVal.ptr o_context)] h = s_4.1)))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_thm : c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_spec c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:5339-5360` (`_decimal_Decimal_to_eng_string_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn : CFunc :=
  { name := "_decimal_Decimal_to_eng_string_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 5339
    lineEnd := 5360
    params := ["self", "cls", "context"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "context") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "context" "current_context" [(.var "state")]) (.seq (.ifElse (.binop .eq (.var "context") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "Py_DECREF" [(.var "context")])))) (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "context"), (.field (.var "state") "PyDecContext_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "optional argument must be a context")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_free" [(.var "s")])) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_context : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "current_context" [s_1.1] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_context, (fieldVal s_1.2 s_1.1 "PyDecContext_Type")] s_1.2; (((evalBinOp .eq a_context (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn [a_self, a_cls, a_context] h = CVal.null)))

theorem c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_thm : c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_spec := by unfold c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_spec c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:6012-6024` (`dec_imag`). -/
def c_Modules__decimal__decimal_c_dec_imag_L6012_fn : CFunc :=
  { name := "dec_imag"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6012
    lineEnd := 6024
    params := ["self", "_unused_closure"]
    body := (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "indirect_call" [(.var "result"), (.int 0), (.int 0), (.int 0)])) (.ret (.var "result")))))) }

def c_Modules__decimal__decimal_c_dec_imag_L6012_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_dec_imag_L6012_fn [a_self, a__unused_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_dec_imag_L6012_fn [a_self, a__unused_closure] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_dec_imag_L6012_thm : c_Modules__decimal__decimal_c_dec_imag_L6012_spec := by unfold c_Modules__decimal__decimal_c_dec_imag_L6012_spec c_Modules__decimal__decimal_c_dec_imag_L6012_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:6963-6975` (`_decimal_Context_is_canonical_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn : CFunc :=
  { name := "_decimal_Context_is_canonical_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 6963
    lineEnd := 6975
    params := ["context", "cls", "x"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "x"), (.field (.var "state") "PyDec_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must be a Decimal")])) (.ret (.int 0))) .nop) (.ret (.ite (.call "mpd_iscanonical" [(.unop .addr (.opaque "RecoveryExpr" []))]) (.call "incr_true" []) (.call "incr_false" []))))) }

def c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_x, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn [a_context, a_cls, a_x] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [a_x, (fieldVal s_1.2 s_1.1 "PyDec_Type")] s_1.2; let s_3 := defaultCEnv "mpd_iscanonical" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "incr_true" [] s_3.2; let s_5 := defaultCEnv "incr_false" [] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn [a_context, a_cls, a_x] h = (if (s_3.1).truthy then (s_4.1, s_4.2) else (s_5.1, s_5.2)).1)))

theorem c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_thm : c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_spec c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:7042-7065` (`_decimal_Context_copy_abs_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn : CFunc :=
  { name := "_decimal_Context_copy_abs_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7042
    lineEnd := 7065
    params := ["context", "cls", "x"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_qcopy_abs" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; let s_4 := defaultCEnv "mpd_qcopy_abs" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; let s_4 := defaultCEnv "mpd_qcopy_abs" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn [a_context, a_cls, a_x] h = s_3.1)))

theorem c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_thm : c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_spec c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:7091-7114` (`_decimal_Context_copy_negate_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn : CFunc :=
  { name := "_decimal_Context_copy_negate_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7091
    lineEnd := 7114
    params := ["context", "cls", "x"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "mpd_qcopy_negate" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; let s_4 := defaultCEnv "mpd_qcopy_negate" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn [a_context, a_cls, a_x] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "PyDecType_New" [s_2.1, (fieldVal s_2.2 s_2.1 "PyDec_Type")] s_2.2; let s_4 := defaultCEnv "mpd_qcopy_negate" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn [a_context, a_cls, a_x] h = s_3.1)))

theorem c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_thm : c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_spec c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:7275-7301` (`_decimal_Context_copy_sign_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn : CFunc :=
  { name := "_decimal_Context_copy_sign_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7275
    lineEnd := 7301
    params := ["context", "cls", "x", "y"]
    body := (.seq (.assignLocal "status" (.int 0)) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "y"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "result" "PyDecType_New" [(.var "state"), (.field (.var "state") "PyDec_Type")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "mpd_qcopy_sign" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.var "status"))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.seq (.ifElse (.call "dec_addstatus" [(.var "context"), (.var "status")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result")))))))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal) (a_y : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; let s_3 := defaultCEnv "PyType_GetModuleState" [a_cls] s_2.2; let s_4 := defaultCEnv "PyDecType_New" [s_3.1, (fieldVal s_3.2 s_3.1 "PyDec_Type")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; let s_3 := defaultCEnv "PyType_GetModuleState" [a_cls] s_2.2; let s_4 := defaultCEnv "PyDecType_New" [s_3.1, (fieldVal s_3.2 s_3.1 "PyDec_Type")] s_3.2; let s_5 := defaultCEnv "mpd_qcopy_sign" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [CVal.null] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [CVal.null] s_6.2; let s_8 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_7.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_8.1).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; let s_3 := defaultCEnv "PyType_GetModuleState" [a_cls] s_2.2; let s_4 := defaultCEnv "PyDecType_New" [s_3.1, (fieldVal s_3.2 s_3.1 "PyDec_Type")] s_3.2; let s_5 := defaultCEnv "mpd_qcopy_sign" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.int 0))] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [CVal.null] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [CVal.null] s_6.2; let s_8 := defaultCEnv "dec_addstatus" [a_context, (CVal.int 0)] s_7.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_8.1).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn [a_context, a_cls, a_x, a_y] h = s_4.1)))

theorem c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_thm : c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_spec c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:7447-7461` (`_decimal_Context_same_quantum_impl`). -/
def c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_fn : CFunc :=
  { name := "_decimal_Context_same_quantum_impl"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7447
    lineEnd := 7461
    params := ["context", "cls", "x", "y"]
    body := (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "a")), (.var "x"), (.var "context")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "convert_op" [(.int 1), (.unop .addr (.var "b")), (.var "y"), (.var "context")])) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .deref (.unop .addr (.var "a")))])) (.ret (.int 0))) .nop) (.seq (.assignLocal "result" (.ite (.call "mpd_same_quantum" [(.unop .addr (.opaque "RecoveryExpr" [])), (.unop .addr (.opaque "RecoveryExpr" []))]) (.call "incr_true" []) (.call "incr_false" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "a")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "b")])) (.ret (.var "result"))))))) }

def c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_cls : CVal) (a_x : CVal) (a_y : CVal),
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_fn [a_context, a_cls, a_x, a_y] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_x, a_context] h; let s_2 := defaultCEnv "convert_op" [(CVal.int 1), (evalUnOp .addr CVal.null), a_y, a_context] s_1.2; let s_3 := defaultCEnv "mpd_same_quantum" [(evalUnOp .addr (CVal.opaque "RecoveryExpr" [])), (evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_2.2; let s_4 := defaultCEnv "incr_true" [] s_3.2; let s_5 := defaultCEnv "incr_false" [] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_fn [a_context, a_cls, a_x, a_y] h = (if (s_3.1).truthy then (s_4.1, s_4.2) else (s_5.1, s_5.2)).1)))

theorem c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_thm : c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_spec := by unfold c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_spec c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:7592-7610` (`decimal_getattr`). -/
def c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn : CFunc :=
  { name := "decimal_getattr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 7592
    lineEnd := 7610
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__getattr__"), (.int 1), (.int 1), (.unop .addr (.var "name"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "__version__")])) (.seq (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "'__version__' is deprecated and slated for removal in Python 3.20"), (.int 1)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyUnicode_FromString" [(.str "1.70")]))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module 'decimal' has no attribute %R"), (.var "name")])) (.ret (.int 0))))) }

def c_Modules__decimal__decimal_c_decimal_getattr_L7592_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; let s_5 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "'__version__' is deprecated and slated for removal in Python 3.20"), (CVal.int 1)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; let s_5 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "'__version__' is deprecated and slated for removal in Python 3.20"), (CVal.int 1)] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromString" [(CVal.str "1.70")] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn [a_self, a_args] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = false → ((callCFuncHeap c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn [a_self, a_args] h).exc.isSome = true ∧ callCFuncRet c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn [a_self, a_args] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_decimal_getattr_L7592_thm : c_Modules__decimal__decimal_c_decimal_getattr_L7592_spec := by unfold c_Modules__decimal__decimal_c_decimal_getattr_L7592_spec c_Modules__decimal__decimal_c_decimal_getattr_L7592_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:419-430` (`flags_as_exception`). -/
def c_Modules__decimal__decimal_c_flags_as_exception_L419_fn (fuel : Nat) : CFunc :=
  { name := "flags_as_exception"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 419
    lineEnd := 430
    params := ["state", "flags"]
    body := (.seq (.seq (.assignLocal "cm" (.field (.var "state") "signal_map")) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.ifElse (.binop .band (.var "flags") (.field (.var "cm") "flag")) (.ret (.field (.var "cm") "ex")) .nop) (.assignLocal "cm" (.binop .add (.var "cm") (.int 1)))))) (.ret (.call "runtime_error_ptr" [(.str "internal error in flags_as_exception")]))) }

def c_Modules__decimal__decimal_c_flags_as_exception_L419_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_flags : CVal),
    (let s_1 := defaultCEnv "runtime_error_ptr" [(CVal.str "internal error in flags_as_exception")] h; (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_exception_L419_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .band a_flags (fieldVal h (h.fields o_state "signal_map") "flag"))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_exception_L419_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = (fieldVal h (h.fields o_state "signal_map") "ex"))) ∧
    (let s_1 := defaultCEnv "runtime_error_ptr" [(CVal.str "internal error in flags_as_exception")] h; (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .band a_flags (fieldVal h (h.fields o_state "signal_map") "flag"))).truthy = false → ((evalBinOp .ne (fieldVal h (evalBinOp .add (h.fields o_state "signal_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_flags_as_exception_L419_fn (fuel + 2)) [(CVal.ptr o_state), a_flags] h = s_1.1)))

theorem c_Modules__decimal__decimal_c_flags_as_exception_L419_thm : c_Modules__decimal__decimal_c_flags_as_exception_L419_spec := by unfold c_Modules__decimal__decimal_c_flags_as_exception_L419_spec c_Modules__decimal__decimal_c_flags_as_exception_L419_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:432-445` (`exception_as_flag`). -/
def c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel : Nat) : CFunc :=
  { name := "exception_as_flag"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 432
    lineEnd := 445
    params := ["state", "ex"]
    body := (.seq (.seq (.assignLocal "cm" (.field (.var "state") "signal_map")) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "cm") "ex") (.var "ex")) (.ret (.field (.var "cm") "flag")) .nop) (.assignLocal "cm" (.binop .add (.var "cm") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_KeyError"), (.var "invalid_signals_err")])) (.ret (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1))))) }

def c_Modules__decimal__decimal_c_exception_as_flag_L432_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_ex : CVal),
    (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel + 2)) [(CVal.ptr o_state), a_ex] h).exc.isSome = true ∧ callCFuncRet (c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel + 2)) [(CVal.ptr o_state), a_ex] h = (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal h (h.fields o_state "signal_map") "ex") a_ex)).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel + 2)) [(CVal.ptr o_state), a_ex] h = (fieldVal h (h.fields o_state "signal_map") "flag"))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_state "signal_map") "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal h (h.fields o_state "signal_map") "ex") a_ex)).truthy = false → ((evalBinOp .ne (fieldVal h (evalBinOp .add (h.fields o_state "signal_map") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel + 2)) [(CVal.ptr o_state), a_ex] h).exc.isSome = true ∧ callCFuncRet (c_Modules__decimal__decimal_c_exception_as_flag_L432_fn (fuel + 2)) [(CVal.ptr o_state), a_ex] h = (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1))))

theorem c_Modules__decimal__decimal_c_exception_as_flag_L432_thm : c_Modules__decimal__decimal_c_exception_as_flag_L432_spec := by unfold c_Modules__decimal__decimal_c_exception_as_flag_L432_spec c_Modules__decimal__decimal_c_exception_as_flag_L432_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:504-524` (`list_as_flags`). -/
def c_Modules__decimal__decimal_c_list_as_flags_L504_fn (fuel : Nat) : CFunc :=
  { name := "list_as_flags"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 504
    lineEnd := 524
    params := ["state", "list"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "n" "PyList_Size" [(.var "list")]) (.seq (.assignLocal "flags" (.int 0)) (.seq (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "n")) (.seq (.seq (.callAssign "item" "PyList_GetItem" [(.var "list"), (.var "j")]) (.seq (.callAssign "x" "exception_as_flag" [(.var "state"), (.var "item")]) (.seq (.ifElse (.binop .band (.var "x") (.binop .bor (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.binop .shl (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.int 1)))) (.ret (.var "x")) .nop) (.assignLocal "flags" (.binop .bor (.var "flags") (.var "x")))))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.ret (.var "flags")))))) }

def c_Modules__decimal__decimal_c_list_as_flags_L504_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_list : CVal),
    (let s_1 := defaultCEnv "PyList_Size" [a_list] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_list_as_flags_L504_fn (fuel + 2)) [a_state, a_list] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_Size" [a_list] h; let s_2 := defaultCEnv "PyList_GetItem" [a_list, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "exception_as_flag" [a_state, s_2.1] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_list_as_flags_L504_fn (fuel + 2)) [a_state, a_list] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyList_Size" [a_list] h; let s_2 := defaultCEnv "PyList_GetItem" [a_list, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "exception_as_flag" [a_state, s_2.1] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_list_as_flags_L504_fn (fuel + 2)) [a_state, a_list] h = (evalBinOp .bor (CVal.int 0) s_3.1))))

theorem c_Modules__decimal__decimal_c_list_as_flags_L504_thm : c_Modules__decimal__decimal_c_list_as_flags_L504_spec := by unfold c_Modules__decimal__decimal_c_list_as_flags_L504_spec c_Modules__decimal__decimal_c_list_as_flags_L504_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:642-659` (`getround`). -/
def c_Modules__decimal__decimal_c_getround_L642_fn (fuel : Nat) : CFunc :=
  { name := "getround"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 642
    lineEnd := 659
    params := ["state", "v"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.int 9) (.int 1))) (.seq (.ifElse (.binop .eq (.var "v") (.index (.field (.var "state") "round_map") (.var "i"))) (.ret (.var "i")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.int 9) (.int 1))) (.seq (.ifElse (.binop .eq (.call "PyUnicode_Compare" [(.var "v"), (.index (.field (.var "state") "round_map") (.var "i"))]) (.int 0)) (.ret (.var "i")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) (.ret (.call "type_error_int" [(.var "invalid_rounding_err")]))) }

def c_Modules__decimal__decimal_c_getround_L642_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_v : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; ((s_2.1).truthy = true → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (CVal.int 9) (CVal.int 1)))).truthy = true → ((evalBinOp .eq a_v (indexVal s_2.2 (s_2.2.fields o_state "round_map") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_getround_L642_fn (fuel + 2)) [(CVal.ptr o_state), a_v] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "type_error_int" [CVal.null] s_2.2; ((s_2.1).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_getround_L642_fn (fuel + 2)) [(CVal.ptr o_state), a_v] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_getround_L642_thm : c_Modules__decimal__decimal_c_getround_L642_spec := by unfold c_Modules__decimal__decimal_c_getround_L642_spec c_Modules__decimal__decimal_c_getround_L642_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:763-788` (`signaldict_repr`). -/
def c_Modules__decimal__decimal_c_signaldict_repr_L763_fn (fuel : Nat) : CFunc :=
  { name := "signaldict_repr"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 763
    lineEnd := 788
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "flags") (.int 0)) (.ret (.call "value_error_ptr" [(.var "INVALID_SIGNALDICT_ERROR_MSG")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "state" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .ne (.field (.var "cm") "name") (.int 0)) (.seq (.seq (.assignIndex (.var "n") (.var "i") (.field (.var "cm") "fqname")) (.assignIndex (.var "b") (.var "i") (.ite (.binop .band (.unop .deref (.field (.var "self") "flags")) (.field (.var "cm") "flag")) (.str "True") (.str "False")))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.ret (.call "PyUnicode_FromFormat" [(.str "{<class '%s'>:%s, <class '%s'>:%s, <class '%s'>:%s, <class '%s'>:%s, <class '%s'"), (.index (.var "n") (.int 0)), (.index (.var "b") (.int 0)), (.index (.var "n") (.int 1)), (.index (.var "b") (.int 1)), (.index (.var "n") (.int 2)), (.index (.var "b") (.int 2))])))))) }

def c_Modules__decimal__decimal_c_signaldict_repr_L763_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "value_error_ptr" [CVal.null] h; (((evalBinOp .eq (h.fields o_self "flags") (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__decimal__decimal_c_signaldict_repr_L763_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "{<class '%s'>:%s, <class '%s'>:%s, <class '%s'>:%s, <class '%s'>:%s, <class '%s'"), (indexVal s_2.2 CVal.null (CVal.int 0)), (indexVal s_2.2 CVal.null (CVal.int 0)), (indexVal s_2.2 CVal.null (CVal.int 1)), (indexVal s_2.2 CVal.null (CVal.int 1)), (indexVal s_2.2 CVal.null (CVal.int 2)), (indexVal s_2.2 CVal.null (CVal.int 2))] s_2.2; (((evalBinOp .eq (h.fields o_self "flags") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 CVal.null "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__decimal__decimal_c_signaldict_repr_L763_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Modules__decimal__decimal_c_signaldict_repr_L763_thm : c_Modules__decimal__decimal_c_signaldict_repr_L763_spec := by unfold c_Modules__decimal__decimal_c_signaldict_repr_L763_spec c_Modules__decimal__decimal_c_signaldict_repr_L763_fn; c_wp_loop

/-- Mirror of `Modules/_decimal/_decimal.c:1145-1161` (`context_settraps_list`). -/
def c_Modules__decimal__decimal_c_context_settraps_list_L1145_fn : CFunc :=
  { name := "context_settraps_list"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1145
    lineEnd := 1161
    params := ["self", "value"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.seq (.callAssign "flags" "list_as_flags" [(.var "state"), (.var "value")]) (.seq (.ifElse (.binop .band (.var "flags") (.binop .bor (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.binop .shl (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.int 1)))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.ifElse (.unop .not (.call "mpd_qsettraps" [(.var "ctx"), (.var "flags")])) (.ret (.call "runtime_error_int" [(.str "internal error in context_settraps_list")])) .nop) (.ret (.int 0))))))) }

def c_Modules__decimal__decimal_c_context_settraps_list_L1145_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_list_L1145_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; let s_3 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), s_2.1] s_2.2; let s_4 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_settraps_list")] s_3.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_list_L1145_fn [(CVal.ptr o_self), a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "list_as_flags" [s_1.1, a_value] s_1.2; let s_3 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), s_2.1] s_2.2; (((evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_list_L1145_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_context_settraps_list_L1145_thm : c_Modules__decimal__decimal_c_context_settraps_list_L1145_spec := by unfold c_Modules__decimal__decimal_c_context_settraps_list_L1145_spec c_Modules__decimal__decimal_c_context_settraps_list_L1145_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-decimal-decimal-c-init-current-context-L1932"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["init_current_context"]
    statement := "init_current_context satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1932-1948"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_init_current_context_L1932_spec
    thm := some ``c_Modules__decimal__decimal_c_init_current_context_L1932_thm },
  { id := "c-wp-Modules-decimal-decimal-c-ctxmanager-set-local-L2152"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["ctxmanager_set_local"]
    statement := "ctxmanager_set_local satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2152-2163"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_spec
    thm := some ``c_Modules__decimal__decimal_c_ctxmanager_set_local_L2152_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-New-L2209"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_New"]
    statement := "PyDecType_New satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2209-2237"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_New_L2209_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_New_L2209_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromSsize-L2442"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromSsize"]
    statement := "PyDecType_FromSsize satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2442-2459"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromSsize_L2442_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromLong-L2534"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromLong"]
    statement := "PyDecType_FromLong satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2534-2556"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromLong_L2534_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromLongExact-L2561"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromLongExact"]
    statement := "PyDecType_FromLongExact satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2561-2591"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromLongExact_L2561_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromDecimalExact-L2740"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromDecimalExact"]
    statement := "PyDecType_FromDecimalExact satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2740-2762"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromDecimalExact_L2740_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromSequence-L2929"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromSequence"]
    statement := "PyDecType_FromSequence satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2929-2952"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromSequence_L2929_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromSequenceExact-L2956"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromSequenceExact"]
    statement := "PyDecType_FromSequenceExact satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:2956-2979"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromSequenceExact_L2956_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-from-float-impl-L3038"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_from_float_impl"]
    statement := "_decimal_Decimal_from_float_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3038-3054"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_from_float_impl_L3038_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDecType-FromNumberExact-L3060"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDecType_FromNumberExact"]
    statement := "PyDecType_FromNumberExact satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3060-3083"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDecType_FromNumberExact_L3060_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-from-number-impl-L3106"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_from_number_impl"]
    statement := "_decimal_Decimal_from_number_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3106-3122"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_from_number_impl_L3106_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-apply-L3152"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_apply"]
    statement := "dec_apply satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3152-3176"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_apply_L3152_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_apply_L3152_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-new-impl-L3280"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_new_impl"]
    statement := "dec_new_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3280-3287"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_new_impl_L3280_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_new_impl_L3280_thm },
  { id := "c-wp-Modules-decimal-decimal-c-convert-op-L3319"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["convert_op"]
    statement := "convert_op satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3319-3344"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_convert_op_L3319_spec
    thm := some ``c_Modules__decimal__decimal_c_convert_op_L3319_thm },
  { id := "c-wp-Modules-decimal-decimal-c-multiply-by-denominator-L3410"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["multiply_by_denominator"]
    statement := "multiply_by_denominator satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3410-3468"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_spec
    thm := some ``c_Modules__decimal__decimal_c_multiply_by_denominator_L3410_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-repr-L3612"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_repr"]
    statement := "dec_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3612-3627"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_repr_L3612_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_repr_L3612_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dict-get-item-string-L3680"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dict_get_item_string"]
    statement := "dict_get_item_string satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:3680-3702"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dict_get_item_string_L3680_spec
    thm := some ``c_Modules__decimal__decimal_c_dict_get_item_string_L3680_thm },
  { id := "c-wp-Modules-decimal-decimal-c-PyDec-AsFloat-L4212"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["PyDec_AsFloat"]
    statement := "PyDec_AsFloat satisfies exact postconditions on all 7 branch path(s)"
    source := "Modules/_decimal/_decimal.c:4212-4241"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_spec
    thm := some ``c_Modules__decimal__decimal_c_PyDec_AsFloat_L4212_thm },
  { id := "c-wp-Modules-decimal-decimal-c-nm-dec-as-long-L4612"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["nm_dec_as_long"]
    statement := "nm_dec_as_long satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:4612-4618"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_spec
    thm := some ``c_Modules__decimal__decimal_c_nm_dec_as_long_L4612_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-number-class-impl-L5311"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_number_class_impl"]
    statement := "_decimal_Decimal_number_class_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5311-5322"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_number_class_impl_L5311_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Decimal-to-eng-string-impl-L5339"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Decimal_to_eng_string_impl"]
    statement := "_decimal_Decimal_to_eng_string_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_decimal/_decimal.c:5339-5360"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Decimal_to_eng_string_impl_L5339_thm },
  { id := "c-wp-Modules-decimal-decimal-c-dec-imag-L6012"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["dec_imag"]
    statement := "dec_imag satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:6012-6024"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_dec_imag_L6012_spec
    thm := some ``c_Modules__decimal__decimal_c_dec_imag_L6012_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-is-canonical-impl-L6963"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_is_canonical_impl"]
    statement := "_decimal_Context_is_canonical_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_decimal/_decimal.c:6963-6975"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_is_canonical_impl_L6963_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-abs-impl-L7042"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_copy_abs_impl"]
    statement := "_decimal_Context_copy_abs_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7042-7065"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_copy_abs_impl_L7042_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-negate-impl-L7091"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_copy_negate_impl"]
    statement := "_decimal_Context_copy_negate_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7091-7114"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_copy_negate_impl_L7091_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-copy-sign-impl-L7275"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_copy_sign_impl"]
    statement := "_decimal_Context_copy_sign_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7275-7301"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_copy_sign_impl_L7275_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-Context-same-quantum-impl-L7447"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["_decimal_Context_same_quantum_impl"]
    statement := "_decimal_Context_same_quantum_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7447-7461"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_spec
    thm := some ``c_Modules__decimal__decimal_c__decimal_Context_same_quantum_impl_L7447_thm },
  { id := "c-wp-Modules-decimal-decimal-c-decimal-getattr-L7592"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["decimal_getattr"]
    statement := "decimal_getattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_decimal/_decimal.c:7592-7610"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_decimal_getattr_L7592_spec
    thm := some ``c_Modules__decimal__decimal_c_decimal_getattr_L7592_thm },
  { id := "c-wp-Modules-decimal-decimal-c-flags-as-exception-L419"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["flags_as_exception"]
    statement := "flags_as_exception satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:419-430"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_flags_as_exception_L419_spec
    thm := some ``c_Modules__decimal__decimal_c_flags_as_exception_L419_thm },
  { id := "c-wp-Modules-decimal-decimal-c-exception-as-flag-L432"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["exception_as_flag"]
    statement := "exception_as_flag satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:432-445"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_exception_as_flag_L432_spec
    thm := some ``c_Modules__decimal__decimal_c_exception_as_flag_L432_thm },
  { id := "c-wp-Modules-decimal-decimal-c-list-as-flags-L504"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["list_as_flags"]
    statement := "list_as_flags satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_decimal/_decimal.c:504-524"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_list_as_flags_L504_spec
    thm := some ``c_Modules__decimal__decimal_c_list_as_flags_L504_thm },
  { id := "c-wp-Modules-decimal-decimal-c-getround-L642"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["getround"]
    statement := "getround satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_decimal/_decimal.c:642-659"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_getround_L642_spec
    thm := some ``c_Modules__decimal__decimal_c_getround_L642_thm },
  { id := "c-wp-Modules-decimal-decimal-c-signaldict-repr-L763"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["signaldict_repr"]
    statement := "signaldict_repr satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_decimal/_decimal.c:763-788"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_signaldict_repr_L763_spec
    thm := some ``c_Modules__decimal__decimal_c_signaldict_repr_L763_thm },
  { id := "c-wp-Modules-decimal-decimal-c-context-settraps-list-L1145"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_settraps_list"]
    statement := "context_settraps_list satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1145-1161"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_settraps_list_L1145_spec
    thm := some ``c_Modules__decimal__decimal_c_context_settraps_list_L1145_thm }
]

end PyLean.CWP.CWave24c
