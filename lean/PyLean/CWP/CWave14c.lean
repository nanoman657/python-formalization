import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave14c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/crossinterp.c:2571-2574` (`_session_is_active`). -/
def c_Python_crossinterp_c__session_is_active_L2571_fn : CFunc :=
  { name := "_session_is_active"
    pyFile := "Python/crossinterp.c"
    lineStart := 2571
    lineEnd := 2574
    params := ["session"]
    body := (.ret (.binop .eq (.field (.var "session") "status") (.int 1))) }

def c_Python_crossinterp_c__session_is_active_L2571_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat),
    callCFuncRet c_Python_crossinterp_c__session_is_active_L2571_fn [(.ptr o_session)] h = (evalBinOp .eq (h.fields o_session "status") (.int 1))

theorem c_Python_crossinterp_c__session_is_active_L2571_thm : c_Python_crossinterp_c__session_is_active_L2571_spec := by unfold c_Python_crossinterp_c__session_is_active_L2571_spec c_Python_crossinterp_c__session_is_active_L2571_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2648-2664` (`_propagate_not_shareable_error`). -/
def c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn : CFunc :=
  { name := "_propagate_not_shareable_error"
    pyFile := "Python/crossinterp.c"
    lineStart := 2648
    lineEnd := 2664
    params := ["tstate", "override"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "override") (.int 0))])) (.seq (.callAssign "exctype" "get_notshareableerror_type" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "exctype") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while propagating not shareable error")])) (.ret .void)) .nop) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "exctype")]) (.exprStmt (.opaque "compound_lit" [])) .nop)))) }

def c_Python_crossinterp_c__propagate_not_shareable_error_L2648_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_override : CVal),
    (((evalBinOp .eq (defaultCEnv "get_notshareableerror_type" [a_tstate] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn [a_tstate, a_override] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "get_notshareableerror_type" [a_tstate] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).1).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn [a_tstate, a_override] h).fields = ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn [a_tstate, a_override] h).exc = ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "get_notshareableerror_type" [a_tstate] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).1).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn [a_tstate, a_override] h).fields = ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn [a_tstate, a_override] h).exc = ((defaultCEnv "PyErr_ExceptionMatches" [(defaultCEnv "get_notshareableerror_type" [a_tstate] h).1] (defaultCEnv "get_notshareableerror_type" [a_tstate] h).2).2).exc))

theorem c_Python_crossinterp_c__propagate_not_shareable_error_L2648_thm : c_Python_crossinterp_c__propagate_not_shareable_error_L2648_spec := by unfold c_Python_crossinterp_c__propagate_not_shareable_error_L2648_spec c_Python_crossinterp_c__propagate_not_shareable_error_L2648_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2970-2980` (`_PyXI_GetMainNamespace`). -/
def c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn : CFunc :=
  { name := "_PyXI_GetMainNamespace"
    pyFile := "Python/crossinterp.c"
    lineStart := 2970
    lineEnd := 2980
    params := ["session", "failure"]
    body := (.seq (.ifElse (.unop .not (.call "_session_is_active" [(.var "session")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "session not active")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_ensure_main_ns" [(.var "session"), (.var "failure")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.field (.var "session") "main_ns")))) }

def c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_failure : CVal),
    (((evalUnOp .not (defaultCEnv "_session_is_active" [(.ptr o_session)] h).1)).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn [(.ptr o_session), a_failure] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn [(.ptr o_session), a_failure] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_session_is_active" [(.ptr o_session)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_ensure_main_ns" [(.ptr o_session), a_failure] (defaultCEnv "_session_is_active" [(.ptr o_session)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn [(.ptr o_session), a_failure] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_session_is_active" [(.ptr o_session)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_ensure_main_ns" [(.ptr o_session), a_failure] (defaultCEnv "_session_is_active" [(.ptr o_session)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn [(.ptr o_session), a_failure] h = ((defaultCEnv "_ensure_main_ns" [(.ptr o_session), a_failure] (defaultCEnv "_session_is_active" [(.ptr o_session)] h).2).2.fields o_session "main_ns")))

theorem c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_thm : c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_spec := by unfold c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_spec c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_fn; c_wp

/-- Mirror of `Python/crossinterp.c:3103-3110` (`_PyXI_GetPreserved`). -/
def c_Python_crossinterp_c__PyXI_GetPreserved_L3103_fn : CFunc :=
  { name := "_PyXI_GetPreserved"
    pyFile := "Python/crossinterp.c"
    lineStart := 3103
    lineEnd := 3110
    params := ["result", "name"]
    body := (.seq (.assignLocal "value" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "result") "preserved") (.int 0)) (.exprStmt (.call "PyDict_GetItemStringRef" [(.field (.var "result") "preserved"), (.var "name"), (.unop .addr (.var "value"))])) .nop) (.ret (.var "value")))) }

def c_Python_crossinterp_c__PyXI_GetPreserved_L3103_spec : Prop :=
  ∀ (h : CHeap) (o_result : Nat) (a_name : CVal),
    (((evalBinOp .ne (h.fields o_result "preserved") (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_GetPreserved_L3103_fn [(.ptr o_result), a_name] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_result "preserved") (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_GetPreserved_L3103_fn [(.ptr o_result), a_name] h = (.int 0)))

theorem c_Python_crossinterp_c__PyXI_GetPreserved_L3103_thm : c_Python_crossinterp_c__PyXI_GetPreserved_L3103_spec := by unfold c_Python_crossinterp_c__PyXI_GetPreserved_L3103_spec c_Python_crossinterp_c__PyXI_GetPreserved_L3103_fn; c_wp

/-- Mirror of `Python/crossinterp.c:3125-3130` (`_Py_xi_global_state_init`). -/
def c_Python_crossinterp_c__Py_xi_global_state_init_L3125_fn : CFunc :=
  { name := "_Py_xi_global_state_init"
    pyFile := "Python/crossinterp.c"
    lineStart := 3125
    lineEnd := 3130
    params := ["state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.exprStmt (.call "xid_lookup_init" [(.unop .addr (.field (.var "state") "data_lookup"))])) (.ret (.int 0)))) }

def c_Python_crossinterp_c__Py_xi_global_state_init_L3125_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    callCFuncRet c_Python_crossinterp_c__Py_xi_global_state_init_L3125_fn [(.ptr o_state)] h = (.int 0)

theorem c_Python_crossinterp_c__Py_xi_global_state_init_L3125_thm : c_Python_crossinterp_c__Py_xi_global_state_init_L3125_spec := by unfold c_Python_crossinterp_c__Py_xi_global_state_init_L3125_spec c_Python_crossinterp_c__Py_xi_global_state_init_L3125_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1821-1830` (`_PyXI_NewFailure`). -/
def c_Python_crossinterp_c__PyXI_NewFailure_L1821_fn : CFunc :=
  { name := "_PyXI_NewFailure"
    pyFile := "Python/crossinterp.c"
    lineStart := 1821
    lineEnd := 1830
    params := []
    body := (.seq (.callAssign "failure" "PyMem_RawMalloc" [(.opaque "sizeof__PyXI_failure" [])]) (.seq (.ifElse (.binop .eq (.var "failure") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.var "failure"))))) }

def c_Python_crossinterp_c__PyXI_NewFailure_L1821_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__PyXI_failure" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_NewFailure_L1821_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_NewFailure_L1821_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__PyXI_failure" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_NewFailure_L1821_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__PyXI_failure" [])] h).1))

theorem c_Python_crossinterp_c__PyXI_NewFailure_L1821_thm : c_Python_crossinterp_c__PyXI_NewFailure_L1821_spec := by unfold c_Python_crossinterp_c__PyXI_NewFailure_L1821_spec c_Python_crossinterp_c__PyXI_NewFailure_L1821_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1833-1837` (`_PyXI_FreeFailure`). -/
def c_Python_crossinterp_c__PyXI_FreeFailure_L1833_fn : CFunc :=
  { name := "_PyXI_FreeFailure"
    pyFile := "Python/crossinterp.c"
    lineStart := 1833
    lineEnd := 1837
    params := ["failure"]
    body := (.seq (.exprStmt (.call "clear_xi_failure" [(.var "failure")])) (.exprStmt (.call "PyMem_RawFree" [(.var "failure")]))) }

def c_Python_crossinterp_c__PyXI_FreeFailure_L1833_spec : Prop :=
  ∀ (h : CHeap) (a_failure : CVal),
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeFailure_L1833_fn [a_failure] h).fields = ((defaultCEnv "PyMem_RawFree" [a_failure] (defaultCEnv "clear_xi_failure" [a_failure] h).2).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FreeFailure_L1833_fn [a_failure] h).exc = ((defaultCEnv "PyMem_RawFree" [a_failure] (defaultCEnv "clear_xi_failure" [a_failure] h).2).2).exc

theorem c_Python_crossinterp_c__PyXI_FreeFailure_L1833_thm : c_Python_crossinterp_c__PyXI_FreeFailure_L1833_spec := by unfold c_Python_crossinterp_c__PyXI_FreeFailure_L1833_spec c_Python_crossinterp_c__PyXI_FreeFailure_L1833_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1840-1846` (`_PyXI_GetFailureCode`). -/
def c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_fn : CFunc :=
  { name := "_PyXI_GetFailureCode"
    pyFile := "Python/crossinterp.c"
    lineStart := 1840
    lineEnd := 1846
    params := ["failure"]
    body := (.seq (.ifElse (.binop .eq (.var "failure") (.int 0)) (.ret (.var "_PyXI_ERR_NO_ERROR")) .nop) (.ret (.field (.var "failure") "code"))) }

def c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_spec : Prop :=
  ∀ (h : CHeap) (o_failure : Nat),
    (((evalBinOp .eq (.ptr o_failure) (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_fn [(.ptr o_failure)] h = .null)) ∧
    (((evalBinOp .eq (.ptr o_failure) (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_fn [(.ptr o_failure)] h = (h.fields o_failure "code")))

theorem c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_thm : c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_spec := by unfold c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_spec c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1860-1888` (`_PyXI_InitFailure`). -/
def c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn : CFunc :=
  { name := "_PyXI_InitFailure"
    pyFile := "Python/crossinterp.c"
    lineStart := 1860
    lineEnd := 1888
    params := ["failure", "code", "obj"]
    body := (.seq (.exprStmt (.opaque "compound_lit" [])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "msgobj" "PyObject_Str" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "msgobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "msg" "_copy_string_obj_raw" [(.var "msgobj"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msgobj")])) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.int 0)))))))))) }

def c_Python_crossinterp_c__PyXI_InitFailure_L1860_spec : Prop :=
  ∀ (h : CHeap) (a_failure : CVal) (a_code : CVal) (a_obj : CVal),
    (((evalBinOp .eq a_obj (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn [a_failure, a_code, a_obj] h = (.int 0))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Str" [a_obj] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn [a_failure, a_code, a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Str" [a_obj] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_copy_string_obj_raw" [(defaultCEnv "PyObject_Str" [a_obj] h).1, (.int 0)] (defaultCEnv "PyObject_Str" [a_obj] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn [a_failure, a_code, a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Str" [a_obj] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_copy_string_obj_raw" [(defaultCEnv "PyObject_Str" [a_obj] h).1, (.int 0)] (defaultCEnv "PyObject_Str" [a_obj] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn [a_failure, a_code, a_obj] h = (.int 0)))

theorem c_Python_crossinterp_c__PyXI_InitFailure_L1860_thm : c_Python_crossinterp_c__PyXI_InitFailure_L1860_spec := by unfold c_Python_crossinterp_c__PyXI_InitFailure_L1860_spec c_Python_crossinterp_c__PyXI_InitFailure_L1860_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1915-1924` (`xi_error_is_set`). -/
def c_Python_crossinterp_c_xi_error_is_set_L1915_fn : CFunc :=
  { name := "xi_error_is_set"
    pyFile := "Python/crossinterp.c"
    lineStart := 1915
    lineEnd := 1924
    params := ["error"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "error") "override") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "error") "override") "code") (.var "_PyXI_ERR_NO_ERROR"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .ne (.field (.field (.var "error") "override") "code") (.var "_PyXI_ERR_UNCAUGHT_EXCEPTION")) (.call "excinfo_is_set" [(.unop .addr (.field (.var "error") "uncaught"))]))])) (.ret (.int 1)))) .nop) (.ret (.call "excinfo_is_set" [(.unop .addr (.field (.var "error") "uncaught"))]))) }

def c_Python_crossinterp_c_xi_error_is_set_L1915_spec : Prop :=
  ∀ (h : CHeap) (o_error : Nat),
    (((evalBinOp .ne (h.fields o_error "override") (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_is_set_L1915_fn [(.ptr o_error)] h = (.int 1))) ∧
    (((evalBinOp .ne (h.fields o_error "override") (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_xi_error_is_set_L1915_fn [(.ptr o_error)] h = (defaultCEnv "excinfo_is_set" [(evalUnOp .addr (h.fields o_error "uncaught"))] h).1))

theorem c_Python_crossinterp_c_xi_error_is_set_L1915_thm : c_Python_crossinterp_c_xi_error_is_set_L1915_spec := by unfold c_Python_crossinterp_c_xi_error_is_set_L1915_spec c_Python_crossinterp_c_xi_error_is_set_L1915_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1965-1977` (`xi_error_set_override`). -/
def c_Python_crossinterp_c_xi_error_set_override_L1965_fn : CFunc :=
  { name := "xi_error_set_override"
    pyFile := "Python/crossinterp.c"
    lineStart := 1965
    lineEnd := 1977
    params := ["tstate", "err", "override"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "err") "override") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "override") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "override") "code") (.var "_PyXI_ERR_NO_ERROR"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "override") "code") (.var "_PyXI_ERR_UNCAUGHT_EXCEPTION"))])) (.seq (.assignField (.var "err") "override" (.unop .addr (.field (.var "err") "_override"))) (.seq (.exprStmt (.call "copy_xi_failure" [(.unop .addr (.field (.var "err") "_override")), (.var "override")])) (.assignField (.var "err") "interp" (.field (.var "tstate") "interp")))))))) }

def c_Python_crossinterp_c_xi_error_set_override_L1965_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_err : Nat) (o_override : Nat),
    (callCFuncHeap c_Python_crossinterp_c_xi_error_set_override_L1965_fn [(.ptr o_tstate), (.ptr o_err), (.ptr o_override)] h).fields = (((defaultCEnv "copy_xi_failure" [(evalUnOp .addr ((h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override"))).fields o_err "_override")), (.ptr o_override)] (h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override")))).2.setField o_err "interp" ((defaultCEnv "copy_xi_failure" [(evalUnOp .addr ((h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override"))).fields o_err "_override")), (.ptr o_override)] (h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override")))).2.fields o_tstate "interp"))).fields ∧
    (callCFuncHeap c_Python_crossinterp_c_xi_error_set_override_L1965_fn [(.ptr o_tstate), (.ptr o_err), (.ptr o_override)] h).exc = (((defaultCEnv "copy_xi_failure" [(evalUnOp .addr ((h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override"))).fields o_err "_override")), (.ptr o_override)] (h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override")))).2.setField o_err "interp" ((defaultCEnv "copy_xi_failure" [(evalUnOp .addr ((h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override"))).fields o_err "_override")), (.ptr o_override)] (h.setField o_err "override" (evalUnOp .addr (h.fields o_err "_override")))).2.fields o_tstate "interp"))).exc

theorem c_Python_crossinterp_c_xi_error_set_override_L1965_thm : c_Python_crossinterp_c_xi_error_set_override_L1965_spec := by unfold c_Python_crossinterp_c_xi_error_set_override_L1965_spec c_Python_crossinterp_c_xi_error_set_override_L1965_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1980-1986` (`xi_error_set_override_code`). -/
def c_Python_crossinterp_c_xi_error_set_override_code_L1980_fn : CFunc :=
  { name := "xi_error_set_override_code"
    pyFile := "Python/crossinterp.c"
    lineStart := 1980
    lineEnd := 1986
    params := ["tstate", "err", "code"]
    body := (.seq (.assignLocal "override" (.opaque "compound_lit" [])) (.seq (.assignField (.var "override") "code" (.var "code")) (.exprStmt (.call "xi_error_set_override" [(.var "tstate"), (.var "err"), (.unop .addr (.var "override"))])))) }

def c_Python_crossinterp_c_xi_error_set_override_code_L1980_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_err : CVal) (a_code : CVal),
    (callCFuncHeap c_Python_crossinterp_c_xi_error_set_override_code_L1980_fn [a_tstate, a_err, a_code] h).fields = ((defaultCEnv "xi_error_set_override" [a_tstate, a_err, (evalUnOp .addr (.opaque "compound_lit" []))] (match (.opaque "compound_lit" []) with | CVal.ptr o => h.setField o "code" a_code | _ => h)).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c_xi_error_set_override_code_L1980_fn [a_tstate, a_err, a_code] h).exc = ((defaultCEnv "xi_error_set_override" [a_tstate, a_err, (evalUnOp .addr (.opaque "compound_lit" []))] (match (.opaque "compound_lit" []) with | CVal.ptr o => h.setField o "code" a_code | _ => h)).2).exc

theorem c_Python_crossinterp_c_xi_error_set_override_code_L1980_thm : c_Python_crossinterp_c_xi_error_set_override_code_L1980_spec := by unfold c_Python_crossinterp_c_xi_error_set_override_code_L1980_spec c_Python_crossinterp_c_xi_error_set_override_code_L1980_fn; c_wp

/-- Mirror of `Python/crossinterp.c:2094-2100` (`_sharednsitem_is_initialized`). -/
def c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_fn : CFunc :=
  { name := "_sharednsitem_is_initialized"
    pyFile := "Python/crossinterp.c"
    lineStart := 2094
    lineEnd := 2100
    params := ["item"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "item") "name") (.int 0)) (.ret (.int 1)) .nop) (.ret (.int 0))) }

def c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (((evalBinOp .ne (h.fields o_item "name") (.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_fn [(.ptr o_item)] h = (.int 1))) ∧
    (((evalBinOp .ne (h.fields o_item "name") (.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_fn [(.ptr o_item)] h = (.int 0)))

theorem c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_thm : c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_spec := by unfold c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_spec c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_fn; c_wp

/-- Mirror of `Python/crossinterp.c:3133-3137` (`_Py_xi_global_state_fini`). -/
def c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_fn : CFunc :=
  { name := "_Py_xi_global_state_fini"
    pyFile := "Python/crossinterp.c"
    lineStart := 3133
    lineEnd := 3137
    params := ["state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.exprStmt (.call "xid_lookup_fini" [(.unop .addr (.field (.var "state") "data_lookup"))]))) }

def c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (callCFuncHeap c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_fn [(.ptr o_state)] h).fields = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr (h.fields o_state "data_lookup"))] h).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_fn [(.ptr o_state)] h).exc = ((defaultCEnv "xid_lookup_fini" [(evalUnOp .addr (h.fields o_state "data_lookup"))] h).2).exc

theorem c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_thm : c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_spec := by unfold c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_spec c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_fn; c_wp

/-- Mirror of `Python/crossinterp.c:3256-3261` (`_PyXI_FiniTypes`). -/
def c_Python_crossinterp_c__PyXI_FiniTypes_L3256_fn : CFunc :=
  { name := "_PyXI_FiniTypes"
    pyFile := "Python/crossinterp.c"
    lineStart := 3256
    lineEnd := 3261
    params := ["interp"]
    body := (.exprStmt (.call "fini_static_exctypes" [(.unop .addr (.field (.unop .addr (.field (.var "interp") "xi")) "exceptions")), (.var "interp")])) }

def c_Python_crossinterp_c__PyXI_FiniTypes_L3256_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FiniTypes_L3256_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "fini_static_exctypes" [(evalUnOp .addr (match (evalUnOp .addr (h.fields o_interp "xi")) with | CVal.ptr o => h.fields o "exceptions" | v => CVal.opaque "field:exceptions" [v])), (.ptr o_interp)] h).2).fields ∧
    (callCFuncHeap c_Python_crossinterp_c__PyXI_FiniTypes_L3256_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "fini_static_exctypes" [(evalUnOp .addr (match (evalUnOp .addr (h.fields o_interp "xi")) with | CVal.ptr o => h.fields o "exceptions" | v => CVal.opaque "field:exceptions" [v])), (.ptr o_interp)] h).2).exc

theorem c_Python_crossinterp_c__PyXI_FiniTypes_L3256_thm : c_Python_crossinterp_c__PyXI_FiniTypes_L3256_spec := by unfold c_Python_crossinterp_c__PyXI_FiniTypes_L3256_spec c_Python_crossinterp_c__PyXI_FiniTypes_L3256_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:495-500` (`_waiting_acquire`). -/
def c_Modules__interpchannelsmodule_c__waiting_acquire_L495_fn : CFunc :=
  { name := "_waiting_acquire"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 495
    lineEnd := 500
    params := ["waiting"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.var "WAITING_NO_STATUS"))])) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "waiting") "mutex"), (.int 0)])) (.assignField (.var "waiting") "status" (.var "WAITING_ACQUIRED")))) }

def c_Modules__interpchannelsmodule_c__waiting_acquire_L495_spec : Prop :=
  ∀ (h : CHeap) (o_waiting : Nat),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_acquire_L495_fn [(.ptr o_waiting)] h).fields = (((defaultCEnv "PyThread_acquire_lock" [(h.fields o_waiting "mutex"), (.int 0)] h).2.setField o_waiting "status" .null)).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_acquire_L495_fn [(.ptr o_waiting)] h).exc = (((defaultCEnv "PyThread_acquire_lock" [(h.fields o_waiting "mutex"), (.int 0)] h).2.setField o_waiting "status" .null)).exc

theorem c_Modules__interpchannelsmodule_c__waiting_acquire_L495_thm : c_Modules__interpchannelsmodule_c__waiting_acquire_L495_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_acquire_L495_spec c_Modules__interpchannelsmodule_c__waiting_acquire_L495_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:545-548` (`_channelitem_ID`). -/
def c_Modules__interpchannelsmodule_c__channelitem_ID_L545_fn : CFunc :=
  { name := "_channelitem_ID"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 545
    lineEnd := 548
    params := ["item"]
    body := (.ret (.var "item")) }

def c_Modules__interpchannelsmodule_c__channelitem_ID_L545_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_ID_L545_fn [a_item] h = a_item

theorem c_Modules__interpchannelsmodule_c__channelitem_ID_L545_thm : c_Modules__interpchannelsmodule_c__channelitem_ID_L545_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_ID_L545_spec c_Modules__interpchannelsmodule_c__channelitem_ID_L545_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:592-596` (`_channelitem_clear`). -/
def c_Modules__interpchannelsmodule_c__channelitem_clear_L592_fn : CFunc :=
  { name := "_channelitem_clear"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 592
    lineEnd := 596
    params := ["item"]
    body := (.seq (.assignField (.var "item") "next" (.int 0)) (.exprStmt (.call "_channelitem_clear_data" [(.var "item"), (.int 1)]))) }

def c_Modules__interpchannelsmodule_c__channelitem_clear_L592_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_L592_fn [(.ptr o_item)] h).fields = ((defaultCEnv "_channelitem_clear_data" [(.ptr o_item), (.int 1)] (h.setField o_item "next" (.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_clear_L592_fn [(.ptr o_item)] h).exc = ((defaultCEnv "_channelitem_clear_data" [(.ptr o_item), (.int 1)] (h.setField o_item "next" (.int 0))).2).exc

theorem c_Modules__interpchannelsmodule_c__channelitem_clear_L592_thm : c_Modules__interpchannelsmodule_c__channelitem_clear_L592_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_clear_L592_spec c_Modules__interpchannelsmodule_c__channelitem_clear_L592_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:599-609` (`_channelitem_new`). -/
def c_Modules__interpchannelsmodule_c__channelitem_new_L599_fn : CFunc :=
  { name := "_channelitem_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 599
    lineEnd := 609
    params := ["interpid", "data", "waiting", "unboundop"]
    body := (.seq (.callAssign "item" "PyMem_RawMalloc" [(.opaque "sizeof__channelitem" [])]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_channelitem_init" [(.var "item"), (.var "interpid"), (.var "data"), (.var "waiting"), (.var "unboundop")])) (.ret (.var "item"))))) }

def c_Modules__interpchannelsmodule_c__channelitem_new_L599_spec : Prop :=
  ∀ (h : CHeap) (a_interpid : CVal) (a_data : CVal) (a_waiting : CVal) (a_unboundop : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelitem" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_new_L599_fn [a_interpid, a_data, a_waiting, a_unboundop] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_new_L599_fn [a_interpid, a_data, a_waiting, a_unboundop] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelitem" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelitem_new_L599_fn [a_interpid, a_data, a_waiting, a_unboundop] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelitem" [])] h).1))

theorem c_Modules__interpchannelsmodule_c__channelitem_new_L599_thm : c_Modules__interpchannelsmodule_c__channelitem_new_L599_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_new_L599_spec c_Modules__interpchannelsmodule_c__channelitem_new_L599_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:612-616` (`_channelitem_free`). -/
def c_Modules__interpchannelsmodule_c__channelitem_free_L612_fn : CFunc :=
  { name := "_channelitem_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 612
    lineEnd := 616
    params := ["item"]
    body := (.seq (.exprStmt (.call "_channelitem_clear" [(.var "item")])) (.exprStmt (.call "PyMem_RawFree" [(.var "item")]))) }

def c_Modules__interpchannelsmodule_c__channelitem_free_L612_spec : Prop :=
  ∀ (h : CHeap) (a_item : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_free_L612_fn [a_item] h).fields = ((defaultCEnv "PyMem_RawFree" [a_item] (defaultCEnv "_channelitem_clear" [a_item] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_free_L612_fn [a_item] h).exc = ((defaultCEnv "PyMem_RawFree" [a_item] (defaultCEnv "_channelitem_clear" [a_item] h).2).2).exc

theorem c_Modules__interpchannelsmodule_c__channelitem_free_L612_thm : c_Modules__interpchannelsmodule_c__channelitem_free_L612_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_free_L612_spec c_Modules__interpchannelsmodule_c__channelitem_free_L612_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:629-641` (`_channelitem_popped`). -/
def c_Modules__interpchannelsmodule_c__channelitem_popped_L629_fn : CFunc :=
  { name := "_channelitem_popped"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 629
    lineEnd := 641
    params := ["item", "p_data", "p_waiting", "p_unboundop"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "item") "waiting") (.int 0)) (.binop .eq (.field (.field (.var "item") "waiting") "status") (.var "WAITING_ACQUIRED")))])) (.seq (.exprStmt (.field (.var "item") "data")) (.seq (.exprStmt (.field (.var "item") "waiting")) (.seq (.exprStmt (.field (.var "item") "unboundop")) (.seq (.assignField (.var "item") "data" (.int 0)) (.seq (.assignField (.var "item") "waiting" (.int 0)) (.exprStmt (.call "_channelitem_free" [(.var "item")])))))))) }

def c_Modules__interpchannelsmodule_c__channelitem_popped_L629_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_p_data : CVal) (a_p_waiting : CVal) (a_p_unboundop : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_popped_L629_fn [(.ptr o_item), a_p_data, a_p_waiting, a_p_unboundop] h).fields = ((defaultCEnv "_channelitem_free" [(.ptr o_item)] ((h.setField o_item "data" (.int 0)).setField o_item "waiting" (.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelitem_popped_L629_fn [(.ptr o_item), a_p_data, a_p_waiting, a_p_unboundop] h).exc = ((defaultCEnv "_channelitem_free" [(.ptr o_item)] ((h.setField o_item "data" (.int 0)).setField o_item "waiting" (.int 0))).2).exc

theorem c_Modules__interpchannelsmodule_c__channelitem_popped_L629_thm : c_Modules__interpchannelsmodule_c__channelitem_popped_L629_spec := by unfold c_Modules__interpchannelsmodule_c__channelitem_popped_L629_spec c_Modules__interpchannelsmodule_c__channelitem_popped_L629_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:679-690` (`_channelqueue_new`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_new_L679_fn : CFunc :=
  { name := "_channelqueue_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 679
    lineEnd := 690
    params := []
    body := (.seq (.callAssign "queue" "PyMem_RawMalloc" [(.opaque "sizeof__channelqueue" [])]) (.seq (.ifElse (.binop .eq (.var "queue") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "queue") "count" (.int 0)) (.seq (.assignField (.var "queue") "first" (.int 0)) (.seq (.assignField (.var "queue") "last" (.int 0)) (.ret (.var "queue"))))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_new_L679_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelqueue" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelqueue_new_L679_fn [] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_new_L679_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelqueue" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_new_L679_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelqueue" [])] h).1))

theorem c_Modules__interpchannelsmodule_c__channelqueue_new_L679_thm : c_Modules__interpchannelsmodule_c__channelqueue_new_L679_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_new_L679_spec c_Modules__interpchannelsmodule_c__channelqueue_new_L679_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:693-699` (`_channelqueue_clear`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_fn : CFunc :=
  { name := "_channelqueue_clear"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 693
    lineEnd := 699
    params := ["queue"]
    body := (.seq (.exprStmt (.call "_channelitem_free_all" [(.field (.var "queue") "first")])) (.seq (.assignField (.var "queue") "count" (.int 0)) (.seq (.assignField (.var "queue") "first" (.int 0)) (.assignField (.var "queue") "last" (.int 0))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_fn [(.ptr o_queue)] h).fields = (((((defaultCEnv "_channelitem_free_all" [(h.fields o_queue "first")] h).2.setField o_queue "count" (.int 0)).setField o_queue "first" (.int 0)).setField o_queue "last" (.int 0))).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_fn [(.ptr o_queue)] h).exc = (((((defaultCEnv "_channelitem_free_all" [(h.fields o_queue "first")] h).2.setField o_queue "count" (.int 0)).setField o_queue "first" (.int 0)).setField o_queue "last" (.int 0))).exc

theorem c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_thm : c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_spec c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:702-706` (`_channelqueue_free`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_free_L702_fn : CFunc :=
  { name := "_channelqueue_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 702
    lineEnd := 706
    params := ["queue"]
    body := (.seq (.exprStmt (.call "_channelqueue_clear" [(.var "queue")])) (.exprStmt (.call "PyMem_RawFree" [(.var "queue")]))) }

def c_Modules__interpchannelsmodule_c__channelqueue_free_L702_spec : Prop :=
  ∀ (h : CHeap) (a_queue : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelqueue_free_L702_fn [a_queue] h).fields = ((defaultCEnv "PyMem_RawFree" [a_queue] (defaultCEnv "_channelqueue_clear" [a_queue] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelqueue_free_L702_fn [a_queue] h).exc = ((defaultCEnv "PyMem_RawFree" [a_queue] (defaultCEnv "_channelqueue_clear" [a_queue] h).2).2).exc

theorem c_Modules__interpchannelsmodule_c__channelqueue_free_L702_thm : c_Modules__interpchannelsmodule_c__channelqueue_free_L702_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_free_L702_spec c_Modules__interpchannelsmodule_c__channelqueue_free_L702_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:858-869` (`_channelend_new`). -/
def c_Modules__interpchannelsmodule_c__channelend_new_L858_fn : CFunc :=
  { name := "_channelend_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 858
    lineEnd := 869
    params := ["interpid"]
    body := (.seq (.callAssign "end" "PyMem_RawMalloc" [(.opaque "sizeof__channelend" [])]) (.seq (.ifElse (.binop .eq (.var "end") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "end") "next" (.int 0)) (.seq (.assignField (.var "end") "interpid" (.var "interpid")) (.seq (.assignField (.var "end") "open" (.int 1)) (.ret (.var "end"))))))) }

def c_Modules__interpchannelsmodule_c__channelend_new_L858_spec : Prop :=
  ∀ (h : CHeap) (a_interpid : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelend" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelend_new_L858_fn [a_interpid] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__channelend_new_L858_fn [a_interpid] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelend" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelend_new_L858_fn [a_interpid] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof__channelend" [])] h).1))

theorem c_Modules__interpchannelsmodule_c__channelend_new_L858_thm : c_Modules__interpchannelsmodule_c__channelend_new_L858_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_new_L858_spec c_Modules__interpchannelsmodule_c__channelend_new_L858_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:141-146` (`_get_current_interp`). -/
def c_Modules__interpchannelsmodule_c__get_current_interp_L141_fn : CFunc :=
  { name := "_get_current_interp"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 141
    lineEnd := 146
    params := []
    body := (.ret (.call "PyInterpreterState_Get" [])) }

def c_Modules__interpchannelsmodule_c__get_current_interp_L141_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__interpchannelsmodule_c__get_current_interp_L141_fn [] h = (defaultCEnv "PyInterpreterState_Get" [] h).1

theorem c_Modules__interpchannelsmodule_c__get_current_interp_L141_thm : c_Modules__interpchannelsmodule_c__get_current_interp_L141_spec := by unfold c_Modules__interpchannelsmodule_c__get_current_interp_L141_spec c_Modules__interpchannelsmodule_c__get_current_interp_L141_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:149-162` (`_get_current_module`). -/
def c_Modules__interpchannelsmodule_c__get_current_module_L149_fn : CFunc :=
  { name := "_get_current_module"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 149
    lineEnd := 162
    params := []
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.str "_interpchannels")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyImport_GetModule" [(.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))])) (.ret (.var "mod")))))))) }

def c_Modules__interpchannelsmodule_c__get_current_module_L149_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_L149_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_L149_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_L149_fn [] h = (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpchannels")] h).2).1))

theorem c_Modules__interpchannelsmodule_c__get_current_module_L149_thm : c_Modules__interpchannelsmodule_c__get_current_module_L149_spec := by unfold c_Modules__interpchannelsmodule_c__get_current_module_L149_spec c_Modules__interpchannelsmodule_c__get_current_module_L149_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:165-171` (`get_module_from_owned_type`). -/
def c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_fn : CFunc :=
  { name := "get_module_from_owned_type"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 165
    lineEnd := 171
    params := ["cls"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cls") (.int 0))])) (.ret (.call "_get_current_module" []))) }

def c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_fn [a_cls] h = (defaultCEnv "_get_current_module" [] h).1

theorem c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_thm : c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_spec := by unfold c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_spec c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:176-182` (`get_module_from_type`). -/
def c_Modules__interpchannelsmodule_c_get_module_from_type_L176_fn : CFunc :=
  { name := "get_module_from_type"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 176
    lineEnd := 182
    params := ["cls"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cls") (.int 0))])) (.ret (.call "_get_current_module" []))) }

def c_Modules__interpchannelsmodule_c_get_module_from_type_L176_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_get_module_from_type_L176_fn [a_cls] h = (defaultCEnv "_get_current_module" [] h).1

theorem c_Modules__interpchannelsmodule_c_get_module_from_type_L176_thm : c_Modules__interpchannelsmodule_c_get_module_from_type_L176_spec := by unfold c_Modules__interpchannelsmodule_c_get_module_from_type_L176_spec c_Modules__interpchannelsmodule_c_get_module_from_type_L176_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:260-266` (`get_module_state`). -/
def c_Modules__interpchannelsmodule_c_get_module_state_L260_fn : CFunc :=
  { name := "get_module_state"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 260
    lineEnd := 266
    params := ["mod"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.int 0))])) (.seq (.callAssign "state" "PyModule_GetState" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state"))))) }

def c_Modules__interpchannelsmodule_c_get_module_state_L260_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpchannelsmodule_c_get_module_state_L260_fn [a_mod] h = (defaultCEnv "PyModule_GetState" [a_mod] h).1

theorem c_Modules__interpchannelsmodule_c_get_module_state_L260_thm : c_Modules__interpchannelsmodule_c_get_module_state_L260_spec := by unfold c_Modules__interpchannelsmodule_c_get_module_state_L260_spec c_Modules__interpchannelsmodule_c_get_module_state_L260_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:269-281` (`_get_current_module_state`). -/
def c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn : CFunc :=
  { name := "_get_current_module_state"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 269
    lineEnd := 281
    params := []
    body := (.seq (.callAssign "mod" "_get_current_module" []) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "_interpchannels")]) (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.var "state")))))) }

def c_Modules__interpchannelsmodule_c__get_current_module_state_L269_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "_interpchannels")] (defaultCEnv "_get_current_module" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "_interpchannels")] (defaultCEnv "_get_current_module" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn [] h = (defaultCEnv "get_module_state" [(defaultCEnv "PyImport_ImportModule" [(.str "_interpchannels")] (defaultCEnv "_get_current_module" [] h).2).1] (defaultCEnv "PyImport_ImportModule" [(.str "_interpchannels")] (defaultCEnv "_get_current_module" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn [] h = (defaultCEnv "get_module_state" [(defaultCEnv "_get_current_module" [] h).1] (defaultCEnv "_get_current_module" [] h).2).1))

theorem c_Modules__interpchannelsmodule_c__get_current_module_state_L269_thm : c_Modules__interpchannelsmodule_c__get_current_module_state_L269_spec := by unfold c_Modules__interpchannelsmodule_c__get_current_module_state_L269_spec c_Modules__interpchannelsmodule_c__get_current_module_state_L269_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:325-340` (`clear_module_state`). -/
def c_Modules__interpchannelsmodule_c_clear_module_state_L325_fn : CFunc :=
  { name := "clear_module_state"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 325
    lineEnd := 340
    params := ["state"]
    body := (.seq (.exprStmt (.call "clear_xid_types" [(.var "state")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelInfoType"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelNotFoundError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelClosedError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelEmptyError"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelNotEmptyError"))])) (.ret (.int 0))))))))) }

def c_Modules__interpchannelsmodule_c_clear_module_state_L325_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    callCFuncRet c_Modules__interpchannelsmodule_c_clear_module_state_L325_fn [(.ptr o_state)] h = (.int 0)

theorem c_Modules__interpchannelsmodule_c_clear_module_state_L325_thm : c_Modules__interpchannelsmodule_c_clear_module_state_L325_spec := by unfold c_Modules__interpchannelsmodule_c_clear_module_state_L325_spec c_Modules__interpchannelsmodule_c_clear_module_state_L325_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:462-475` (`_waiting_init`). -/
def c_Modules__interpchannelsmodule_c__waiting_init_L462_fn : CFunc :=
  { name := "_waiting_init"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 462
    lineEnd := 475
    params := ["waiting"]
    body := (.seq (.callAssign "mutex" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "mutex") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.int 0))))) }

def c_Modules__interpchannelsmodule_c__waiting_init_L462_spec : Prop :=
  ∀ (h : CHeap) (a_waiting : CVal),
    (((evalBinOp .eq (defaultCEnv "PyThread_allocate_lock" [] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__waiting_init_L462_fn [a_waiting] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c__waiting_init_L462_fn [a_waiting] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyThread_allocate_lock" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__waiting_init_L462_fn [a_waiting] h = (.int 0)))

theorem c_Modules__interpchannelsmodule_c__waiting_init_L462_thm : c_Modules__interpchannelsmodule_c__waiting_init_L462_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_init_L462_spec c_Modules__interpchannelsmodule_c__waiting_init_L462_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:489-492` (`_waiting_get_itemid`). -/
def c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_fn : CFunc :=
  { name := "_waiting_get_itemid"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 489
    lineEnd := 492
    params := ["waiting"]
    body := (.ret (.field (.var "waiting") "itemid")) }

def c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_spec : Prop :=
  ∀ (h : CHeap) (o_waiting : Nat),
    callCFuncRet c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_fn [(.ptr o_waiting)] h = (h.fields o_waiting "itemid")

theorem c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_thm : c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_spec := by unfold c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_spec c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_fn; c_wp

/-- Mirror of `Modules/_interpchannelsmodule.c:872-875` (`_channelend_free`). -/
def c_Modules__interpchannelsmodule_c__channelend_free_L872_fn : CFunc :=
  { name := "_channelend_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 872
    lineEnd := 875
    params := ["end"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "end")])) }

def c_Modules__interpchannelsmodule_c__channelend_free_L872_spec : Prop :=
  ∀ (h : CHeap) (a_end : CVal),
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelend_free_L872_fn [a_end] h).fields = ((defaultCEnv "PyMem_RawFree" [a_end] h).2).fields ∧
    (callCFuncHeap c_Modules__interpchannelsmodule_c__channelend_free_L872_fn [a_end] h).exc = ((defaultCEnv "PyMem_RawFree" [a_end] h).2).exc

theorem c_Modules__interpchannelsmodule_c__channelend_free_L872_thm : c_Modules__interpchannelsmodule_c__channelend_free_L872_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_free_L872_spec c_Modules__interpchannelsmodule_c__channelend_free_L872_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-crossinterp-c-session-is-active-L2571"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_session_is_active"]
    statement := "_session_is_active satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:2571-2574"
    status := .proven
    prop := ``c_Python_crossinterp_c__session_is_active_L2571_spec
    thm := some ``c_Python_crossinterp_c__session_is_active_L2571_thm },
  { id := "c-wp-Python-crossinterp-c-propagate-not-shareable-error-L2648"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_propagate_not_shareable_error"]
    statement := "_propagate_not_shareable_error satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:2648-2664"
    status := .proven
    prop := ``c_Python_crossinterp_c__propagate_not_shareable_error_L2648_spec
    thm := some ``c_Python_crossinterp_c__propagate_not_shareable_error_L2648_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-GetMainNamespace-L2970"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_GetMainNamespace"]
    statement := "_PyXI_GetMainNamespace satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:2970-2980"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_spec
    thm := some ``c_Python_crossinterp_c__PyXI_GetMainNamespace_L2970_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-GetPreserved-L3103"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_GetPreserved"]
    statement := "_PyXI_GetPreserved satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:3103-3110"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_GetPreserved_L3103_spec
    thm := some ``c_Python_crossinterp_c__PyXI_GetPreserved_L3103_thm },
  { id := "c-wp-Python-crossinterp-c-Py-xi-global-state-init-L3125"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_xi_global_state_init"]
    statement := "_Py_xi_global_state_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:3125-3130"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_xi_global_state_init_L3125_spec
    thm := some ``c_Python_crossinterp_c__Py_xi_global_state_init_L3125_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-NewFailure-L1821"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_NewFailure"]
    statement := "_PyXI_NewFailure satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1821-1830"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_NewFailure_L1821_spec
    thm := some ``c_Python_crossinterp_c__PyXI_NewFailure_L1821_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-FreeFailure-L1833"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_FreeFailure"]
    statement := "_PyXI_FreeFailure satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:1833-1837"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_FreeFailure_L1833_spec
    thm := some ``c_Python_crossinterp_c__PyXI_FreeFailure_L1833_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-GetFailureCode-L1840"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_GetFailureCode"]
    statement := "_PyXI_GetFailureCode satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1840-1846"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_spec
    thm := some ``c_Python_crossinterp_c__PyXI_GetFailureCode_L1840_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-InitFailure-L1860"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_InitFailure"]
    statement := "_PyXI_InitFailure satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:1860-1888"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_InitFailure_L1860_spec
    thm := some ``c_Python_crossinterp_c__PyXI_InitFailure_L1860_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-is-set-L1915"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_is_set"]
    statement := "xi_error_is_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1915-1924"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_is_set_L1915_spec
    thm := some ``c_Python_crossinterp_c_xi_error_is_set_L1915_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-set-override-L1965"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_set_override"]
    statement := "xi_error_set_override satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:1965-1977"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_set_override_L1965_spec
    thm := some ``c_Python_crossinterp_c_xi_error_set_override_L1965_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-set-override-code-L1980"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_set_override_code"]
    statement := "xi_error_set_override_code satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:1980-1986"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_set_override_code_L1980_spec
    thm := some ``c_Python_crossinterp_c_xi_error_set_override_code_L1980_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-is-initialized-L2094"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_is_initialized"]
    statement := "_sharednsitem_is_initialized satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:2094-2100"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_is_initialized_L2094_thm },
  { id := "c-wp-Python-crossinterp-c-Py-xi-global-state-fini-L3133"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_xi_global_state_fini"]
    statement := "_Py_xi_global_state_fini satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:3133-3137"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_spec
    thm := some ``c_Python_crossinterp_c__Py_xi_global_state_fini_L3133_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-FiniTypes-L3256"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_FiniTypes"]
    statement := "_PyXI_FiniTypes satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/crossinterp.c:3256-3261"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_FiniTypes_L3256_spec
    thm := some ``c_Python_crossinterp_c__PyXI_FiniTypes_L3256_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-acquire-L495"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_acquire"]
    statement := "_waiting_acquire satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:495-500"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_acquire_L495_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_acquire_L495_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-ID-L545"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_ID"]
    statement := "_channelitem_ID satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:545-548"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_ID_L545_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_ID_L545_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-clear-L592"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_clear"]
    statement := "_channelitem_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:592-596"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_clear_L592_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_clear_L592_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-new-L599"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_new"]
    statement := "_channelitem_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:599-609"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_new_L599_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_new_L599_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-free-L612"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_free"]
    statement := "_channelitem_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:612-616"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_free_L612_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_free_L612_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelitem-popped-L629"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelitem_popped"]
    statement := "_channelitem_popped satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:629-641"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelitem_popped_L629_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelitem_popped_L629_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-new-L679"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_new"]
    statement := "_channelqueue_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:679-690"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_new_L679_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_new_L679_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-clear-L693"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_clear"]
    statement := "_channelqueue_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:693-699"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_clear_L693_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-free-L702"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_free"]
    statement := "_channelqueue_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:702-706"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_free_L702_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_free_L702_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-new-L858"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_new"]
    statement := "_channelend_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:858-869"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_new_L858_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_new_L858_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-current-interp-L141"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_get_current_interp"]
    statement := "_get_current_interp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:141-146"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__get_current_interp_L141_spec
    thm := some ``c_Modules__interpchannelsmodule_c__get_current_interp_L141_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-current-module-L149"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_get_current_module"]
    statement := "_get_current_module satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:149-162"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__get_current_module_L149_spec
    thm := some ``c_Modules__interpchannelsmodule_c__get_current_module_L149_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-module-from-owned-type-L165"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["get_module_from_owned_type"]
    statement := "get_module_from_owned_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:165-171"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_spec
    thm := some ``c_Modules__interpchannelsmodule_c_get_module_from_owned_type_L165_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-module-from-type-L176"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["get_module_from_type"]
    statement := "get_module_from_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:176-182"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_get_module_from_type_L176_spec
    thm := some ``c_Modules__interpchannelsmodule_c_get_module_from_type_L176_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-module-state-L260"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["get_module_state"]
    statement := "get_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:260-266"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_get_module_state_L260_spec
    thm := some ``c_Modules__interpchannelsmodule_c_get_module_state_L260_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-get-current-module-state-L269"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_get_current_module_state"]
    statement := "_get_current_module_state satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:269-281"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__get_current_module_state_L269_spec
    thm := some ``c_Modules__interpchannelsmodule_c__get_current_module_state_L269_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-clear-module-state-L325"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["clear_module_state"]
    statement := "clear_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:325-340"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_clear_module_state_L325_spec
    thm := some ``c_Modules__interpchannelsmodule_c_clear_module_state_L325_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-init-L462"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_init"]
    statement := "_waiting_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:462-475"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_init_L462_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_init_L462_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-waiting-get-itemid-L489"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_waiting_get_itemid"]
    statement := "_waiting_get_itemid satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpchannelsmodule.c:489-492"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_spec
    thm := some ``c_Modules__interpchannelsmodule_c__waiting_get_itemid_L489_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-free-L872"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_free"]
    statement := "_channelend_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:872-875"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_free_L872_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_free_L872_thm }
]

end PyLean.CWP.CWave14c
