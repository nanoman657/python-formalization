import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_decimal/_decimal.c:1164-1186` (`context_settraps_dict`). -/
def c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn : CFunc :=
  { name := "context_settraps_dict"
    pyFile := "Modules/_decimal/_decimal.c"
    lineStart := 1164
    lineEnd := 1186
    params := ["self", "value"]
    body := (.seq (.callAssign "state" "get_module_state_from_ctx" [(.var "self")]) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "value"), (.field (.var "state") "PyDecSignalDict_Type")]) (.assignLocal "flags" (.unop .deref (.field (.var "value") "flags"))) (.seq (.callAssign "flags" "dict_as_flags" [(.var "state"), (.var "value")]) (.ifElse (.binop .band (.var "flags") (.binop .bor (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.binop .shl (.binop .add (.binop .sub (.int 32768) (.int 1)) (.int 1)) (.int 1)))) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.assignLocal "ctx" (.unop .addr (.field (.var "self") "ctx"))) (.seq (.ifElse (.unop .not (.call "mpd_qsettraps" [(.var "ctx"), (.var "flags")])) (.ret (.call "runtime_error_int" [(.str "internal error in context_settraps_dict")])) .nop) (.ret (.int 0)))))) }

def c_Modules__decimal__decimal_c_context_settraps_dict_L1164_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_value : Nat),
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), (evalUnOp .deref (s_2.2.fields o_value "flags"))] s_2.2; let s_4 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_settraps_dict")] s_3.2; ((s_2.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_2.2.fields o_self "ctx")), (evalUnOp .deref (s_2.2.fields o_value "flags"))] s_2.2; ((s_2.1).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; let s_4 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_3.2.fields o_self "ctx")), s_3.1] s_3.2; let s_5 := defaultCEnv "runtime_error_int" [(CVal.str "internal error in context_settraps_dict")] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "get_module_state_from_ctx" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_value), (fieldVal s_1.2 s_1.1 "PyDecSignalDict_Type")] s_1.2; let s_3 := defaultCEnv "dict_as_flags" [s_1.1, (CVal.ptr o_value)] s_2.2; let s_4 := defaultCEnv "mpd_qsettraps" [(evalUnOp .addr (s_3.2.fields o_self "ctx")), s_3.1] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .band s_3.1 (evalBinOp .bor (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (evalBinOp .shl (evalBinOp .add (evalBinOp .sub (CVal.int 32768) (CVal.int 1)) (CVal.int 1)) (CVal.int 1))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn [(CVal.ptr o_self), (CVal.ptr o_value)] h = (CVal.int 0))))

theorem c_Modules__decimal__decimal_c_context_settraps_dict_L1164_thm : c_Modules__decimal__decimal_c_context_settraps_dict_L1164_spec := by unfold c_Modules__decimal__decimal_c_context_settraps_dict_L1164_spec c_Modules__decimal__decimal_c_context_settraps_dict_L1164_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:41-63` (`notify_code_watchers`). -/
def c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel : Nat) : CFunc :=
  { name := "notify_code_watchers"
    pyFile := "Objects/codeobject.c"
    lineStart := 41
    lineEnd := 63
    params := ["event", "co"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "bits" (.field (.var "interp") "active_code_watchers")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.var "bits") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .band (.var "bits") (.int 1)) (.seq (.assignLocal "cb" (.index (.field (.var "interp") "code_watchers") (.var "i"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .lt (.call "cb" [(.var "event"), (.var "co")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in %s watcher callback for %R"), (.call "code_event_name" [(.var "event")]), (.var "co")])) .nop))) .nop) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 1))) (.assignLocal "bits" (.binop .shr (.var "bits") (.int 1)))))))))))) }

def c_Objects_codeobject_c_notify_code_watchers_L41_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_event : CVal) (a_co : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((fieldVal s_1.2 s_1.1 "active_code_watchers")).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "cb" [a_event, a_co] s_1.2; let s_3 := defaultCEnv "code_event_name" [a_event] s_2.2; let s_4 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored in %s watcher callback for %R"), s_3.1, a_co] s_3.2; (((fieldVal s_1.2 s_1.1 "active_code_watchers")).truthy = true → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .shr (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "cb" [a_event, a_co] s_1.2; (((fieldVal s_1.2 s_1.1 "active_code_watchers")).truthy = true → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .shr (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((fieldVal s_1.2 s_1.1 "active_code_watchers")).truthy = true → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = false → ((evalBinOp .shr (fieldVal s_1.2 s_1.1 "active_code_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_notify_code_watchers_L41_fn (fuel + 2)) [a_event, a_co] h).exc = (s_1.2).exc)))

theorem c_Objects_codeobject_c_notify_code_watchers_L41_thm : c_Objects_codeobject_c_notify_code_watchers_L41_spec := by unfold c_Objects_codeobject_c_notify_code_watchers_L41_spec c_Objects_codeobject_c_notify_code_watchers_L41_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:66-81` (`PyCode_AddWatcher`). -/
def c_Objects_codeobject_c_PyCode_AddWatcher_L66_fn (fuel : Nat) : CFunc :=
  { name := "PyCode_AddWatcher"
    pyFile := "Objects/codeobject.c"
    lineStart := 66
    lineEnd := 81
    params := ["callback"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 8)) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "code_watchers") (.var "i"))) (.seq (.assignIndex (.field (.var "interp") "code_watchers") (.var "i") (.var "callback")) (.seq (.assignField (.var "interp") "active_code_watchers" (.binop .bor (.field (.var "interp") "active_code_watchers") (.binop .shl (.int 1) (.var "i")))) (.ret (.var "i")))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no more code watcher IDs available")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_codeobject_c_PyCode_AddWatcher_L66_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_callback : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .lt (CVal.int 0) (CVal.int 8))).truthy = true → ((evalUnOp .not (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "code_watchers") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_PyCode_AddWatcher_L66_fn (fuel + 2)) [a_callback] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_PyCode_AddWatcher_L66_thm : c_Objects_codeobject_c_PyCode_AddWatcher_L66_spec := by unfold c_Objects_codeobject_c_PyCode_AddWatcher_L66_spec c_Objects_codeobject_c_PyCode_AddWatcher_L66_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:98-108` (`PyCode_ClearWatcher`). -/
def c_Objects_codeobject_c_PyCode_ClearWatcher_L98_fn : CFunc :=
  { name := "PyCode_ClearWatcher"
    pyFile := "Objects/codeobject.c"
    lineStart := 98
    lineEnd := 108
    params := ["watcher_id"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignIndex (.field (.var "interp") "code_watchers") (.var "watcher_id") (.int 0)) (.seq (.assignField (.var "interp") "active_code_watchers" (.binop .band (.field (.var "interp") "active_code_watchers") (.unop .bnot (.binop .shl (.int 1) (.var "watcher_id"))))) (.ret (.int 0))))))) }

def c_Objects_codeobject_c_PyCode_ClearWatcher_L98_spec : Prop :=
  ∀ (h : CHeap) (i_watcher_id : Int),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "validate_watcher_id" [s_1.1, (CVal.int i_watcher_id)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyCode_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "validate_watcher_id" [s_1.1, (CVal.int i_watcher_id)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_PyCode_ClearWatcher_L98_fn [(CVal.int i_watcher_id)] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_PyCode_ClearWatcher_L98_thm : c_Objects_codeobject_c_PyCode_ClearWatcher_L98_spec := by unfold c_Objects_codeobject_c_PyCode_ClearWatcher_L98_spec c_Objects_codeobject_c_PyCode_ClearWatcher_L98_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:117-137` (`should_intern_string`). -/
def c_Objects_codeobject_c_should_intern_string_L117_fn (fuel : Nat) : CFunc :=
  { name := "should_intern_string"
    pyFile := "Objects/codeobject.c"
    lineStart := 117
    lineEnd := 137
    params := ["o"]
    body := (.seq (.ifElse (.unop .not (.call "PyUnicode_IS_ASCII" [(.var "o")])) (.ret (.int 0)) .nop) (.seq (.callAssign "s" "_PyUnicode_DATA" [(.var "o")]) (.seq (.assignLocal "e" (.binop .add (.var "s") (.call "PyUnicode_GET_LENGTH" [(.var "o")]))) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.var "s") (.var "e")) (.seq (.ifElse (.binop .and (.unop .not (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.unop .deref (.var "s")) (.int 255))) (.binop .bor (.binop .bor (.int 1) (.int 2)) (.int 4)))) (.binop .ne (.unop .deref (.var "s")) (.int 95))) (.ret (.int 0)) .nop) (.assignLocal "s" (.binop .add (.var "s") (.int 1)))))) (.ret (.int 1)))))) }

def c_Objects_codeobject_c_should_intern_string_L117_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_o : CVal),
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_o] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_should_intern_string_L117_fn (fuel + 2)) [a_o] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_o] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [a_o] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [a_o] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne s_2.1 (evalBinOp .add s_2.1 s_3.1))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_should_intern_string_L117_fn (fuel + 2)) [a_o] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_o] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [a_o] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [a_o] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne s_2.1 (evalBinOp .add s_2.1 s_3.1))).truthy = true → ((evalBinOp .and (evalUnOp .not (evalBinOp .band (indexVal s_3.2 CVal.null (evalBinOp .band (evalUnOp .deref s_2.1) (CVal.int 255))) (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 2)) (CVal.int 4)))) (evalBinOp .ne (evalUnOp .deref s_2.1) (CVal.int 95)))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_should_intern_string_L117_fn (fuel + 2)) [a_o] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_o] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [a_o] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [a_o] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ne s_2.1 (evalBinOp .add s_2.1 s_3.1))).truthy = true → ((evalBinOp .and (evalUnOp .not (evalBinOp .band (indexVal s_3.2 CVal.null (evalBinOp .band (evalUnOp .deref s_2.1) (CVal.int 255))) (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 2)) (CVal.int 4)))) (evalBinOp .ne (evalUnOp .deref s_2.1) (CVal.int 95)))).truthy = false → ((evalBinOp .ne (evalBinOp .add s_2.1 (CVal.int 1)) (evalBinOp .add s_2.1 s_3.1))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_should_intern_string_L117_fn (fuel + 2)) [a_o] h = (CVal.int 1))))

theorem c_Objects_codeobject_c_should_intern_string_L117_thm : c_Objects_codeobject_c_should_intern_string_L117_spec := by unfold c_Objects_codeobject_c_should_intern_string_L117_spec c_Objects_codeobject_c_should_intern_string_L117_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:182-197` (`intern_strings`). -/
def c_Objects_codeobject_c_intern_strings_L182_fn (fuel : Nat) : CFunc :=
  { name := "intern_strings"
    pyFile := "Objects/codeobject.c"
    lineStart := 182
    lineEnd := 197
    params := ["tuple"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.seq (.callAssign "i" "PyTuple_GET_SIZE" [(.var "tuple")]) (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.seq (.assignLocal "v" (.index (.field (.var "tuple") "ob_item") (.var "i"))) (.seq (.ifElse (.binop .or (.binop .eq (.var "v") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyUnicode_Type"))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "non-string found in code slot")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.index (.field (.var "tuple") "ob_item") (.var "i")))])))))) (.ret (.int 0)))) }

def c_Objects_codeobject_c_intern_strings_L182_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tuple : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] s_1.2; (((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_intern_strings_L182_fn (fuel + 2)) [(CVal.ptr o_tuple)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tuple "ob_item") s_2.1), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_tuple "ob_item") s_2.1) (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((callCFuncHeap (c_Objects_codeobject_c_intern_strings_L182_fn (fuel + 2)) [(CVal.ptr o_tuple)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_codeobject_c_intern_strings_L182_fn (fuel + 2)) [(CVal.ptr o_tuple)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_codeobject_c_intern_strings_L182_thm : c_Objects_codeobject_c_intern_strings_L182_spec := by unfold c_Objects_codeobject_c_intern_strings_L182_spec c_Objects_codeobject_c_intern_strings_L182_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:310-346` (`validate_and_copy_tuple`). -/
def c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel : Nat) : CFunc :=
  { name := "validate_and_copy_tuple"
    pyFile := "Objects/codeobject.c"
    lineStart := 310
    lineEnd := 346
    params := ["tup"]
    body := (.seq (.callAssign "len" "PyTuple_GET_SIZE" [(.var "tup")]) (.seq (.callAssign "newtuple" "PyTuple_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "newtuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "item" (.index (.field (.var "tup") "ob_item") (.var "i"))) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "PyUnicode_Type"))]) (.exprStmt (.call "Py_INCREF" [(.var "item")])) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "item")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "name tuples must contain only strings, not '%.500s'"), (.field (.call "_Py_TYPE_impl" [(.var "item")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newtuple")])) (.ret (.int 0)))) (.seq (.callAssign "item" "_PyUnicode_Copy" [(.var "item")]) (.ifElse (.binop .eq (.var "item") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newtuple")])) (.ret (.int 0))) .nop)))) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newtuple"), (.var "i"), (.var "item")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "newtuple")))))) }

def c_Objects_codeobject_c_validate_and_copy_tuple_L310_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tup : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → ((callCFuncHeap (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "_PyUnicode_Copy" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0))] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tup)] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "_PyUnicode_Copy" [(indexVal s_2.2 (s_2.2.fields o_tup "ob_item") (CVal.int 0))] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn (fuel + 2)) [(CVal.ptr o_tup)] h = s_2.1)))

theorem c_Objects_codeobject_c_validate_and_copy_tuple_L310_thm : c_Objects_codeobject_c_validate_and_copy_tuple_L310_spec := by unfold c_Objects_codeobject_c_validate_and_copy_tuple_L310_spec c_Objects_codeobject_c_validate_and_copy_tuple_L310_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:424-443` (`get_localsplus_names`). -/
def c_Objects_codeobject_c_get_localsplus_names_L424_fn (fuel : Nat) : CFunc :=
  { name := "get_localsplus_names"
    pyFile := "Objects/codeobject.c"
    lineStart := 424
    lineEnd := 443
    params := ["co", "kind", "num"]
    body := (.seq (.callAssign "names" "PyTuple_New" [(.var "num")]) (.seq (.ifElse (.binop .eq (.var "names") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "index" (.int 0)) (.seq (.seq (.assignLocal "offset" (.int 0)) (.whileLoop fuel (.binop .lt (.var "offset") (.field (.var "co") "co_nlocalsplus")) (.seq (.seq (.callAssign "k" "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "offset")]) (.seq (.ifElse (.binop .eq (.binop .band (.var "k") (.var "kind")) (.int 0)) .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "name" (.index (.field (.field (.var "co") "co_localsplusnames") "ob_item") (.var "offset"))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "names"), (.var "index"), (.call "_Py_NewRef" [(.var "name")])])) (.assignLocal "index" (.binop .add (.var "index") (.int 1)))))))) (.assignLocal "offset" (.binop .add (.var "offset") (.int 1)))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "names"))))))) }

def c_Objects_codeobject_c_get_localsplus_names_L424_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat) (a_kind : CVal) (a_num : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [a_num] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_get_localsplus_names_L424_fn (fuel + 2)) [(CVal.ptr o_co), a_kind, a_num] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_co "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_localsplus_names_L424_fn (fuel + 2)) [(CVal.ptr o_co), a_kind, a_num] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(s_1.2.fields o_co "co_localspluskinds"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(indexVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_co "co_localsplusnames") "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_co "co_nlocalsplus"))).truthy = true → ((evalBinOp .eq (evalBinOp .band s_2.1 a_kind) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_4.2.fields o_co "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_localsplus_names_L424_fn (fuel + 2)) [(CVal.ptr o_co), a_kind, a_num] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(s_1.2.fields o_co "co_localspluskinds"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(indexVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_co "co_localsplusnames") "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_co "co_nlocalsplus"))).truthy = true → ((evalBinOp .eq (evalBinOp .band s_2.1 a_kind) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_4.2.fields o_co "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_localsplus_names_L424_fn (fuel + 2)) [(CVal.ptr o_co), a_kind, a_num] h = s_1.1)))

theorem c_Objects_codeobject_c_get_localsplus_names_L424_thm : c_Objects_codeobject_c_get_localsplus_names_L424_spec := by unfold c_Objects_codeobject_c_get_localsplus_names_L424_spec c_Objects_codeobject_c_get_localsplus_names_L424_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:598-609` (`scan_varint`). -/
def c_Objects_codeobject_c_scan_varint_L598_fn (fuel : Nat) : CFunc :=
  { name := "scan_varint"
    pyFile := "Objects/codeobject.c"
    lineStart := 598
    lineEnd := 609
    params := ["ptr"]
    body := (.seq (.assignLocal "read" (.unop .deref (.binop .add (.var "ptr") (.int 1)))) (.seq (.assignLocal "val" (.binop .band (.var "read") (.int 63))) (.seq (.assignLocal "shift" (.int 0)) (.seq (.whileLoop fuel (.binop .band (.var "read") (.int 64)) (.seq (.assignLocal "read" (.unop .deref (.binop .add (.var "ptr") (.int 1)))) (.seq (.assignLocal "shift" (.binop .add (.var "shift") (.int 6))) (.assignLocal "val" (.binop .bor (.var "val") (.binop .shl (.binop .band (.var "read") (.int 63)) (.var "shift"))))))) (.ret (.var "val")))))) }

def c_Objects_codeobject_c_scan_varint_L598_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ptr : CVal),
    (((evalBinOp .band (evalUnOp .deref (evalBinOp .add a_ptr (CVal.int 1))) (CVal.int 64))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_scan_varint_L598_fn (fuel + 2)) [a_ptr] h = (evalBinOp .band (evalUnOp .deref (evalBinOp .add a_ptr (CVal.int 1))) (CVal.int 63))))

theorem c_Objects_codeobject_c_scan_varint_L598_thm : c_Objects_codeobject_c_scan_varint_L598_spec := by unfold c_Objects_codeobject_c_scan_varint_L598_spec c_Objects_codeobject_c_scan_varint_L598_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1486-1497` (`code_positionsiterator`). -/
def c_Objects_codeobject_c_code_positionsiterator_L1486_fn : CFunc :=
  { name := "code_positionsiterator"
    pyFile := "Objects/codeobject.c"
    lineStart := 1486
    lineEnd := 1497
    params := ["self", "_unused_args"]
    body := (.seq (.assignLocal "code" (.var "self")) (.seq (.callAssign "pi" "PyType_GenericAlloc" [(.unop .addr (.var "_PyPositionsIterator")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "pi") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "pi") "pi_code" (.call "_Py_NewRef" [(.var "code")])) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "code"), (.unop .addr (.field (.var "pi") "pi_range"))])) (.seq (.assignField (.var "pi") "pi_offset" (.field (.field (.var "pi") "pi_range") "ar_end")) (.ret (.var "pi")))))))) }

def c_Objects_codeobject_c_code_positionsiterator_L1486_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_args : CVal),
    (let s_1 := defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_code_positionsiterator_L1486_fn [a_self, a__unused_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_code_positionsiterator_L1486_fn [a_self, a__unused_args] h = s_1.1)))

theorem c_Objects_codeobject_c_code_positionsiterator_L1486_thm : c_Objects_codeobject_c_code_positionsiterator_L1486_spec := by unfold c_Objects_codeobject_c_code_positionsiterator_L1486_spec c_Objects_codeobject_c_code_positionsiterator_L1486_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1551-1569` (`code_extra_grow_gil`). -/
def c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn (fuel : Nat) : CFunc :=
  { name := "code_extra_grow_gil"
    pyFile := "Objects/codeobject.c"
    lineStart := 1551
    lineEnd := 1569
    params := ["co", "old_co_extra", "old_ce_size", "new_ce_size", "index", "extra"]
    body := (.seq (.callAssign "new_co_extra" "PyMem_Realloc" [(.var "old_co_extra"), (.call "code_extra_size" [(.var "new_ce_size")])]) (.seq (.ifElse (.binop .eq (.var "new_co_extra") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "i" (.var "old_ce_size")) (.whileLoop fuel (.binop .lt (.var "i") (.var "new_ce_size")) (.seq (.assignIndex (.field (.var "new_co_extra") "ce_extras") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "new_co_extra") "ce_size" (.var "new_ce_size")) (.seq (.assignIndex (.field (.var "new_co_extra") "ce_extras") (.var "index") (.var "extra")) (.seq (.assignField (.var "co") "co_extra" (.var "new_co_extra")) (.ret (.int 0)))))))) }

def c_Objects_codeobject_c_code_extra_grow_gil_L1551_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat) (a_old_co_extra : CVal) (i_old_ce_size : Int) (a_new_ce_size : CVal) (i_index : Int) (a_extra : CVal),
    (let s_1 := defaultCEnv "code_extra_size" [a_new_ce_size] h; let s_2 := defaultCEnv "PyMem_Realloc" [a_old_co_extra, s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn (fuel + 2)) [(CVal.ptr o_co), a_old_co_extra, (CVal.int i_old_ce_size), a_new_ce_size, (CVal.int i_index), a_extra] h).exc.isSome = true ∧ callCFuncRet (c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn (fuel + 2)) [(CVal.ptr o_co), a_old_co_extra, (CVal.int i_old_ce_size), a_new_ce_size, (CVal.int i_index), a_extra] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "code_extra_size" [a_new_ce_size] h; let s_2 := defaultCEnv "PyMem_Realloc" [a_old_co_extra, s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int i_old_ce_size) a_new_ce_size)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn (fuel + 2)) [(CVal.ptr o_co), a_old_co_extra, (CVal.int i_old_ce_size), a_new_ce_size, (CVal.int i_index), a_extra] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "code_extra_size" [a_new_ce_size] h; let s_2 := defaultCEnv "PyMem_Realloc" [a_old_co_extra, s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int i_old_ce_size) a_new_ce_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int i_old_ce_size) (CVal.int 1)) a_new_ce_size)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn (fuel + 2)) [(CVal.ptr o_co), a_old_co_extra, (CVal.int i_old_ce_size), a_new_ce_size, (CVal.int i_index), a_extra] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_code_extra_grow_gil_L1551_thm : c_Objects_codeobject_c_code_extra_grow_gil_L1551_spec := by unfold c_Objects_codeobject_c_code_extra_grow_gil_L1551_spec c_Objects_codeobject_c_code_extra_grow_gil_L1551_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1573-1594` (`PyUnstable_Code_GetExtra`). -/
def c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn : CFunc :=
  { name := "PyUnstable_Code_GetExtra"
    pyFile := "Objects/codeobject.c"
    lineStart := 1573
    lineEnd := 1594
    params := ["code", "index", "extra"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "code"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/codeobject.c"), (.int 1576)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "co" (.var "code")) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "co_extra" (.field (.var "co") "co_extra")) (.seq (.ifElse (.binop .and (.binop .ne (.var "co_extra") (.int 0)) (.binop .lt (.var "index") (.field (.var "co_extra") "ce_size"))) (.exprStmt (.index (.field (.var "co_extra") "ce_extras") (.var "index"))) .nop) (.ret (.int 0)))))))) }

def c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_index : Int) (a_extra : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn [(CVal.ptr o_code), (CVal.int i_index), a_extra] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int i_index) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn [(CVal.ptr o_code), (CVal.int i_index), a_extra] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int i_index) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_code "co_extra") (CVal.int 0)) (evalBinOp .lt (CVal.int i_index) (fieldVal s_1.2 (s_1.2.fields o_code "co_extra") "ce_size")))).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn [(CVal.ptr o_code), (CVal.int i_index), a_extra] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int i_index) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_code "co_extra") (CVal.int 0)) (evalBinOp .lt (CVal.int i_index) (fieldVal s_1.2 (s_1.2.fields o_code "co_extra") "ce_size")))).truthy = false → (callCFuncRet c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn [(CVal.ptr o_code), (CVal.int i_index), a_extra] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_thm : c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_spec := by unfold c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_spec c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2127-2164` (`code_returns_only_none`). -/
def c_Objects_codeobject_c_code_returns_only_none_L2127_fn (fuel : Nat) : CFunc :=
  { name := "code_returns_only_none"
    pyFile := "Objects/codeobject.c"
    lineStart := 2127
    lineEnd := 2164
    params := ["co"]
    body := (.seq (.ifElse (.unop .not (.call "_PyCode_CheckPureFunction" [(.var "co"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.callAssign "len" "_Py_SIZE_impl" [(.var "co")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "nconsts" "PyTuple_Size" [(.field (.var "co") "co_consts")]) (.seq (.assignLocal "none_index" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "none_index") (.var "nconsts")) (.seq (.ifElse (.binop .eq (.index (.field (.field (.var "co") "co_consts") "ob_item") (.var "none_index")) (.unop .addr (.opaque "Py_None" []))) .nop .nop) (.assignLocal "none_index" (.binop .add (.var "none_index") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "inst" "_Py_GetBaseCodeUnit" [(.var "co"), (.var "i")]) (.seq (.ifElse (.unop .not (.binop .eq (.field (.field (.var "inst") "op") "code") (.int 33))) .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "prev" "_Py_GetBaseCodeUnit" [(.var "co"), (.binop .sub (.var "i") (.int 1))]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.var "prev") "op") "code") (.int 80)) (.binop .eq (.field (.field (.var "prev") "op") "arg") (.int 7))) .nop .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .lt (.var "none_index") (.var "nconsts")) (.binop .eq (.field (.field (.var "prev") "op") "code") (.int 81))) (.binop .eq (.field (.field (.var "prev") "op") "arg") (.var "none_index"))) .nop .nop) (.ret (.int 0)))))))) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "co"), (.var "i")])))))) (.ret (.int 1))))))))) }

def c_Objects_codeobject_c_code_returns_only_none_L2127_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat),
    (let s_1 := defaultCEnv "_PyCode_CheckPureFunction" [(CVal.ptr o_co), (CVal.int 0)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_code_returns_only_none_L2127_fn (fuel + 2)) [(CVal.ptr o_co)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyCode_CheckPureFunction" [(CVal.ptr o_co), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] s_1.2; let s_3 := defaultCEnv "PyTuple_Size" [(s_2.2.fields o_co "co_consts")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_code_returns_only_none_L2127_fn (fuel + 2)) [(CVal.ptr o_co)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyCode_CheckPureFunction" [(CVal.ptr o_co), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] s_1.2; let s_3 := defaultCEnv "PyTuple_Size" [(s_2.2.fields o_co "co_consts")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → ((evalBinOp .eq (indexVal s_3.2 (fieldVal s_3.2 (s_3.2.fields o_co "co_consts") "ob_item") (CVal.int 0)) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_code_returns_only_none_L2127_fn (fuel + 2)) [(CVal.ptr o_co)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyCode_CheckPureFunction" [(CVal.ptr o_co), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] s_1.2; let s_3 := defaultCEnv "PyTuple_Size" [(s_2.2.fields o_co "co_consts")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → ((evalBinOp .eq (indexVal s_3.2 (fieldVal s_3.2 (s_3.2.fields o_co "co_consts") "ob_item") (CVal.int 0)) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_code_returns_only_none_L2127_fn (fuel + 2)) [(CVal.ptr o_co)] h = (CVal.int 1))))

theorem c_Objects_codeobject_c_code_returns_only_none_L2127_thm : c_Objects_codeobject_c_code_returns_only_none_L2127_spec := by unfold c_Objects_codeobject_c_code_returns_only_none_L2127_spec c_Objects_codeobject_c_code_returns_only_none_L2127_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2180-2191` (`clear_executors`). -/
def c_Objects_codeobject_c_clear_executors_L2180_fn (fuel : Nat) : CFunc :=
  { name := "clear_executors"
    pyFile := "Objects/codeobject.c"
    lineStart := 2180
    lineEnd := 2191
    params := ["co"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.field (.var "co") "co_executors") "size")) (.seq (.ifElse (.index (.field (.field (.var "co") "co_executors") "executors") (.var "i")) (.seq (.exprStmt (.call "_Py_ExecutorDetach" [(.index (.field (.field (.var "co") "co_executors") "executors") (.var "i"))])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "co") "co_executors")])) (.assignField (.var "co") "co_executors" (.int 0))))) }

def c_Objects_codeobject_c_clear_executors_L2180_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat),
    (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_co "co_executors") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).fields o_co "co_executors" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "co_executors" → (callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).fields o_co f' = h.fields o_co f'))) ∧
    (let s_1 := defaultCEnv "_Py_ExecutorDetach" [(indexVal h (fieldVal h (h.fields o_co "co_executors") "executors") (CVal.int 0))] h; (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_co "co_executors") "size"))).truthy = true → ((indexVal h (fieldVal h (h.fields o_co "co_executors") "executors") (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_1.2 (s_1.2.fields o_co "co_executors") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).fields = ((s_1.2.setField o_co "co_executors" (CVal.int 0))).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).exc = ((s_1.2.setField o_co "co_executors" (CVal.int 0))).exc))) ∧
    (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_co "co_executors") "size"))).truthy = true → ((indexVal h (fieldVal h (h.fields o_co "co_executors") "executors") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal h (h.fields o_co "co_executors") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).fields o_co "co_executors" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "co_executors" → (callCFuncHeap (c_Objects_codeobject_c_clear_executors_L2180_fn (fuel + 2)) [(CVal.ptr o_co)] h).fields o_co f' = h.fields o_co f')))

theorem c_Objects_codeobject_c_clear_executors_L2180_thm : c_Objects_codeobject_c_clear_executors_L2180_spec := by unfold c_Objects_codeobject_c_clear_executors_L2180_spec c_Objects_codeobject_c_clear_executors_L2180_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2202-2215` (`deopt_code`). -/
def c_Objects_codeobject_c_deopt_code_L2202_fn (fuel : Nat) : CFunc :=
  { name := "deopt_code"
    pyFile := "Objects/codeobject.c"
    lineStart := 2202
    lineEnd := 2215
    params := ["code", "instructions"]
    body := (.seq (.callAssign "len" "_Py_SIZE_impl" [(.var "code")]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "inst" "_Py_GetBaseCodeUnit" [(.var "code"), (.var "i")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "caches" (.index (.var "_PyOpcode_Caches") (.field (.field (.var "inst") "op") "code"))) (.seq (.assignIndex (.var "instructions") (.var "i") (.var "inst")) (.seq (.seq (.assignLocal "j" (.int 1)) (.whileLoop fuel (.binop .le (.var "j") (.var "caches")) (.seq (.assignField (.index (.var "instructions") (.binop .add (.var "i") (.var "j"))) "cache" (.int 0)) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.assignLocal "i" (.binop .add (.var "i") (.var "caches")))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) }

def c_Objects_codeobject_c_deopt_code_L2202_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_code : CVal) (o_instructions : Nat),
    (let s_1 := defaultCEnv "_Py_SIZE_impl" [a_code] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_deopt_code_L2202_fn (fuel + 2)) [a_code, (CVal.ptr o_instructions)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_deopt_code_L2202_fn (fuel + 2)) [a_code, (CVal.ptr o_instructions)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_SIZE_impl" [a_code] h; let s_2 := defaultCEnv "_Py_GetBaseCodeUnit" [a_code, (CVal.int 0)] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .le (CVal.int 1) (indexVal s_2.2 CVal.null (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "op") "code")))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 0) (indexVal s_2.2 CVal.null (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "op") "code"))) (CVal.int 1)) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_deopt_code_L2202_fn (fuel + 2)) [a_code, (CVal.ptr o_instructions)] h).fields = ((s_2.2.setArr o_instructions 0 s_2.1)).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_deopt_code_L2202_fn (fuel + 2)) [a_code, (CVal.ptr o_instructions)] h).exc = ((s_2.2.setArr o_instructions 0 s_2.1)).exc)))

theorem c_Objects_codeobject_c_deopt_code_L2202_thm : c_Objects_codeobject_c_deopt_code_L2202_spec := by unfold c_Objects_codeobject_c_deopt_code_L2202_spec c_Objects_codeobject_c_deopt_code_L2202_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2218-2243` (`_PyCode_GetCode`). -/
def c_Objects_codeobject_c__PyCode_GetCode_L2218_fn : CFunc :=
  { name := "_PyCode_GetCode"
    pyFile := "Objects/codeobject.c"
    lineStart := 2218
    lineEnd := 2243
    params := ["co"]
    body := (.seq (.ifElse (.call "init_co_cached" [(.var "co")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "cached" (.field (.var "co") "_co_cached")) (.seq (.assignLocal "code" (.field (.var "cached") "_co_code")) (.seq (.ifElse (.binop .ne (.var "code") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "code")])) .nop) (.seq (.seq (.assignLocal "code" (.field (.var "cached") "_co_code")) (.ifElse (.binop .eq (.var "code") (.int 0)) (.seq (.callAssign "code" "PyBytes_FromStringAndSize" [(.field (.var "co") "co_code_adaptive"), (.binop .mul (.call "_Py_SIZE_impl" [(.var "co")]) (.opaque "sizeof__Py_CODEUNIT" []))]) (.ifElse (.binop .ne (.var "code") (.int 0)) (.seq (.exprStmt (.call "deopt_code" [(.var "co"), (.call "PyBytes_AS_STRING" [(.var "code")])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "cached") "_co_code" (.var "code")))) .nop)) .nop)) (.ret (.call "_Py_XNewRef" [(.var "code")]))))))) }

def c_Objects_codeobject_c__PyCode_GetCode_L2218_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat),
    (let s_1 := defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h; ((s_1.1).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCode_L2218_fn [(CVal.ptr o_co)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "_Py_NewRef" [(fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCode_L2218_fn [(CVal.ptr o_co)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] s_1.2; let s_3 := defaultCEnv "PyBytes_FromStringAndSize" [(s_1.2.fields o_co "co_code_adaptive"), (evalBinOp .mul s_2.1 (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_2.2; let s_4 := defaultCEnv "PyBytes_AS_STRING" [s_3.1] s_3.2; let s_5 := defaultCEnv "deopt_code" [(CVal.ptr o_co), s_4.1] s_4.2; let s_6 := defaultCEnv "_Py_XNewRef" [s_3.1] (setFieldVal s_5.2 (s_1.2.fields o_co "_co_cached") "_co_code" s_3.1); ((s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCode_L2218_fn [(CVal.ptr o_co)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] s_1.2; let s_3 := defaultCEnv "PyBytes_FromStringAndSize" [(s_1.2.fields o_co "co_code_adaptive"), (evalBinOp .mul s_2.1 (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [s_3.1] s_3.2; ((s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCode_L2218_fn [(CVal.ptr o_co)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "_Py_XNewRef" [(fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_co "_co_cached") "_co_code") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCode_L2218_fn [(CVal.ptr o_co)] h = s_2.1)))

theorem c_Objects_codeobject_c__PyCode_GetCode_L2218_thm : c_Objects_codeobject_c__PyCode_GetCode_L2218_spec := by unfold c_Objects_codeobject_c__PyCode_GetCode_L2218_spec c_Objects_codeobject_c__PyCode_GetCode_L2218_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2482-2499` (`code_repr`). -/
def c_Objects_codeobject_c_code_repr_L2482_fn : CFunc :=
  { name := "code_repr"
    pyFile := "Objects/codeobject.c"
    lineStart := 2482
    lineEnd := 2499
    params := ["self"]
    body := (.seq (.assignLocal "co" (.var "self")) (.seq (.ifElse (.binop .ne (.field (.var "co") "co_firstlineno") (.int 0)) (.assignLocal "lineno" (.field (.var "co") "co_firstlineno")) (.assignLocal "lineno" (.unop .neg (.int 1)))) (.ifElse (.binop .and (.field (.var "co") "co_filename") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "co") "co_filename")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.call "PyUnicode_FromFormat" [(.str "<code object %U at %p, file \\\"%U\\\", line %d>"), (.field (.var "co") "co_name"), (.var "co"), (.field (.var "co") "co_filename"), (.var "lineno")])) (.ret (.call "PyUnicode_FromFormat" [(.str "<code object %U at %p, file ???, line %d>"), (.field (.var "co") "co_name"), (.var "co"), (.var "lineno")]))))) }

def c_Objects_codeobject_c_code_repr_L2482_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "co_filename")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<code object %U at %p, file \\\"%U\\\", line %d>"), (s_2.2.fields o_self "co_name"), (CVal.ptr o_self), (s_2.2.fields o_self "co_filename"), (h.fields o_self "co_firstlineno")] s_2.2; (((evalBinOp .ne (h.fields o_self "co_firstlineno") (CVal.int 0))).truthy = true → ((evalBinOp .and (h.fields o_self "co_filename") s_2.1)).truthy = true → (callCFuncRet c_Objects_codeobject_c_code_repr_L2482_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "co_filename")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<code object %U at %p, file ???, line %d>"), (s_2.2.fields o_self "co_name"), (CVal.ptr o_self), (h.fields o_self "co_firstlineno")] s_2.2; (((evalBinOp .ne (h.fields o_self "co_firstlineno") (CVal.int 0))).truthy = true → ((evalBinOp .and (h.fields o_self "co_filename") s_2.1)).truthy = false → (callCFuncRet c_Objects_codeobject_c_code_repr_L2482_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "co_filename")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<code object %U at %p, file \\\"%U\\\", line %d>"), (s_2.2.fields o_self "co_name"), (CVal.ptr o_self), (s_2.2.fields o_self "co_filename"), (evalUnOp .neg (CVal.int 1))] s_2.2; (((evalBinOp .ne (h.fields o_self "co_firstlineno") (CVal.int 0))).truthy = false → ((evalBinOp .and (h.fields o_self "co_filename") s_2.1)).truthy = true → (callCFuncRet c_Objects_codeobject_c_code_repr_L2482_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "co_filename")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<code object %U at %p, file ???, line %d>"), (s_2.2.fields o_self "co_name"), (CVal.ptr o_self), (evalUnOp .neg (CVal.int 1))] s_2.2; (((evalBinOp .ne (h.fields o_self "co_firstlineno") (CVal.int 0))).truthy = false → ((evalBinOp .and (h.fields o_self "co_filename") s_2.1)).truthy = false → (callCFuncRet c_Objects_codeobject_c_code_repr_L2482_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_codeobject_c_code_repr_L2482_thm : c_Objects_codeobject_c_code_repr_L2482_spec := by unfold c_Objects_codeobject_c_code_repr_L2482_spec c_Objects_codeobject_c_code_repr_L2482_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:2701-2711` (`code_sizeof`). -/
def c_Objects_codeobject_c_code_sizeof_L2701_fn : CFunc :=
  { name := "code_sizeof"
    pyFile := "Objects/codeobject.c"
    lineStart := 2701
    lineEnd := 2711
    params := ["self", "_unused_args"]
    body := (.seq (.assignLocal "co" (.var "self")) (.seq (.callAssign "res" "_PyObject_VAR_SIZE" [(.call "_Py_TYPE_impl" [(.var "co")]), (.call "_Py_SIZE_impl" [(.var "co")])]) (.seq (.assignLocal "co_extra" (.field (.var "co") "co_extra")) (.seq (.ifElse (.binop .ne (.var "co_extra") (.int 0)) (.seq (.assignLocal "res" (.binop .add (.var "res") (.opaque "sizeof__PyCodeObjectExtra" []))) (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.binop .sub (.field (.var "co_extra") "ce_size") (.int 1)) (.opaque "sizeof_" []))))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "res")])))))) }

def c_Objects_codeobject_c_code_sizeof_L2701_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_args : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "_PyObject_VAR_SIZE" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromSize_t" [(evalBinOp .add (evalBinOp .add s_3.1 (CVal.opaque "sizeof__PyCodeObjectExtra" [])) (evalBinOp .mul (evalBinOp .sub (fieldVal s_3.2 (s_3.2.fields o_self "co_extra") "ce_size") (CVal.int 1)) (CVal.opaque "sizeof_" [])))] s_3.2; (((evalBinOp .ne (s_3.2.fields o_self "co_extra") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_code_sizeof_L2701_fn [(CVal.ptr o_self), a__unused_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "_PyObject_VAR_SIZE" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromSize_t" [s_3.1] s_3.2; (((evalBinOp .ne (s_3.2.fields o_self "co_extra") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_code_sizeof_L2701_fn [(CVal.ptr o_self), a__unused_args] h = s_4.1)))

theorem c_Objects_codeobject_c_code_sizeof_L2701_thm : c_Objects_codeobject_c_code_sizeof_L2701_spec := by unfold c_Objects_codeobject_c_code_sizeof_L2701_spec c_Objects_codeobject_c_code_sizeof_L2701_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3224-3245` (`clear_containers`). -/
def c_Objects_codeobject_c_clear_containers_L3224_fn (fuel : Nat) : CFunc :=
  { name := "clear_containers"
    pyFile := "Objects/codeobject.c"
    lineStart := 3224
    lineEnd := 3245
    params := ["ht", "key", "value", "user_data"]
    body := (.seq (.assignLocal "op" (.var "key")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyTuple_GET_SIZE" [(.var "op")])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.index (.field (.var "op") "ob_item") (.var "i")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.assignLocal "slice" (.var "op")) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "slice") "start"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "slice") "stop"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "slice") "step"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.exprStmt (.call "_PySet_ClearInternal" [(.var "op")])) .nop))) (.ret (.int 0)))) }

def c_Objects_codeobject_c_clear_containers_L3224_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ht : CVal) (o_key : Nat) (a_value : CVal) (a_user_data : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_key "ob_item") (CVal.int 0))))] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_key "ob_item") (CVal.int 0)))) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_4.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_key "ob_item") (CVal.int 0)))) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_clear_containers_L3224_fn (fuel + 2)) [a_ht, (CVal.ptr o_key), a_value, a_user_data] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_clear_containers_L3224_thm : c_Objects_codeobject_c_clear_containers_L3224_spec := by unfold c_Objects_codeobject_c_clear_containers_L3224_spec c_Objects_codeobject_c_clear_containers_L3224_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3248-3251` (`destroy_key`). -/
def c_Objects_codeobject_c_destroy_key_L3248_fn : CFunc :=
  { name := "destroy_key"
    pyFile := "Objects/codeobject.c"
    lineStart := 3248
    lineEnd := 3251
    params := ["key"]
    body := (.seq (.exprStmt (.call "_Py_ClearImmortal" [(.var "key")])) (.assignLocal "key" (.int 0))) }

def c_Objects_codeobject_c_destroy_key_L3248_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (let s_1 := defaultCEnv "_Py_ClearImmortal" [a_key] h; ((callCFuncHeap c_Objects_codeobject_c_destroy_key_L3248_fn [a_key] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Objects_codeobject_c_destroy_key_L3248_fn [a_key] h).exc = (s_1.2).exc))

theorem c_Objects_codeobject_c_destroy_key_L3248_thm : c_Objects_codeobject_c_destroy_key_L3248_spec := by unfold c_Objects_codeobject_c_destroy_key_L3248_spec c_Objects_codeobject_c_destroy_key_L3248_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3345-3358` (`deopt_code_unit`). -/
def c_Objects_codeobject_c_deopt_code_unit_L3345_fn : CFunc :=
  { name := "deopt_code_unit"
    pyFile := "Objects/codeobject.c"
    lineStart := 3345
    lineEnd := 3358
    params := ["code", "i"]
    body := (.seq (.assignLocal "src_instr" (.binop .add (.field (.var "code") "co_code_adaptive") (.var "i"))) (.seq (.assignLocal "inst" (.opaque "init_list" [(.call "_Py_atomic_load_uint16_relaxed" [(.unop .addr (.unop .deref (.var "src_instr")))])])) (.seq (.assignLocal "opcode" (.field (.field (.var "inst") "op") "code")) (.seq (.ifElse (.binop .lt (.var "opcode") (.int 233)) (.seq (.assignField (.field (.var "inst") "op") "code" (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "inst"))))))) }

def c_Objects_codeobject_c_deopt_code_unit_L3345_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_i : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_uint16_relaxed" [(evalUnOp .addr (evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") a_i)))] h; (((evalBinOp .lt (fieldVal s_1.2 (fieldVal s_1.2 (CVal.opaque "init_list" [s_1.1]) "op") "code") (CVal.int 233))).truthy = true → (callCFuncRet c_Objects_codeobject_c_deopt_code_unit_L3345_fn [(CVal.ptr o_code), a_i] h = (CVal.opaque "init_list" [s_1.1])))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uint16_relaxed" [(evalUnOp .addr (evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") a_i)))] h; (((evalBinOp .lt (fieldVal s_1.2 (fieldVal s_1.2 (CVal.opaque "init_list" [s_1.1]) "op") "code") (CVal.int 233))).truthy = false → (callCFuncRet c_Objects_codeobject_c_deopt_code_unit_L3345_fn [(CVal.ptr o_code), a_i] h = (CVal.opaque "init_list" [s_1.1]))))

theorem c_Objects_codeobject_c_deopt_code_unit_L3345_thm : c_Objects_codeobject_c_deopt_code_unit_L3345_spec := by unfold c_Objects_codeobject_c_deopt_code_unit_L3345_spec c_Objects_codeobject_c_deopt_code_unit_L3345_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3361-3368` (`copy_code`). -/
def c_Objects_codeobject_c_copy_code_L3361_fn (fuel : Nat) : CFunc :=
  { name := "copy_code"
    pyFile := "Objects/codeobject.c"
    lineStart := 3361
    lineEnd := 3368
    params := ["interp", "dst", "co"]
    body := (.seq (.callAssign "code_len" "_Py_SIZE_impl" [(.var "co")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.assignIndex (.var "dst") (.var "i") (.call "deopt_code_unit" [(.var "co"), (.var "i")])) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "co"), (.var "i")])))))) (.exprStmt (.call "_PyCode_Quicken" [(.var "dst"), (.var "code_len"), (.field (.field (.var "interp") "opt_config") "specialization_enabled"), (.field (.var "co") "co_flags")])))) }

def c_Objects_codeobject_c_copy_code_L3361_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (o_dst : Nat) (o_co : Nat),
    (let s_1 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "_PyCode_Quicken" [(CVal.ptr o_dst), s_1.1, (fieldVal s_1.2 (s_1.2.fields o_interp "opt_config") "specialization_enabled"), (s_1.2.fields o_co "co_flags")] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_copy_code_L3361_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_dst), (CVal.ptr o_co)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_copy_code_L3361_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_dst), (CVal.ptr o_co)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] h; let s_2 := defaultCEnv "deopt_code_unit" [(CVal.ptr o_co), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyInstruction_GetLength" [(CVal.ptr o_co), (CVal.int 0)] (s_2.2.setArr o_dst 0 s_2.1); let s_4 := defaultCEnv "_PyCode_Quicken" [(CVal.ptr o_dst), s_1.1, (fieldVal s_3.2 (s_3.2.fields o_interp "opt_config") "specialization_enabled"), (s_3.2.fields o_co "co_flags")] s_3.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) s_3.1) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_copy_code_L3361_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_dst), (CVal.ptr o_co)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_copy_code_L3361_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_dst), (CVal.ptr o_co)] h).exc = (s_4.2).exc)))

theorem c_Objects_codeobject_c_copy_code_L3361_thm : c_Objects_codeobject_c_copy_code_L3361_spec := by unfold c_Objects_codeobject_c_copy_code_L3361_spec c_Objects_codeobject_c_copy_code_L3361_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3371-3380` (`get_pow2_greater`). -/
def c_Objects_codeobject_c_get_pow2_greater_L3371_fn (fuel : Nat) : CFunc :=
  { name := "get_pow2_greater"
    pyFile := "Objects/codeobject.c"
    lineStart := 3371
    lineEnd := 3380
    params := ["initial", "limit"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "res" (.var "initial")) (.seq (.whileLoop fuel (.binop .and (.var "res") (.binop .lt (.var "res") (.var "limit"))) (.assignLocal "res" (.binop .shl (.var "res") (.int 1)))) (.ret (.var "res"))))) }

def c_Objects_codeobject_c_get_pow2_greater_L3371_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_initial : CVal) (a_limit : CVal),
    (((evalBinOp .and a_initial (evalBinOp .lt a_initial a_limit))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_pow2_greater_L3371_fn (fuel + 2)) [a_initial, a_limit] h = a_initial)) ∧
    (((evalBinOp .and a_initial (evalBinOp .lt a_initial a_limit))).truthy = true → ((evalBinOp .and (evalBinOp .shl a_initial (CVal.int 1)) (evalBinOp .lt (evalBinOp .shl a_initial (CVal.int 1)) a_limit))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_pow2_greater_L3371_fn (fuel + 2)) [a_initial, a_limit] h = (evalBinOp .shl a_initial (CVal.int 1))))

theorem c_Objects_codeobject_c_get_pow2_greater_L3371_thm : c_Objects_codeobject_c_get_pow2_greater_L3371_spec := by unfold c_Objects_codeobject_c_get_pow2_greater_L3371_spec c_Objects_codeobject_c_get_pow2_greater_L3371_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3499-3519` (`get_code_with_unused_tlbc`). -/
def c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel : Nat) : CFunc :=
  { name := "get_code_with_unused_tlbc"
    pyFile := "Objects/codeobject.c"
    lineStart := 3499
    lineEnd := 3519
    params := ["obj", "data"]
    body := (.seq (.assignLocal "args" (.var "data")) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyCode_Type"))])) (.ret (.int 1)) .nop) (.seq (.assignLocal "co" (.var "obj")) (.seq (.assignLocal "tlbc" (.field (.var "co") "co_tlbc")) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "tlbc") "size")) (.seq (.ifElse (.call "is_bytecode_unused" [(.var "tlbc"), (.var "i"), (.unop .addr (.field (.var "args") "indices_in_use"))]) (.seq (.ifElse (.binop .lt (.call "_PyObjectStack_Push" [(.unop .addr (.field (.var "args") "code_objs")), (.var "obj")]) (.int 0)) (.seq (.assignField (.var "args") "err" (.unop .neg (.int 1))) (.ret (.int 0))) .nop) (.ret (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))))))) }

def c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_obj : Nat) (o_data : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (fieldVal s_1.2 (s_1.2.fields o_obj "co_tlbc") "size"))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_bytecode_unused" [(s_1.2.fields o_obj "co_tlbc"), (CVal.int 1), (evalUnOp .addr (s_1.2.fields o_data "indices_in_use"))] s_1.2; let s_3 := defaultCEnv "_PyObjectStack_Push" [(evalUnOp .addr (s_2.2.fields o_data "code_objs")), (CVal.ptr o_obj)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (fieldVal s_1.2 (s_1.2.fields o_obj "co_tlbc") "size"))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h).fields o_data "err" = (evalUnOp .neg (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "err" → (callCFuncHeap (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h).fields o_data f' = h.fields o_data f') ∧ callCFuncRet (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_bytecode_unused" [(s_1.2.fields o_obj "co_tlbc"), (CVal.int 1), (evalUnOp .addr (s_1.2.fields o_data "indices_in_use"))] s_1.2; let s_3 := defaultCEnv "_PyObjectStack_Push" [(evalUnOp .addr (s_2.2.fields o_data "code_objs")), (CVal.ptr o_obj)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (fieldVal s_1.2 (s_1.2.fields o_obj "co_tlbc") "size"))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "is_bytecode_unused" [(s_1.2.fields o_obj "co_tlbc"), (CVal.int 1), (evalUnOp .addr (s_1.2.fields o_data "indices_in_use"))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (fieldVal s_1.2 (s_1.2.fields o_obj "co_tlbc") "size"))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) (fieldVal s_2.2 (s_1.2.fields o_obj "co_tlbc") "size"))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_data)] h = (CVal.int 1))))

theorem c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_thm : c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_spec := by unfold c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_spec c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:3522-3533` (`free_unused_bytecode`). -/
def c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel : Nat) : CFunc :=
  { name := "free_unused_bytecode"
    pyFile := "Objects/codeobject.c"
    lineStart := 3522
    lineEnd := 3533
    params := ["co", "indices_in_use"]
    body := (.seq (.assignLocal "tlbc" (.field (.var "co") "co_tlbc")) (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "tlbc") "size")) (.seq (.ifElse (.call "is_bytecode_unused" [(.var "tlbc"), (.var "i"), (.var "indices_in_use")]) (.seq (.exprStmt (.call "PyMem_Free" [(.index (.field (.var "tlbc") "entries") (.var "i"))])) (.assignIndex (.field (.var "tlbc") "entries") (.var "i") (.int 0))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) }

def c_Objects_codeobject_c_free_unused_bytecode_L3522_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat) (a_indices_in_use : CVal),
    (((evalBinOp .lt (CVal.int 1) (fieldVal h (h.fields o_co "co_tlbc") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel + 2)) [(CVal.ptr o_co), a_indices_in_use] h) = h)) ∧
    (let s_1 := defaultCEnv "is_bytecode_unused" [(h.fields o_co "co_tlbc"), (CVal.int 1), a_indices_in_use] h; (((evalBinOp .lt (CVal.int 1) (fieldVal h (h.fields o_co "co_tlbc") "size"))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) (fieldVal (setIndexVal s_1.2 (fieldVal s_1.2 (h.fields o_co "co_tlbc") "entries") (CVal.int 1) (CVal.int 0)) (h.fields o_co "co_tlbc") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel + 2)) [(CVal.ptr o_co), a_indices_in_use] h).fields = ((setIndexVal s_1.2 (fieldVal s_1.2 (h.fields o_co "co_tlbc") "entries") (CVal.int 1) (CVal.int 0))).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel + 2)) [(CVal.ptr o_co), a_indices_in_use] h).exc = ((setIndexVal s_1.2 (fieldVal s_1.2 (h.fields o_co "co_tlbc") "entries") (CVal.int 1) (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "is_bytecode_unused" [(h.fields o_co "co_tlbc"), (CVal.int 1), a_indices_in_use] h; (((evalBinOp .lt (CVal.int 1) (fieldVal h (h.fields o_co "co_tlbc") "size"))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) (fieldVal s_1.2 (h.fields o_co "co_tlbc") "size"))).truthy = false → ((callCFuncHeap (c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel + 2)) [(CVal.ptr o_co), a_indices_in_use] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_codeobject_c_free_unused_bytecode_L3522_fn (fuel + 2)) [(CVal.ptr o_co), a_indices_in_use] h).exc = (s_1.2).exc)))

theorem c_Objects_codeobject_c_free_unused_bytecode_L3522_thm : c_Objects_codeobject_c_free_unused_bytecode_L3522_spec := by unfold c_Objects_codeobject_c_free_unused_bytecode_L3522_spec c_Objects_codeobject_c_free_unused_bytecode_L3522_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:646-686` (`remove_column_info`). -/
def c_Objects_codeobject_c_remove_column_info_L646_fn (fuel : Nat) : CFunc :=
  { name := "remove_column_info"
    pyFile := "Objects/codeobject.c"
    lineStart := 646
    lineEnd := 686
    params := ["locations"]
    body := (.seq (.assignLocal "offset" (.int 0)) (.seq (.callAssign "data" "PyBytes_AS_STRING" [(.var "locations")]) (.seq (.callAssign "res" "PyBytes_FromStringAndSize" [(.int 0), (.int 32)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "output" "PyBytes_AS_STRING" [(.var "res")]) (.seq (.whileLoop fuel (.binop .lt (.var "offset") (.call "PyBytes_GET_SIZE" [(.var "locations")])) (.seq (.assignLocal "write_offset" (.binop .sub (.var "output") (.call "PyBytes_AS_STRING" [(.var "res")]))) (.seq (.ifElse (.binop .ge (.binop .add (.var "write_offset") (.int 16)) (.call "PyBytes_GET_SIZE" [(.var "res")])) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.var "res")), (.binop .mul (.call "PyBytes_GET_SIZE" [(.var "res")]) (.int 2))]) (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "output" (.binop .add (.call "PyBytes_AS_STRING" [(.var "res")]) (.var "write_offset")))) .nop) (.seq (.assignLocal "code" (.binop .band (.binop .shr (.index (.var "data") (.var "offset")) (.int 3)) (.int 15))) (.seq (.ifElse (.binop .eq (.var "code") (.int 15)) (.exprStmt (.index (.var "data") (.var "offset"))) (.seq (.assignLocal "blength" (.binop .add (.binop .band (.index (.var "data") (.var "offset")) (.int 7)) (.int 1))) (.seq (.assignLocal "output" (.binop .add (.var "output") (.call "write_location_entry_start" [(.var "output"), (.int 13), (.var "blength")]))) (.seq (.callAssign "ldelta" "get_line_delta" [(.unop .addr (.index (.var "data") (.var "offset")))]) (.assignLocal "output" (.binop .add (.var "output") (.call "write_signed_varint" [(.var "output"), (.var "ldelta")]))))))) (.seq (.assignLocal "offset" (.binop .add (.var "offset") (.int 1))) (.whileLoop fuel (.binop .and (.binop .lt (.var "offset") (.call "PyBytes_GET_SIZE" [(.var "locations")])) (.binop .eq (.binop .band (.index (.var "data") (.var "offset")) (.int 128)) (.int 0))) (.assignLocal "offset" (.binop .add (.var "offset") (.int 1)))))))))) (.seq (.assignLocal "write_offset" (.binop .sub (.var "output") (.call "PyBytes_AS_STRING" [(.var "res")]))) (.seq (.ifElse (.call "_PyBytes_Resize" [(.unop .addr (.var "res")), (.var "write_offset")]) (.ret (.int 0)) .nop) (.ret (.var "res")))))))))) }

def c_Objects_codeobject_c_remove_column_info_L646_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_locations : CVal),
    (let s_1 := defaultCEnv "PyBytes_AS_STRING" [a_locations] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (CVal.int 32)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_codeobject_c_remove_column_info_L646_fn (fuel + 2)) [a_locations] h).exc.isSome = true ∧ callCFuncRet (c_Objects_codeobject_c_remove_column_info_L646_fn (fuel + 2)) [a_locations] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_AS_STRING" [a_locations] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (CVal.int 32)] s_1.2; let s_3 := defaultCEnv "PyBytes_AS_STRING" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyBytes_GET_SIZE" [a_locations] s_3.2; let s_5 := defaultCEnv "PyBytes_AS_STRING" [s_2.1] s_4.2; let s_6 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr s_2.1), (evalBinOp .sub s_3.1 s_5.1)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = false → (s_6.1).truthy = true → (callCFuncRet (c_Objects_codeobject_c_remove_column_info_L646_fn (fuel + 2)) [a_locations] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_AS_STRING" [a_locations] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (CVal.int 32)] s_1.2; let s_3 := defaultCEnv "PyBytes_AS_STRING" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyBytes_GET_SIZE" [a_locations] s_3.2; let s_5 := defaultCEnv "PyBytes_AS_STRING" [s_2.1] s_4.2; let s_6 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr s_2.1), (evalBinOp .sub s_3.1 s_5.1)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = false → (s_6.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_remove_column_info_L646_fn (fuel + 2)) [a_locations] h = s_2.1)))

theorem c_Objects_codeobject_c_remove_column_info_L646_thm : c_Objects_codeobject_c_remove_column_info_L646_spec := by unfold c_Objects_codeobject_c_remove_column_info_L646_spec c_Objects_codeobject_c_remove_column_info_L646_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:689-711` (`intern_code_constants`). -/
def c_Objects_codeobject_c_intern_code_constants_L689_fn : CFunc :=
  { name := "intern_code_constants"
    pyFile := "Objects/codeobject.c"
    lineStart := 689
    lineEnd := 711
    params := ["con"]
    body := (.seq (.ifElse (.binop .lt (.call "intern_strings" [(.field (.var "con") "names")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "intern_constants" [(.field (.var "con") "consts"), (.int 0)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "intern_strings" [(.field (.var "con") "localsplusnames")]) (.int 0)) .nop .nop) (.seq (.ret (.int 0)) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_codeobject_c_intern_code_constants_L689_spec : Prop :=
  ∀ (h : CHeap) (o_con : Nat),
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "intern_strings" [(h.fields o_con "names")] h; let s_2 := defaultCEnv "intern_constants" [(s_1.2.fields o_con "consts"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "intern_strings" [(s_2.2.fields o_con "localsplusnames")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_code_constants_L689_fn [(CVal.ptr o_con)] h = (CVal.int 0))))

theorem c_Objects_codeobject_c_intern_code_constants_L689_thm : c_Objects_codeobject_c_intern_code_constants_L689_spec := by unfold c_Objects_codeobject_c_intern_code_constants_L689_spec c_Objects_codeobject_c_intern_code_constants_L689_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1020-1036` (`PyCode_Addr2Line`). -/
def c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn : CFunc :=
  { name := "PyCode_Addr2Line"
    pyFile := "Objects/codeobject.c"
    lineStart := 1020
    lineEnd := 1036
    params := ["co", "addrq"]
    body := (.seq (.ifElse (.binop .lt (.var "addrq") (.int 0)) (.ret (.field (.var "co") "co_firstlineno")) .nop) (.seq (.callAssign "data" "_Py_atomic_load_ptr_acquire" [(.unop .addr (.field (.var "co") "_co_monitoring"))]) (.seq (.ifElse (.var "data") (.seq (.callAssign "lines" "_Py_atomic_load_ptr_acquire" [(.unop .addr (.field (.var "data") "lines"))]) (.ifElse (.var "lines") (.ret (.call "_Py_Instrumentation_GetLine" [(.var "co"), (.var "lines"), (.binop .div (.var "addrq") (.opaque "sizeof__Py_CODEUNIT" []))])) .nop)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "co"), (.unop .addr (.var "bounds"))])) (.ret (.call "_PyCode_CheckLineNumber" [(.var "addrq"), (.unop .addr (.var "bounds"))]))))))) }

def c_Objects_codeobject_c_PyCode_Addr2Line_L1020_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (a_addrq : CVal),
    (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn [(CVal.ptr o_co), a_addrq] h = (h.fields o_co "co_firstlineno"))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_ptr_acquire" [(evalUnOp .addr (h.fields o_co "_co_monitoring"))] h; let s_2 := defaultCEnv "_Py_atomic_load_ptr_acquire" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "lines"))] s_1.2; let s_3 := defaultCEnv "_Py_Instrumentation_GetLine" [(CVal.ptr o_co), s_2.1, (evalBinOp .div a_addrq (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_2.2; (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn [(CVal.ptr o_co), a_addrq] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_ptr_acquire" [(evalUnOp .addr (h.fields o_co "_co_monitoring"))] h; let s_2 := defaultCEnv "_Py_atomic_load_ptr_acquire" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "lines"))] s_1.2; let s_3 := defaultCEnv "_PyCode_InitAddressRange" [(CVal.ptr o_co), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyCode_CheckLineNumber" [a_addrq, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn [(CVal.ptr o_co), a_addrq] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_ptr_acquire" [(evalUnOp .addr (h.fields o_co "_co_monitoring"))] h; let s_2 := defaultCEnv "_PyCode_InitAddressRange" [(CVal.ptr o_co), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyCode_CheckLineNumber" [a_addrq, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → (s_1.1).truthy = false → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn [(CVal.ptr o_co), a_addrq] h = s_3.1)))

theorem c_Objects_codeobject_c_PyCode_Addr2Line_L1020_thm : c_Objects_codeobject_c_PyCode_Addr2Line_L1020_spec := by unfold c_Objects_codeobject_c_PyCode_Addr2Line_L1020_spec c_Objects_codeobject_c_PyCode_Addr2Line_L1020_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1079-1092` (`_PyCode_CheckLineNumber`). -/
def c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel : Nat) : CFunc :=
  { name := "_PyCode_CheckLineNumber"
    pyFile := "Objects/codeobject.c"
    lineStart := 1079
    lineEnd := 1092
    params := ["lasti", "bounds"]
    body := (.seq (.whileLoop fuel (.binop .le (.field (.var "bounds") "ar_end") (.var "lasti")) (.ifElse (.unop .not (.call "_PyLineTable_NextAddressRange" [(.var "bounds")])) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.whileLoop fuel (.binop .gt (.field (.var "bounds") "ar_start") (.var "lasti")) (.ifElse (.unop .not (.call "_PyLineTable_PreviousAddressRange" [(.var "bounds")])) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.field (.var "bounds") "ar_line")))) }

def c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_lasti : CVal) (o_bounds : Nat),
    (((evalBinOp .le (h.fields o_bounds "ar_end") a_lasti)).truthy = false → ((evalBinOp .gt (h.fields o_bounds "ar_start") a_lasti)).truthy = false → (callCFuncRet (c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel + 2)) [a_lasti, (CVal.ptr o_bounds)] h = (h.fields o_bounds "ar_line"))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_PreviousAddressRange" [(CVal.ptr o_bounds)] h; (((evalBinOp .le (h.fields o_bounds "ar_end") a_lasti)).truthy = false → ((evalBinOp .gt (h.fields o_bounds "ar_start") a_lasti)).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel + 2)) [a_lasti, (CVal.ptr o_bounds)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_PreviousAddressRange" [(CVal.ptr o_bounds)] h; (((evalBinOp .le (h.fields o_bounds "ar_end") a_lasti)).truthy = false → ((evalBinOp .gt (h.fields o_bounds "ar_start") a_lasti)).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt (s_1.2.fields o_bounds "ar_start") a_lasti)).truthy = false → (callCFuncRet (c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel + 2)) [a_lasti, (CVal.ptr o_bounds)] h = (s_1.2.fields o_bounds "ar_line")))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(CVal.ptr o_bounds)] h; (((evalBinOp .le (h.fields o_bounds "ar_end") a_lasti)).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel + 2)) [a_lasti, (CVal.ptr o_bounds)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(CVal.ptr o_bounds)] h; (((evalBinOp .le (h.fields o_bounds "ar_end") a_lasti)).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .le (s_1.2.fields o_bounds "ar_end") a_lasti)).truthy = false → ((evalBinOp .gt (s_1.2.fields o_bounds "ar_start") a_lasti)).truthy = false → (callCFuncRet (c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn (fuel + 2)) [a_lasti, (CVal.ptr o_bounds)] h = (s_1.2.fields o_bounds "ar_line"))))

theorem c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_thm : c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_spec := by unfold c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_spec c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1115-1127` (`previous_code_delta`). -/
def c_Objects_codeobject_c_previous_code_delta_L1115_fn (fuel : Nat) : CFunc :=
  { name := "previous_code_delta"
    pyFile := "Objects/codeobject.c"
    lineStart := 1115
    lineEnd := 1127
    params := ["bounds"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "bounds") "ar_start") (.int 0)) (.ret (.int 1)) .nop) (.seq (.assignLocal "ptr" (.binop .sub (.field (.field (.var "bounds") "opaque") "lo_next") (.int 1))) (.seq (.whileLoop fuel (.binop .eq (.binop .band (.unop .deref (.var "ptr")) (.int 128)) (.int 0)) (.assignLocal "ptr" (.binop .sub (.var "ptr") (.int 1)))) (.ret (.binop .mul (.binop .add (.binop .band (.unop .deref (.var "ptr")) (.int 7)) (.int 1)) (.opaque "sizeof__Py_CODEUNIT" [])))))) }

def c_Objects_codeobject_c_previous_code_delta_L1115_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bounds : Nat),
    (((evalBinOp .eq (h.fields o_bounds "ar_start") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_codeobject_c_previous_code_delta_L1115_fn (fuel + 2)) [(CVal.ptr o_bounds)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (h.fields o_bounds "ar_start") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .band (evalUnOp .deref (evalBinOp .sub (fieldVal h (h.fields o_bounds "opaque") "lo_next") (CVal.int 1))) (CVal.int 128)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_previous_code_delta_L1115_fn (fuel + 2)) [(CVal.ptr o_bounds)] h = (evalBinOp .mul (evalBinOp .add (evalBinOp .band (evalUnOp .deref (evalBinOp .sub (fieldVal h (h.fields o_bounds "opaque") "lo_next") (CVal.int 1))) (CVal.int 7)) (CVal.int 1)) (CVal.opaque "sizeof__Py_CODEUNIT" [])))) ∧
    (((evalBinOp .eq (h.fields o_bounds "ar_start") (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .band (evalUnOp .deref (evalBinOp .sub (fieldVal h (h.fields o_bounds "opaque") "lo_next") (CVal.int 1))) (CVal.int 128)) (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalBinOp .band (evalUnOp .deref (evalBinOp .sub (evalBinOp .sub (fieldVal h (h.fields o_bounds "opaque") "lo_next") (CVal.int 1)) (CVal.int 1))) (CVal.int 128)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_previous_code_delta_L1115_fn (fuel + 2)) [(CVal.ptr o_bounds)] h = (evalBinOp .mul (evalBinOp .add (evalBinOp .band (evalUnOp .deref (evalBinOp .sub (evalBinOp .sub (fieldVal h (h.fields o_bounds "opaque") "lo_next") (CVal.int 1)) (CVal.int 1))) (CVal.int 7)) (CVal.int 1)) (CVal.opaque "sizeof__Py_CODEUNIT" []))))

theorem c_Objects_codeobject_c_previous_code_delta_L1115_thm : c_Objects_codeobject_c_previous_code_delta_L1115_spec := by unfold c_Objects_codeobject_c_previous_code_delta_L1115_spec c_Objects_codeobject_c_previous_code_delta_L1115_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1136-1147` (`read_varint`). -/
def c_Objects_codeobject_c_read_varint_L1136_fn (fuel : Nat) : CFunc :=
  { name := "read_varint"
    pyFile := "Objects/codeobject.c"
    lineStart := 1136
    lineEnd := 1147
    params := ["bounds"]
    body := (.seq (.callAssign "read" "read_byte" [(.var "bounds")]) (.seq (.assignLocal "val" (.binop .band (.var "read") (.int 63))) (.seq (.assignLocal "shift" (.int 0)) (.seq (.whileLoop fuel (.binop .band (.var "read") (.int 64)) (.seq (.callAssign "read" "read_byte" [(.var "bounds")]) (.seq (.assignLocal "shift" (.binop .add (.var "shift") (.int 6))) (.assignLocal "val" (.binop .bor (.var "val") (.binop .shl (.binop .band (.var "read") (.int 63)) (.var "shift"))))))) (.ret (.var "val")))))) }

def c_Objects_codeobject_c_read_varint_L1136_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_bounds : CVal),
    (let s_1 := defaultCEnv "read_byte" [a_bounds] h; (((evalBinOp .band s_1.1 (CVal.int 64))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_read_varint_L1136_fn (fuel + 2)) [a_bounds] h = (evalBinOp .band s_1.1 (CVal.int 63))))) ∧
    (let s_1 := defaultCEnv "read_byte" [a_bounds] h; let s_2 := defaultCEnv "read_byte" [a_bounds] s_1.2; (((evalBinOp .band s_1.1 (CVal.int 64))).truthy = true → ((evalBinOp .band s_2.1 (CVal.int 64))).truthy = false → (callCFuncRet (c_Objects_codeobject_c_read_varint_L1136_fn (fuel + 2)) [a_bounds] h = (evalBinOp .bor (evalBinOp .band s_1.1 (CVal.int 63)) (evalBinOp .shl (evalBinOp .band s_2.1 (CVal.int 63)) (evalBinOp .add (CVal.int 0) (CVal.int 6)))))))

theorem c_Objects_codeobject_c_read_varint_L1136_thm : c_Objects_codeobject_c_read_varint_L1136_spec := by unfold c_Objects_codeobject_c_read_varint_L1136_spec c_Objects_codeobject_c_read_varint_L1136_fn; c_wp_loop

/-- Mirror of `Objects/codeobject.c:1329-1347` (`lineiter_next`). -/
def c_Objects_codeobject_c_lineiter_next_L1329_fn (fuel : Nat) : CFunc :=
  { name := "lineiter_next"
    pyFile := "Objects/codeobject.c"
    lineStart := 1329
    lineEnd := 1347
    params := ["self"]
    body := (.seq (.assignLocal "li" (.var "self")) (.seq (.assignLocal "bounds" (.unop .addr (.field (.var "li") "li_line"))) (.seq (.ifElse (.unop .not (.call "_PyLineTable_NextAddressRange" [(.var "bounds")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "start" (.field (.var "bounds") "ar_start")) (.seq (.assignLocal "line" (.field (.var "bounds") "ar_line")) (.seq (.whileLoop fuel (.call "_PyLineTable_NextAddressRange" [(.var "bounds")]) (.ifElse (.binop .ne (.field (.var "bounds") "ar_line") (.var "line")) (.exprStmt (.call "_PyLineTable_PreviousAddressRange" [(.var "bounds")])) .nop)) (.ret (.call "Py_BuildValue" [(.str "iiO&"), (.var "start"), (.field (.var "bounds") "ar_end"), (.var "_source_offset_converter"), (.unop .addr (.var "line"))])))))))) }

def c_Objects_codeobject_c_lineiter_next_L1329_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_codeobject_c_lineiter_next_L1329_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] h; let s_2 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "iiO&"), (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_start"), (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_end"), CVal.null, (evalUnOp .addr (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line"))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_lineiter_next_L1329_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] h; let s_2 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_1.2; let s_3 := defaultCEnv "_PyLineTable_PreviousAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_2.2; let s_4 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "iiO&"), (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_start"), (fieldVal s_4.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_end"), CVal.null, (evalUnOp .addr (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line"))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line") (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line"))).truthy = true → (s_4.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_lineiter_next_L1329_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] h; let s_2 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_1.2; let s_3 := defaultCEnv "_PyLineTable_NextAddressRange" [(evalUnOp .addr (h.fields o_self "li_line"))] s_2.2; let s_4 := defaultCEnv "Py_BuildValue" [(CVal.str "iiO&"), (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_start"), (fieldVal s_3.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_end"), CVal.null, (evalUnOp .addr (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line"))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line") (fieldVal s_1.2 (evalUnOp .addr (h.fields o_self "li_line")) "ar_line"))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Objects_codeobject_c_lineiter_next_L1329_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_4.1)))

theorem c_Objects_codeobject_c_lineiter_next_L1329_thm : c_Objects_codeobject_c_lineiter_next_L1329_spec := by unfold c_Objects_codeobject_c_lineiter_next_L1329_spec c_Objects_codeobject_c_lineiter_next_L1329_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:290-307` (`dealloc_extra`). -/
def c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel : Nat) : CFunc :=
  { name := "dealloc_extra"
    pyFile := "Modules/_elementtree.c"
    lineStart := 290
    lineEnd := 307
    params := ["extra"]
    body := (.seq (.ifElse (.unop .not (.var "extra")) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "extra") "attrib")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "extra") "length")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.index (.field (.var "extra") "children") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.field (.var "extra") "children") (.field (.var "extra") "_children")) (.exprStmt (.call "PyMem_Free" [(.field (.var "extra") "children")])) .nop) (.exprStmt (.call "PyMem_Free" [(.var "extra")])))))) }

def c_Modules__elementtree_c_dealloc_extra_L290_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_extra : Nat),
    (((evalUnOp .not (CVal.ptr o_extra))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_extra "attrib")] h; (((evalUnOp .not (CVal.ptr o_extra))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_extra "length"))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_extra "children") (s_1.2.fields o_extra "_children"))).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_extra "attrib")] h; (((evalUnOp .not (CVal.ptr o_extra))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_extra "length"))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_extra "children") (s_1.2.fields o_extra "_children"))).truthy = false → ((callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_extra "attrib")] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [(indexVal s_1.2 (s_1.2.fields o_extra "children") (CVal.int 0))] s_1.2; (((evalUnOp .not (CVal.ptr o_extra))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_extra "length"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_2.2.fields o_extra "length"))).truthy = false → ((evalBinOp .ne (s_2.2.fields o_extra "children") (s_2.2.fields o_extra "_children"))).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_extra "attrib")] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [(indexVal s_1.2 (s_1.2.fields o_extra "children") (CVal.int 0))] s_1.2; (((evalUnOp .not (CVal.ptr o_extra))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_extra "length"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_2.2.fields o_extra "length"))).truthy = false → ((evalBinOp .ne (s_2.2.fields o_extra "children") (s_2.2.fields o_extra "_children"))).truthy = false → ((callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__elementtree_c_dealloc_extra_L290_fn (fuel + 2)) [(CVal.ptr o_extra)] h).exc = (s_2.2).exc)))

theorem c_Modules__elementtree_c_dealloc_extra_L290_thm : c_Modules__elementtree_c_dealloc_extra_L290_spec := by unfold c_Modules__elementtree_c_dealloc_extra_L290_spec c_Modules__elementtree_c_dealloc_extra_L290_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:329-352` (`create_new_element`). -/
def c_Modules__elementtree_c_create_new_element_L329_fn : CFunc :=
  { name := "create_new_element"
    pyFile := "Modules/_elementtree.c"
    lineStart := 329
    lineEnd := 352
    params := ["st", "tag", "attrib"]
    body := (.seq (.callAssign "self" "_PyObject_GC_New" [(.field (.var "st") "Element_Type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "extra" (.int 0)) (.seq (.assignField (.var "self") "tag" (.call "__cwp_Py_NewRef" [(.var "tag")])) (.seq (.assignField (.var "self") "text" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "self") "tail" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "self") "weakreflist" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.seq (.ifElse (.binop .and (.binop .ne (.var "attrib") (.int 0)) (.unop .not (.call "is_empty_dict" [(.var "attrib")]))) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.var "attrib")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "self"))))))))))) }

def c_Modules__elementtree_c_create_new_element_L329_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_tag : Nat) (a_attrib : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "Element_Type")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_create_new_element_L329_fn [(CVal.ptr o_st), (CVal.ptr o_tag), a_attrib] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "Element_Type")] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal ((setFieldVal s_1.2 s_1.1 "extra" (CVal.int 0)).incRef o_tag) s_1.1 "tag" (CVal.ptr o_tag)); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_2.2 s_1.1 "text" s_2.1); let s_4 := defaultCEnv "PyObject_GC_Track" [s_1.1] (setFieldVal (setFieldVal s_3.2 s_1.1 "tail" s_3.1) s_1.1 "weakreflist" (CVal.int 0)); let s_5 := defaultCEnv "is_empty_dict" [a_attrib] s_4.2; let s_6 := defaultCEnv "create_extra" [s_1.1, a_attrib] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_attrib (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_create_new_element_L329_fn [(CVal.ptr o_st), (CVal.ptr o_tag), a_attrib] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "Element_Type")] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal ((setFieldVal s_1.2 s_1.1 "extra" (CVal.int 0)).incRef o_tag) s_1.1 "tag" (CVal.ptr o_tag)); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_2.2 s_1.1 "text" s_2.1); let s_4 := defaultCEnv "PyObject_GC_Track" [s_1.1] (setFieldVal (setFieldVal s_3.2 s_1.1 "tail" s_3.1) s_1.1 "weakreflist" (CVal.int 0)); let s_5 := defaultCEnv "is_empty_dict" [a_attrib] s_4.2; let s_6 := defaultCEnv "create_extra" [s_1.1, a_attrib] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_attrib (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_create_new_element_L329_fn [(CVal.ptr o_st), (CVal.ptr o_tag), a_attrib] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "Element_Type")] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal ((setFieldVal s_1.2 s_1.1 "extra" (CVal.int 0)).incRef o_tag) s_1.1 "tag" (CVal.ptr o_tag)); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] (setFieldVal s_2.2 s_1.1 "text" s_2.1); let s_4 := defaultCEnv "PyObject_GC_Track" [s_1.1] (setFieldVal (setFieldVal s_3.2 s_1.1 "tail" s_3.1) s_1.1 "weakreflist" (CVal.int 0)); let s_5 := defaultCEnv "is_empty_dict" [a_attrib] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_attrib (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → (callCFuncRet c_Modules__elementtree_c_create_new_element_L329_fn [(CVal.ptr o_st), (CVal.ptr o_tag), a_attrib] h = s_1.1)))

theorem c_Modules__elementtree_c_create_new_element_L329_thm : c_Modules__elementtree_c_create_new_element_L329_spec := by unfold c_Modules__elementtree_c_create_new_element_L329_spec c_Modules__elementtree_c_create_new_element_L329_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:355-366` (`element_new`). -/
def c_Modules__elementtree_c_element_new_L355_fn : CFunc :=
  { name := "element_new"
    pyFile := "Modules/_elementtree.c"
    lineStart := 355
    lineEnd := 366
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "e" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "e") (.int 0)) (.seq (.assignField (.var "e") "tag" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "e") "text" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "e") "tail" (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "e") "extra" (.int 0)) (.assignField (.var "e") "weakreflist" (.int 0)))))) .nop) (.ret (.var "e")))) }

def c_Modules__elementtree_c_element_new_L355_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_new_L355_fn [a_type, a_args, a_kwds] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_new_L355_fn [a_type, a_args, a_kwds] h = s_1.1)))

theorem c_Modules__elementtree_c_element_new_L355_thm : c_Modules__elementtree_c_element_new_L355_spec := by unfold c_Modules__elementtree_c_element_new_L355_spec c_Modules__elementtree_c_element_new_L355_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-decimal-decimal-c-context-settraps-dict-L1164"
    pyFile := "Modules/_decimal/_decimal.c"
    pyFns := ["context_settraps_dict"]
    statement := "context_settraps_dict satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_decimal/_decimal.c:1164-1186"
    status := .proven
    prop := ``c_Modules__decimal__decimal_c_context_settraps_dict_L1164_spec
    thm := some ``c_Modules__decimal__decimal_c_context_settraps_dict_L1164_thm },
  { id := "c-wp-Objects-codeobject-c-notify-code-watchers-L41"
    pyFile := "Objects/codeobject.c"
    pyFns := ["notify_code_watchers"]
    statement := "notify_code_watchers satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/codeobject.c:41-63"
    status := .proven
    prop := ``c_Objects_codeobject_c_notify_code_watchers_L41_spec
    thm := some ``c_Objects_codeobject_c_notify_code_watchers_L41_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-AddWatcher-L66"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_AddWatcher"]
    statement := "PyCode_AddWatcher satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/codeobject.c:66-81"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_AddWatcher_L66_spec
    thm := some ``c_Objects_codeobject_c_PyCode_AddWatcher_L66_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-ClearWatcher-L98"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_ClearWatcher"]
    statement := "PyCode_ClearWatcher satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:98-108"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_ClearWatcher_L98_spec
    thm := some ``c_Objects_codeobject_c_PyCode_ClearWatcher_L98_thm },
  { id := "c-wp-Objects-codeobject-c-should-intern-string-L117"
    pyFile := "Objects/codeobject.c"
    pyFns := ["should_intern_string"]
    statement := "should_intern_string satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/codeobject.c:117-137"
    status := .proven
    prop := ``c_Objects_codeobject_c_should_intern_string_L117_spec
    thm := some ``c_Objects_codeobject_c_should_intern_string_L117_thm },
  { id := "c-wp-Objects-codeobject-c-intern-strings-L182"
    pyFile := "Objects/codeobject.c"
    pyFns := ["intern_strings"]
    statement := "intern_strings satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/codeobject.c:182-197"
    status := .proven
    prop := ``c_Objects_codeobject_c_intern_strings_L182_spec
    thm := some ``c_Objects_codeobject_c_intern_strings_L182_thm },
  { id := "c-wp-Objects-codeobject-c-validate-and-copy-tuple-L310"
    pyFile := "Objects/codeobject.c"
    pyFns := ["validate_and_copy_tuple"]
    statement := "validate_and_copy_tuple satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/codeobject.c:310-346"
    status := .proven
    prop := ``c_Objects_codeobject_c_validate_and_copy_tuple_L310_spec
    thm := some ``c_Objects_codeobject_c_validate_and_copy_tuple_L310_thm },
  { id := "c-wp-Objects-codeobject-c-get-localsplus-names-L424"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_localsplus_names"]
    statement := "get_localsplus_names satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/codeobject.c:424-443"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_localsplus_names_L424_spec
    thm := some ``c_Objects_codeobject_c_get_localsplus_names_L424_thm },
  { id := "c-wp-Objects-codeobject-c-scan-varint-L598"
    pyFile := "Objects/codeobject.c"
    pyFns := ["scan_varint"]
    statement := "scan_varint satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/codeobject.c:598-609"
    status := .proven
    prop := ``c_Objects_codeobject_c_scan_varint_L598_spec
    thm := some ``c_Objects_codeobject_c_scan_varint_L598_thm },
  { id := "c-wp-Objects-codeobject-c-code-positionsiterator-L1486"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_positionsiterator"]
    statement := "code_positionsiterator satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1486-1497"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_positionsiterator_L1486_spec
    thm := some ``c_Objects_codeobject_c_code_positionsiterator_L1486_thm },
  { id := "c-wp-Objects-codeobject-c-code-extra-grow-gil-L1551"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_extra_grow_gil"]
    statement := "code_extra_grow_gil satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/codeobject.c:1551-1569"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_extra_grow_gil_L1551_spec
    thm := some ``c_Objects_codeobject_c_code_extra_grow_gil_L1551_thm },
  { id := "c-wp-Objects-codeobject-c-PyUnstable-Code-GetExtra-L1573"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyUnstable_Code_GetExtra"]
    statement := "PyUnstable_Code_GetExtra satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:1573-1594"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_spec
    thm := some ``c_Objects_codeobject_c_PyUnstable_Code_GetExtra_L1573_thm },
  { id := "c-wp-Objects-codeobject-c-code-returns-only-none-L2127"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_returns_only_none"]
    statement := "code_returns_only_none satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/codeobject.c:2127-2164"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_returns_only_none_L2127_spec
    thm := some ``c_Objects_codeobject_c_code_returns_only_none_L2127_thm },
  { id := "c-wp-Objects-codeobject-c-clear-executors-L2180"
    pyFile := "Objects/codeobject.c"
    pyFns := ["clear_executors"]
    statement := "clear_executors satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/codeobject.c:2180-2191"
    status := .proven
    prop := ``c_Objects_codeobject_c_clear_executors_L2180_spec
    thm := some ``c_Objects_codeobject_c_clear_executors_L2180_thm },
  { id := "c-wp-Objects-codeobject-c-deopt-code-L2202"
    pyFile := "Objects/codeobject.c"
    pyFns := ["deopt_code"]
    statement := "deopt_code satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/codeobject.c:2202-2215"
    status := .proven
    prop := ``c_Objects_codeobject_c_deopt_code_L2202_spec
    thm := some ``c_Objects_codeobject_c_deopt_code_L2202_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetCode-L2218"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_GetCode"]
    statement := "_PyCode_GetCode satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/codeobject.c:2218-2243"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_GetCode_L2218_spec
    thm := some ``c_Objects_codeobject_c__PyCode_GetCode_L2218_thm },
  { id := "c-wp-Objects-codeobject-c-code-repr-L2482"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_repr"]
    statement := "code_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:2482-2499"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_repr_L2482_spec
    thm := some ``c_Objects_codeobject_c_code_repr_L2482_thm },
  { id := "c-wp-Objects-codeobject-c-code-sizeof-L2701"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_sizeof"]
    statement := "code_sizeof satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:2701-2711"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_sizeof_L2701_spec
    thm := some ``c_Objects_codeobject_c_code_sizeof_L2701_thm },
  { id := "c-wp-Objects-codeobject-c-clear-containers-L3224"
    pyFile := "Objects/codeobject.c"
    pyFns := ["clear_containers"]
    statement := "clear_containers satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/codeobject.c:3224-3245"
    status := .proven
    prop := ``c_Objects_codeobject_c_clear_containers_L3224_spec
    thm := some ``c_Objects_codeobject_c_clear_containers_L3224_thm },
  { id := "c-wp-Objects-codeobject-c-destroy-key-L3248"
    pyFile := "Objects/codeobject.c"
    pyFns := ["destroy_key"]
    statement := "destroy_key satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/codeobject.c:3248-3251"
    status := .proven
    prop := ``c_Objects_codeobject_c_destroy_key_L3248_spec
    thm := some ``c_Objects_codeobject_c_destroy_key_L3248_thm },
  { id := "c-wp-Objects-codeobject-c-deopt-code-unit-L3345"
    pyFile := "Objects/codeobject.c"
    pyFns := ["deopt_code_unit"]
    statement := "deopt_code_unit satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3345-3358"
    status := .proven
    prop := ``c_Objects_codeobject_c_deopt_code_unit_L3345_spec
    thm := some ``c_Objects_codeobject_c_deopt_code_unit_L3345_thm },
  { id := "c-wp-Objects-codeobject-c-copy-code-L3361"
    pyFile := "Objects/codeobject.c"
    pyFns := ["copy_code"]
    statement := "copy_code satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/codeobject.c:3361-3368"
    status := .proven
    prop := ``c_Objects_codeobject_c_copy_code_L3361_spec
    thm := some ``c_Objects_codeobject_c_copy_code_L3361_thm },
  { id := "c-wp-Objects-codeobject-c-get-pow2-greater-L3371"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_pow2_greater"]
    statement := "get_pow2_greater satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/codeobject.c:3371-3380"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_pow2_greater_L3371_spec
    thm := some ``c_Objects_codeobject_c_get_pow2_greater_L3371_thm },
  { id := "c-wp-Objects-codeobject-c-get-code-with-unused-tlbc-L3499"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_code_with_unused_tlbc"]
    statement := "get_code_with_unused_tlbc satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/codeobject.c:3499-3519"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_spec
    thm := some ``c_Objects_codeobject_c_get_code_with_unused_tlbc_L3499_thm },
  { id := "c-wp-Objects-codeobject-c-free-unused-bytecode-L3522"
    pyFile := "Objects/codeobject.c"
    pyFns := ["free_unused_bytecode"]
    statement := "free_unused_bytecode satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/codeobject.c:3522-3533"
    status := .proven
    prop := ``c_Objects_codeobject_c_free_unused_bytecode_L3522_spec
    thm := some ``c_Objects_codeobject_c_free_unused_bytecode_L3522_thm },
  { id := "c-wp-Objects-codeobject-c-remove-column-info-L646"
    pyFile := "Objects/codeobject.c"
    pyFns := ["remove_column_info"]
    statement := "remove_column_info satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/codeobject.c:646-686"
    status := .proven
    prop := ``c_Objects_codeobject_c_remove_column_info_L646_spec
    thm := some ``c_Objects_codeobject_c_remove_column_info_L646_thm },
  { id := "c-wp-Objects-codeobject-c-intern-code-constants-L689"
    pyFile := "Objects/codeobject.c"
    pyFns := ["intern_code_constants"]
    statement := "intern_code_constants satisfies exact postconditions on all 8 branch path(s)"
    source := "Objects/codeobject.c:689-711"
    status := .proven
    prop := ``c_Objects_codeobject_c_intern_code_constants_L689_spec
    thm := some ``c_Objects_codeobject_c_intern_code_constants_L689_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-Addr2Line-L1020"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_Addr2Line"]
    statement := "PyCode_Addr2Line satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:1020-1036"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_Addr2Line_L1020_spec
    thm := some ``c_Objects_codeobject_c_PyCode_Addr2Line_L1020_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-CheckLineNumber-L1079"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_CheckLineNumber"]
    statement := "_PyCode_CheckLineNumber satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/codeobject.c:1079-1092"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_spec
    thm := some ``c_Objects_codeobject_c__PyCode_CheckLineNumber_L1079_thm },
  { id := "c-wp-Objects-codeobject-c-previous-code-delta-L1115"
    pyFile := "Objects/codeobject.c"
    pyFns := ["previous_code_delta"]
    statement := "previous_code_delta satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/codeobject.c:1115-1127"
    status := .proven
    prop := ``c_Objects_codeobject_c_previous_code_delta_L1115_spec
    thm := some ``c_Objects_codeobject_c_previous_code_delta_L1115_thm },
  { id := "c-wp-Objects-codeobject-c-read-varint-L1136"
    pyFile := "Objects/codeobject.c"
    pyFns := ["read_varint"]
    statement := "read_varint satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/codeobject.c:1136-1147"
    status := .proven
    prop := ``c_Objects_codeobject_c_read_varint_L1136_spec
    thm := some ``c_Objects_codeobject_c_read_varint_L1136_thm },
  { id := "c-wp-Objects-codeobject-c-lineiter-next-L1329"
    pyFile := "Objects/codeobject.c"
    pyFns := ["lineiter_next"]
    statement := "lineiter_next satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/codeobject.c:1329-1347"
    status := .proven
    prop := ``c_Objects_codeobject_c_lineiter_next_L1329_spec
    thm := some ``c_Objects_codeobject_c_lineiter_next_L1329_thm },
  { id := "c-wp-Modules-elementtree-c-dealloc-extra-L290"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["dealloc_extra"]
    statement := "dealloc_extra satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_elementtree.c:290-307"
    status := .proven
    prop := ``c_Modules__elementtree_c_dealloc_extra_L290_spec
    thm := some ``c_Modules__elementtree_c_dealloc_extra_L290_thm },
  { id := "c-wp-Modules-elementtree-c-create-new-element-L329"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["create_new_element"]
    statement := "create_new_element satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:329-352"
    status := .proven
    prop := ``c_Modules__elementtree_c_create_new_element_L329_spec
    thm := some ``c_Modules__elementtree_c_create_new_element_L329_thm },
  { id := "c-wp-Modules-elementtree-c-element-new-L355"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_new"]
    statement := "element_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:355-366"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_new_L355_spec
    thm := some ``c_Modules__elementtree_c_element_new_L355_thm }
]

end PyLean.CWP.CWave24d
