import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29ak

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/crossinterp.c:1322-1338` (`_excinfo_clear_type`). -/
def c_Python_crossinterp_c__excinfo_clear_type_L1322_fn : CFunc :=
  { name := "_excinfo_clear_type"
    pyFile := "Python/crossinterp.c"
    lineStart := 1322
    lineEnd := 1338
    params := ["info"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "info") "builtin") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.field (.var "info") "builtin") "tp_flags") (.binop .shl (.int 1) (.int 1)))])) (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsImmortal" [(.field (.var "info") "builtin")])]))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "info") "name") (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.field (.var "info") "name")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "info") "qualname") (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.field (.var "info") "qualname")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "info") "module") (.int 0)) (.exprStmt (.call "PyMem_RawFree" [(.field (.var "info") "module")])) .nop) (.exprStmt (.opaque "compound_lit" [])))))) }

def c_Python_crossinterp_c__excinfo_clear_type_L1322_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (let s_1 := defaultCEnv "_Py_IsImmortal" [(h.fields o_info "builtin")] h; (((evalBinOp .ne (h.fields o_info "builtin") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "name") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "qualname") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "module") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__excinfo_clear_type_L1322_fn [(CVal.ptr o_info)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__excinfo_clear_type_L1322_fn [(CVal.ptr o_info)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IsImmortal" [(h.fields o_info "builtin")] h; (((evalBinOp .ne (h.fields o_info "builtin") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "name") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "qualname") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_info "module") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__excinfo_clear_type_L1322_fn [(CVal.ptr o_info)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__excinfo_clear_type_L1322_fn [(CVal.ptr o_info)] h).exc = (s_1.2).exc)))

theorem c_Python_crossinterp_c__excinfo_clear_type_L1322_thm : c_Python_crossinterp_c__excinfo_clear_type_L1322_spec := by unfold c_Python_crossinterp_c__excinfo_clear_type_L1322_spec c_Python_crossinterp_c__excinfo_clear_type_L1322_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1341-1368` (`_excinfo_normalize_type`). -/
def c_Python_crossinterp_c__excinfo_normalize_type_L1341_fn : CFunc :=
  { name := "_excinfo_normalize_type"
    pyFile := "Python/crossinterp.c"
    lineStart := 1341
    lineEnd := 1368
    params := ["info", "p_module", "p_qualname"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "info") "name") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "info") "builtin") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "info") "qualname") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "info") "module") (.int 0))])) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.ret .void)))))) .nop) (.seq (.assignLocal "module" (.field (.var "info") "module")) (.seq (.assignLocal "qualname" (.field (.var "info") "qualname")) (.seq (.ifElse (.binop .eq (.var "qualname") (.int 0)) (.assignLocal "qualname" (.field (.var "info") "name")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "module") (.int 0))])) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "module"), (.str "builtins")]) (.int 0)) (.assignLocal "module" (.int 0)) (.ifElse (.binop .eq (.call "strcmp" [(.var "module"), (.str "__main__")]) (.int 0)) (.assignLocal "module" (.int 0)) .nop)) (.seq (.exprStmt (.var "qualname")) (.exprStmt (.var "module"))))))))) }

def c_Python_crossinterp_c__excinfo_normalize_type_L1341_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat) (a_p_module : CVal) (a_p_qualname : CVal),
    (((evalBinOp .eq (h.fields o_info "name") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__excinfo_normalize_type_L1341_fn [(CVal.ptr o_info), a_p_module, a_p_qualname] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "strcmp" [(h.fields o_info "module"), (CVal.str "builtins")] h; (((evalBinOp .eq (h.fields o_info "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_info "qualname") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__excinfo_normalize_type_L1341_fn [(CVal.ptr o_info), a_p_module, a_p_qualname] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__excinfo_normalize_type_L1341_fn [(CVal.ptr o_info), a_p_module, a_p_qualname] h).exc = (s_1.2).exc)))

theorem c_Python_crossinterp_c__excinfo_normalize_type_L1341_thm : c_Python_crossinterp_c__excinfo_normalize_type_L1341_spec := by unfold c_Python_crossinterp_c__excinfo_normalize_type_L1341_spec c_Python_crossinterp_c__excinfo_normalize_type_L1341_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1563-1619` (`_PyXI_excinfo_TypeAsObject`). -/
def c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_fn : CFunc :=
  { name := "_PyXI_excinfo_TypeAsObject"
    pyFile := "Python/crossinterp.c"
    lineStart := 1563
    lineEnd := 1619
    params := ["info"]
    body := (.seq (.callAssign "ns" "_PyNamespace_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "empty" (.int 1)) (.seq (.ifElse (.binop .ne (.field (.field (.var "info") "type") "name") (.int 0)) (.seq (.callAssign "name" "PyUnicode_FromString" [(.field (.field (.var "info") "type") "name")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "__name__"), (.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.assignLocal "empty" (.int 0))))))) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "info") "type") "qualname") (.int 0)) (.seq (.callAssign "qualname" "PyUnicode_FromString" [(.field (.field (.var "info") "type") "qualname")]) (.seq (.ifElse (.binop .eq (.var "qualname") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "__qualname__"), (.var "qualname")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "qualname")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.assignLocal "empty" (.int 0))))))) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "info") "type") "module") (.int 0)) (.seq (.callAssign "module" "PyUnicode_FromString" [(.field (.field (.var "info") "type") "module")]) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "__module__"), (.var "module")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "module")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.assignLocal "empty" (.int 0))))))) .nop) (.seq (.ifElse (.var "empty") (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "ns"))])) .nop) (.seq (.ret (.var "ns")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ns")])) (.ret (.int 0))))))))))) }

def c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (let s_1 := defaultCEnv "_PyNamespace_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_fn [(CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_thm : c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_spec := by unfold c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_spec c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1622-1684` (`_PyXI_excinfo_AsObject`). -/
def c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_fn : CFunc :=
  { name := "_PyXI_excinfo_AsObject"
    pyFile := "Python/crossinterp.c"
    lineStart := 1622
    lineEnd := 1684
    params := ["info"]
    body := (.seq (.callAssign "ns" "_PyNamespace_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "type" "_PyXI_excinfo_TypeAsObject" [(.var "info")]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.callAssign "type" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "type"), (.var "type")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "type")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.assignLocal "msg" (.ite (.binop .ne (.field (.var "info") "msg") (.int 0)) (.call "PyUnicode_FromString" [(.field (.var "info") "msg")]) (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]))) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "msg"), (.var "msg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.callAssign "formatted" "_PyXI_excinfo_format" [(.var "info")]) (.seq (.ifElse (.binop .eq (.var "formatted") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "formatted"), (.var "formatted")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "formatted")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.field (.var "info") "errdisplay") (.int 0)) (.seq (.callAssign "tbexc" "PyUnicode_FromString" [(.field (.var "info") "errdisplay")]) (.ifElse (.binop .eq (.var "tbexc") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "ns"), (.str "errdisplay"), (.var "tbexc")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tbexc")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))))) .nop) (.seq (.ret (.var "ns")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ns")])) (.ret (.int 0)))))))))))))))))))))) }

def c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (let s_1 := defaultCEnv "_PyNamespace_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_fn [(CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_thm : c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_spec := by unfold c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_spec c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1688-1713` (`_PyXI_NewExcInfo`). -/
def c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn : CFunc :=
  { name := "_PyXI_NewExcInfo"
    pyFile := "Python/crossinterp.c"
    lineStart := 1688
    lineEnd := 1713
    params := ["exc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.binop .or (.binop .eq (.var "exc") (.int 0)) (.binop .eq (.var "exc") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "missing exc")])) (.ret (.int 0))) .nop) (.seq (.callAssign "info" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyXI_excinfo" [])]) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))]) (.binop .and (.call "PyType_Check" [(.var "exc")]) (.call "PyType_HasFeature" [(.var "exc"), (.binop .shl (.int 1) (.int 30))]))) (.callAssign "failure" "_PyXI_excinfo_InitFromException" [(.var "info"), (.var "exc")]) (.callAssign "failure" "_PyXI_excinfo_InitFromObject" [(.var "info"), (.var "exc")])) (.seq (.ifElse (.binop .ne (.var "failure") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "info")])) (.seq (.exprStmt (.call "set_exc_with_cause" [(.var "PyExc_Exception"), (.var "failure")])) (.ret (.int 0)))) .nop) (.ret (.var "info")))))))) }

def c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_spec : Prop :=
  ∀ (h : CHeap) (o_exc : Nat),
    (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_exc) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn [(CVal.ptr o_exc)] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn [(CVal.ptr o_exc)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof__PyXI_excinfo" [])] s_1.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_exc) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn [(CVal.ptr o_exc)] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn [(CVal.ptr o_exc)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_thm : c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_spec := by unfold c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_spec c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1743-1790` (`_PyXI_ApplyErrorCode`). -/
def c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn : CFunc :=
  { name := "_PyXI_ApplyErrorCode"
    pyFile := "Python/crossinterp.c"
    lineStart := 1743
    lineEnd := 1790
    params := ["code", "interp"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "code") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "code") (.int (-1)))])) (.seq (.switch (.var "code") [(-2, (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_InterpreterError")]))), (-3, (.exprStmt (.call "PyErr_NoMemory" []))), (-4, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.exprStmt (.call "_PyErr_SetInterpreterAlreadyRunning" [])))), (-5, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "failed to get __main__ namespace")]))), (-6, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "failed to apply namespace to __main__")]))), (-7, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "failed to preserve objects across session")]))), (-8, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "failed to transfer exception between interpreters")]))), (-9, (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.int 0), (.int 0)])))] (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "unsupported error code %d"), (.var "code")]))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.unop .neg (.int 1))))))))) }

def c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_spec : Prop :=
  ∀ (h : CHeap) (i_code : Int) (a_interp : CVal),
    (i_code = (-4) → (callCFuncRet c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn [(CVal.int i_code), a_interp] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (i_code = (-2) → ((callCFuncHeap c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn [(CVal.int i_code), a_interp] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn [(CVal.int i_code), a_interp] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (i_code = (-3) → ((callCFuncHeap c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn [(CVal.int i_code), a_interp] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn [(CVal.int i_code), a_interp] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_thm : c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_spec := by unfold c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_spec c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2014-2066` (`_PyXI_ApplyError`). -/
def c_Python_crossinterp_c__PyXI_ApplyError_L2014_fn : CFunc :=
  { name := "_PyXI_ApplyError"
    pyFile := "Python/crossinterp.c"
    lineStart := 2014
    lineEnd := 2066
    params := ["error", "failure"]
    body := (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.ifElse (.binop .ne (.var "failure") (.int 0)) (.seq (.exprStmt (.call "xi_error_clear" [(.var "error")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "code" (.int (-1))) (.seq (.ifElse (.binop .ne (.field (.var "error") "override") (.int 0)) (.seq (.assignLocal "code" (.field (.field (.var "error") "override") "code")) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "code") (.int 0))]))) .nop) (.seq (.ifElse (.binop .eq (.var "code") (.int (-1))) (.ret (.call "_PyXI_excinfo_AsObject" [(.unop .addr (.field (.var "error") "uncaught"))])) (.ifElse (.binop .eq (.var "code") (.int (-9))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.assignLocal "cause" (.int 0)) (.seq (.ifElse (.call "excinfo_is_set" [(.unop .addr (.field (.var "error") "uncaught"))]) (.seq (.exprStmt (.call "_PyXI_excinfo_Apply" [(.unop .addr (.field (.var "error") "uncaught")), (.var "PyExc_Exception")])) (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")])) .nop) (.seq (.assignLocal "msg" (.ite (.binop .ne (.field (.var "error") "override") (.int 0)) (.field (.field (.var "error") "override") "msg") (.field (.field (.var "error") "uncaught") "msg"))) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.var "msg"), (.var "cause")])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cause")]))))))) (.seq (.exprStmt (.call "_PyXI_ApplyErrorCode" [(.var "code"), (.field (.var "error") "interp")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "error") "override") (.int 0)) (.binop .eq (.field (.field (.var "error") "override") "msg") (.int 0)))])) (.ifElse (.call "excinfo_is_set" [(.unop .addr (.field (.var "error") "uncaught"))]) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyXI_excinfo_Apply" [(.unop .addr (.field (.var "error") "uncaught")), (.var "PyExc_InterpreterError")])) (.seq (.callAssign "exc2" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyException_SetContext" [(.var "exc"), (.var "exc2")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))) .nop))))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.int 0)))))))) }

def c_Python_crossinterp_c__PyXI_ApplyError_L2014_spec : Prop :=
  ∀ (h : CHeap) (o_error : Nat) (a_failure : CVal),
    (((evalBinOp .ne a_failure (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_ApplyError_L2014_fn [(CVal.ptr o_error), a_failure] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyXI_excinfo_AsObject" [(evalUnOp .addr (s_1.2.fields o_error "uncaught"))] s_1.2; (((evalBinOp .ne a_failure (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_error "override") (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int (-1)) (CVal.int (-1)))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_ApplyError_L2014_fn [(CVal.ptr o_error), a_failure] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyXI_excinfo_AsObject" [(evalUnOp .addr (s_1.2.fields o_error "uncaught"))] s_1.2; (((evalBinOp .ne a_failure (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_error "override") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_error "override") "code") (CVal.int (-1)))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_ApplyError_L2014_fn [(CVal.ptr o_error), a_failure] h = s_2.1)))

theorem c_Python_crossinterp_c__PyXI_ApplyError_L2014_thm : c_Python_crossinterp_c__PyXI_ApplyError_L2014_spec := by unfold c_Python_crossinterp_c__PyXI_ApplyError_L2014_spec c_Python_crossinterp_c__PyXI_ApplyError_L2014_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2245-2296` (`_sharedns_check_consistency`). -/
def c_Python_crossinterp_c__sharedns_check_consistency_L2245_fn (fuel : Nat) : CFunc :=
  { name := "_sharedns_check_consistency"
    pyFile := "Python/crossinterp.c"
    lineStart := 2245
    lineEnd := 2296
    params := ["ns"]
    body := (.seq (.ifElse (.unop .not (.call "_sharedns_check_counts" [(.var "ns")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.ifElse (.binop .gt (.field (.var "ns") "numvalues") (.int 0)) (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.int 0)))) (.seq (.ifElse (.unop .not (.call "_sharednsitem_is_initialized" [(.var "item")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "interpid0" (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.call "_sharednsitem_has_value" [(.var "item"), (.unop .addr (.var "interpid0"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 1))) (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "numvalues")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.ifElse (.unop .not (.call "_sharednsitem_is_initialized" [(.var "item")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "interpid" (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.call "_sharednsitem_has_value" [(.var "item"), (.unop .addr (.var "interpid"))])) (.ret (.int 0)) .nop) (.ifElse (.binop .ne (.var "interpid") (.var "interpid0")) (.ret (.int 0)) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))))) .nop) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "numnames")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.ifElse (.unop .not (.call "_sharednsitem_is_initialized" [(.var "item")])) (.ret (.int 0)) .nop) (.ifElse (.call "_sharednsitem_has_value" [(.var "item"), (.int 0)]) (.ret (.int 0)) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "maxitems")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.ifElse (.call "_sharednsitem_is_initialized" [(.var "item")]) (.ret (.int 0)) .nop) (.ifElse (.call "_sharednsitem_has_value" [(.var "item"), (.int 0)]) (.ret (.int 0)) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))))))) }

def c_Python_crossinterp_c__sharedns_check_consistency_L2245_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ns : Nat),
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_crossinterp_c__sharedns_check_consistency_L2245_fn (fuel + 2)) [(CVal.ptr o_ns)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "_sharednsitem_is_initialized" [(evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ns "items") (CVal.int 0)))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .gt (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_crossinterp_c__sharedns_check_consistency_L2245_fn (fuel + 2)) [(CVal.ptr o_ns)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__sharedns_check_consistency_L2245_thm : c_Python_crossinterp_c__sharedns_check_consistency_L2245_spec := by unfold c_Python_crossinterp_c__sharedns_check_consistency_L2245_spec c_Python_crossinterp_c__sharedns_check_consistency_L2245_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2336-2379` (`_sharedns_free`). -/
def c_Python_crossinterp_c__sharedns_free_L2336_fn (fuel : Nat) : CFunc :=
  { name := "_sharedns_free"
    pyFile := "Python/crossinterp.c"
    lineStart := 2336
    lineEnd := 2379
    params := ["ns"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharedns_check_counts" [(.var "ns")])])) (.seq (.assignLocal "i" (.int 0)) (.seq (.ifElse (.binop .gt (.field (.var "ns") "numvalues") (.int 0)) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.call "PyInterpreterState_Get" [])]) (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "numvalues")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharednsitem_is_initialized" [(.var "item")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharednsitem_has_value" [(.var "item"), (.unop .addr (.var "interpid_i"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "interpid_i") (.var "interpid"))])) (.exprStmt (.call "_sharednsitem_clear" [(.var "item")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "numnames")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharednsitem_is_initialized" [(.var "item")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_sharednsitem_has_value" [(.var "item"), (.int 0)]))])) (.exprStmt (.call "_sharednsitem_clear" [(.var "item")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "maxitems")) (.seq (.seq (.assignLocal "item" (.unop .addr (.index (.field (.var "ns") "items") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_sharednsitem_is_initialized" [(.var "item")]))])) (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_sharednsitem_has_value" [(.var "item"), (.int 0)]))])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "PyMem_RawFree" [(.var "ns")]))))))) }

def c_Python_crossinterp_c__sharedns_free_L2336_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ns : Nat),
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; (((evalBinOp .gt (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_ns "numnames"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_ns "maxitems"))).truthy = false → ((callCFuncHeap (c_Python_crossinterp_c__sharedns_free_L2336_fn (fuel + 2)) [(CVal.ptr o_ns)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_crossinterp_c__sharedns_free_L2336_fn (fuel + 2)) [(CVal.ptr o_ns)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "PyInterpreterState_Get" [] s_1.2; let s_3 := defaultCEnv "PyInterpreterState_GetID" [s_2.1] s_2.2; (((evalBinOp .gt (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_ns "numvalues"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_ns "numnames"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_ns "maxitems"))).truthy = false → ((callCFuncHeap (c_Python_crossinterp_c__sharedns_free_L2336_fn (fuel + 2)) [(CVal.ptr o_ns)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_crossinterp_c__sharedns_free_L2336_fn (fuel + 2)) [(CVal.ptr o_ns)] h).exc = (s_3.2).exc)))

theorem c_Python_crossinterp_c__sharedns_free_L2336_thm : c_Python_crossinterp_c__sharedns_free_L2336_spec := by unfold c_Python_crossinterp_c__sharedns_free_L2336_spec c_Python_crossinterp_c__sharedns_free_L2336_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2672-2784` (`_PyXI_Enter`). -/
def c_Python_crossinterp_c__PyXI_Enter_L2672_fn : CFunc :=
  { name := "_PyXI_Enter"
    pyFile := "Python/crossinterp.c"
    lineStart := 2672
    lineEnd := 2784
    params := ["session", "interp", "nsupdates", "result"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sharedns" (.int 0)) (.seq (.ifElse (.binop .ne (.var "nsupdates") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "nsupdates")]), (.binop .shl (.int 1) (.int 29))])])) (.seq (.callAssign "len" "PyDict_Size" [(.var "nsupdates")]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.assignField (.var "result") "errcode" (.int (-6))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .gt (.var "len") (.int 0)) (.seq (.callAssign "sharedns" "_create_sharedns" [(.var "nsupdates")]) (.seq (.ifElse (.binop .eq (.var "sharedns") (.int 0)) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.assignField (.var "result") "errcode" (.int (-6))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "fallback" (.int 0)) (.seq (.assignLocal "_err" (.opaque "compound_lit" [])) (.ifElse (.binop .lt (.call "_fill_sharedns" [(.var "sharedns"), (.var "nsupdates"), (.var "fallback"), (.unop .addr (.var "_err"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.ifElse (.binop .eq (.field (.var "_err") "code") (.int 0)) (.assignField (.var "_err") "code" (.int (-1))) .nop) (.seq (.exprStmt (.call "_destroy_sharedns" [(.var "sharedns")])) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "_err") "msg") (.int 0))])) (.assignField (.var "result") "errcode" (.field (.var "_err") "code"))) .nop) (.ret (.unop .neg (.int 1))))))) .nop))))) .nop)))) .nop) (.seq (.exprStmt (.call "_enter_session" [(.var "session"), (.var "interp")])) (.seq (.assignLocal "override" (.opaque "compound_lit" [])) (.seq (.assignField (.var "override") "code" (.int (-1))) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "_PyInterpreterState_SetRunningMain" [(.var "interp")]) (.int 0)) (.assignField (.var "override") "code" (.int (-4))) .nop) (.seq (.assignField (.var "session") "running" (.int 1)) (.seq (.ifElse (.binop .ne (.var "sharedns") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_ensure_main_ns" [(.var "session"), (.unop .addr (.var "override"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_apply_sharedns" [(.var "sharedns"), (.field (.var "session") "main_ns"), (.int 0)]) (.int 0)) (.assignField (.var "override") "code" (.int (-6))) .nop) (.exprStmt (.call "_destroy_sharedns" [(.var "sharedns")])))) .nop) (.seq (.assignField (.var "override") "code" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "override") "code") (.int 0))])) (.seq (.assignLocal "err" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "failure" "capture_session_error" [(.var "session"), (.unop .addr (.var "err")), (.unop .addr (.var "override"))]) (.seq (.exprStmt (.call "_exit_session" [(.var "session")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .ne (.var "sharedns") (.int 0)) (.exprStmt (.call "_destroy_sharedns" [(.var "sharedns")])) .nop) (.seq (.callAssign "excinfo" "_PyXI_ApplyError" [(.unop .addr (.var "err")), (.var "failure")]) (.seq (.exprStmt (.call "xi_error_clear" [(.unop .addr (.var "err"))])) (.seq (.ifElse (.binop .ne (.var "excinfo") (.int 0)) (.ifElse (.binop .ne (.var "result") (.int 0)) (.assignField (.var "result") "excinfo" (.var "excinfo")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "excinfo")]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.ret (.unop .neg (.int 1)))))))))))))))))))))))))) }

def c_Python_crossinterp_c__PyXI_Enter_L2672_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_interp : CVal) (o_nsupdates : Nat) (o_result : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_nsupdates "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyDict_Size" [(CVal.ptr o_nsupdates)] s_2.2; (((evalBinOp .ne (CVal.ptr o_nsupdates) (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Enter_L2672_fn [(CVal.ptr o_session), a_interp, (CVal.ptr o_nsupdates), (CVal.ptr o_result)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_nsupdates "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyDict_Size" [(CVal.ptr o_nsupdates)] s_2.2; (((evalBinOp .ne (CVal.ptr o_nsupdates) (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_Enter_L2672_fn [(CVal.ptr o_session), a_interp, (CVal.ptr o_nsupdates), (CVal.ptr o_result)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_crossinterp_c__PyXI_Enter_L2672_thm : c_Python_crossinterp_c__PyXI_Enter_L2672_spec := by unfold c_Python_crossinterp_c__PyXI_Enter_L2672_spec c_Python_crossinterp_c__PyXI_Enter_L2672_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2791-2890` (`_PyXI_Exit`). -/
def c_Python_crossinterp_c__PyXI_Exit_L2791_fn : CFunc :=
  { name := "_PyXI_Exit"
    pyFile := "Python/crossinterp.c"
    lineStart := 2791
    lineEnd := 2890
    params := ["session", "override", "result"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "err" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "failure" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "override") (.int 0)) (.binop .eq (.field (.var "override") "code") (.int 0))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "override") "msg") (.int 0))])) (.assignLocal "override" (.int 0))) .nop) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.callAssign "failure" "capture_session_error" [(.var "session"), (.unop .addr (.var "err")), (.var "override")]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "override") (.int 0))]))) (.seq (.assignLocal "preserved" (.int 0)) (.seq (.assignLocal "preservedobj" (.int 0)) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.assignLocal "_override" (.opaque "compound_lit" [])) (.ifElse (.binop .lt (.call "_pop_preserved" [(.var "session"), (.unop .addr (.var "preserved")), (.unop .addr (.var "preservedobj")), (.unop .addr (.var "_override"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "preserved") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "preservedobj") (.int 0))])) (.ifElse (.call "xi_error_is_set" [(.unop .addr (.var "err"))]) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while capturing preserved objects")])) (.exprStmt (.call "clear_xi_failure" [(.unop .addr (.var "_override"))]))) (.seq (.ifElse (.binop .eq (.field (.var "_override") "code") (.int 0)) (.assignField (.var "_override") "code" (.int (-1))) .nop) (.callAssign "failure" "capture_session_error" [(.var "session"), (.unop .addr (.var "err")), (.unop .addr (.var "_override"))]))))) .nop))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "_exit_session" [(.var "session")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "preserved") (.int 0)) (.binop .eq (.var "preservedobj") (.int 0)))])) (.seq (.ifElse (.binop .lt (.call "_finish_preserved" [(.var "preserved"), (.unop .addr (.var "preservedobj"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "preservedobj") (.int 0))])) (.ifElse (.call "xi_error_is_set" [(.unop .addr (.var "err"))]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while capturing preserved objects")])) (.seq (.exprStmt (.call "xi_error_set_override_code" [(.var "tstate"), (.unop .addr (.var "err")), (.int (-7))])) (.exprStmt (.call "_propagate_not_shareable_error" [(.var "tstate"), (.field (.var "err") "override")]))))) .nop) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.seq (.assignField (.var "result") "preserved" (.var "preservedobj")) (.assignField (.var "result") "errcode" (.ite (.binop .ne (.field (.var "err") "override") (.int 0)) (.field (.field (.var "err") "override") "code") (.int 0)))) .nop) (.seq (.ifElse (.call "xi_error_is_set" [(.unop .addr (.var "err"))]) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.callAssign "excinfo" "_PyXI_ApplyError" [(.unop .addr (.var "err")), (.var "failure")]) (.seq (.ifElse (.binop .eq (.var "excinfo") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.ifElse (.binop .and (.binop .ne (.var "result") (.int 0)) (.unop .not (.call "xi_error_has_override" [(.unop .addr (.var "err"))]))) (.seq (.exprStmt (.call "_PyXI_ClearResult" [(.var "result")])) (.exprStmt (.opaque "compound_lit" []))) .nop)) (.ifElse (.binop .ne (.var "result") (.int 0)) (.assignField (.var "result") "excinfo" (.var "excinfo")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "excinfo")])))) (.exprStmt (.call "xi_error_clear" [(.unop .addr (.var "err"))])))))) .nop) (.ret (.var "res")))))))))))))))))) }

def c_Python_crossinterp_c__PyXI_Exit_L2791_spec : Prop :=
  ∀ (h : CHeap) (a_session : CVal) (o_override : Nat) (o_result : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; let s_3 := defaultCEnv "capture_session_error" [a_session, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_exit_session" [a_session] s_4.2; let s_6 := defaultCEnv "_PyThreadState_GET" [] s_5.2; let s_7 := defaultCEnv "_finish_preserved" [(CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_6.2; let s_8 := defaultCEnv "xi_error_is_set" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_7.2; let s_9 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while capturing preserved objects")] s_8.2; let s_10 := defaultCEnv "xi_error_is_set" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_9.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_override) (CVal.int 0)) (evalBinOp .eq (s_1.2.fields o_override "code") (CVal.int 0)))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (s_8.1).truthy = true → ((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = false → (s_10.1).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_Exit_L2791_fn [a_session, (CVal.ptr o_override), (CVal.ptr o_result)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyXI_Exit_L2791_thm : c_Python_crossinterp_c__PyXI_Exit_L2791_spec := by unfold c_Python_crossinterp_c__PyXI_Exit_L2791_spec c_Python_crossinterp_c__PyXI_Exit_L2791_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2896-2934` (`capture_session_error`). -/
def c_Python_crossinterp_c_capture_session_error_L2896_fn : CFunc :=
  { name := "capture_session_error"
    pyFile := "Python/crossinterp.c"
    lineStart := 2896
    lineEnd := 2934
    params := ["session", "err", "override"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_session_is_active" [(.var "session")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "xi_error_is_set" [(.var "err")]))])) (.seq (.assignLocal "tstate" (.field (.var "session") "init_tstate")) (.seq (.ifElse (.binop .ne (.var "override") (.int 0)) (.ifElse (.binop .eq (.field (.var "override") "code") (.int (-1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "override") "msg") (.int 0))])) (.assignLocal "override" (.int 0))) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "override") "code") (.int 0))]))) .nop) (.seq (.assignLocal "failure" (.int 0)) (.seq (.callAssign "exc" "xi_error_resolve_current_exc" [(.var "tstate"), (.var "override")]) (.seq (.ifElse (.binop .ne (.var "exc") (.int 0)) (.seq (.callAssign "failure" "xi_error_set_exc" [(.var "tstate"), (.var "err"), (.var "exc")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.var "failure")])) .nop))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "override") (.int 0)) (.binop .eq (.var "failure") (.int 0))) (.exprStmt (.call "xi_error_set_override" [(.var "tstate"), (.var "err"), (.var "override")])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.ret (.var "failure"))))))))))) }

def c_Python_crossinterp_c_capture_session_error_L2896_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_err : CVal) (o_override : Nat),
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "xi_error_is_set" [a_err] s_1.2; let s_3 := defaultCEnv "xi_error_resolve_current_exc" [(s_2.2.fields o_session "init_tstate"), (CVal.int 0)] s_2.2; (((evalBinOp .ne (CVal.ptr o_override) (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_2.2.fields o_override "code") (CVal.int (-1)))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_crossinterp_c_capture_session_error_L2896_fn [(CVal.ptr o_session), a_err, (CVal.ptr o_override)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c_capture_session_error_L2896_thm : c_Python_crossinterp_c_capture_session_error_L2896_spec := by unfold c_Python_crossinterp_c_capture_session_error_L2896_spec c_Python_crossinterp_c_capture_session_error_L2896_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2984-3043` (`_pop_preserved`). -/
def c_Python_crossinterp_c__pop_preserved_L2984_fn : CFunc :=
  { name := "_pop_preserved"
    pyFile := "Python/crossinterp.c"
    lineStart := 2984
    lineEnd := 3043
    params := ["session", "p_xidata", "p_obj", "p_failure"]
    body := (.seq (.assignLocal "failure" (.opaque "compound_lit" [])) (.seq (.assignLocal "xidata" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_PyThreadState_GET" []) (.field (.var "session") "init_tstate"))])) (.seq (.ifElse (.binop .eq (.field (.var "session") "_preserved") (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "session") "init_tstate") (.field (.var "session") "prev_tstate")) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.field (.var "session") "_preserved")) (.seq (.assignField (.var "session") "_preserved" (.int 0)) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "len" "PyDict_Size" [(.field (.var "session") "_preserved")]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.assignField (.var "failure") "code" (.int (-7))) (.ifElse (.binop .eq (.var "len") (.int 0)) (.exprStmt (.int 0)) (.seq (.callAssign "xidata" "_create_sharedns" [(.field (.var "session") "_preserved")]) (.seq (.ifElse (.binop .eq (.var "xidata") (.int 0)) (.assignField (.var "failure") "code" (.int (-7))) .nop) (.seq (.ifElse (.binop .lt (.call "_fill_sharedns" [(.var "xidata"), (.field (.var "session") "_preserved"), (.int 1), (.unop .addr (.var "failure"))]) (.int 0)) (.ifElse (.binop .ne (.field (.var "failure") "code") (.int (-9))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "failure") "msg") (.int 0))])) (.assignField (.var "failure") "code" (.int (-7)))) .nop) .nop) (.exprStmt (.var "xidata"))))))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "session") "_preserved"))])) (.seq (.ret (.int 0)) (.seq (.ifElse (.binop .ne (.var "p_failure") (.int 0)) (.exprStmt (.var "failure")) .nop) (.seq (.ifElse (.binop .ne (.var "xidata") (.int 0)) (.exprStmt (.call "_destroy_sharedns" [(.var "xidata")])) .nop) (.ret (.unop .neg (.int 1))))))))))))))) }

def c_Python_crossinterp_c__pop_preserved_L2984_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_p_xidata : CVal) (a_p_obj : CVal) (a_p_failure : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (s_1.2.fields o_session "_preserved") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__pop_preserved_L2984_fn [(CVal.ptr o_session), a_p_xidata, a_p_obj, a_p_failure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (s_1.2.fields o_session "_preserved") (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_session "init_tstate") (s_1.2.fields o_session "prev_tstate"))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__pop_preserved_L2984_fn [(CVal.ptr o_session), a_p_xidata, a_p_obj, a_p_failure] h).fields o_session "_preserved" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "_preserved" → (callCFuncHeap c_Python_crossinterp_c__pop_preserved_L2984_fn [(CVal.ptr o_session), a_p_xidata, a_p_obj, a_p_failure] h).fields o_session f' = h.fields o_session f') ∧ callCFuncRet c_Python_crossinterp_c__pop_preserved_L2984_fn [(CVal.ptr o_session), a_p_xidata, a_p_obj, a_p_failure] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__pop_preserved_L2984_thm : c_Python_crossinterp_c__pop_preserved_L2984_spec := by unfold c_Python_crossinterp_c__pop_preserved_L2984_spec c_Python_crossinterp_c__pop_preserved_L2984_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:3046-3068` (`_finish_preserved`). -/
def c_Python_crossinterp_c__finish_preserved_L3046_fn : CFunc :=
  { name := "_finish_preserved"
    pyFile := "Python/crossinterp.c"
    lineStart := 3046
    lineEnd := 3068
    params := ["xidata", "p_preserved"]
    body := (.seq (.ifElse (.binop .eq (.var "xidata") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .ne (.var "p_preserved") (.int 0)) (.seq (.callAssign "ns" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_apply_sharedns" [(.var "xidata"), (.var "ns"), (.int 0)]) (.int 0)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "ns"))])) .nop) (.exprStmt (.var "ns"))))) .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "_destroy_sharedns" [(.var "xidata")])) (.ret (.var "res"))))))) }

def c_Python_crossinterp_c__finish_preserved_L3046_spec : Prop :=
  ∀ (h : CHeap) (a_xidata : CVal) (a_p_preserved : CVal),
    (((evalBinOp .eq a_xidata (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__finish_preserved_L3046_fn [a_xidata, a_p_preserved] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_xidata (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_preserved (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__finish_preserved_L3046_fn [a_xidata, a_p_preserved] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyDict_New" [] h; let s_2 := defaultCEnv "_apply_sharedns" [a_xidata, s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .eq a_xidata (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_preserved (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__finish_preserved_L3046_fn [a_xidata, a_p_preserved] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__finish_preserved_L3046_thm : c_Python_crossinterp_c__finish_preserved_L3046_spec := by unfold c_Python_crossinterp_c__finish_preserved_L3046_spec c_Python_crossinterp_c__finish_preserved_L3046_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:3071-3100` (`_PyXI_Preserve`). -/
def c_Python_crossinterp_c__PyXI_Preserve_L3071_fn : CFunc :=
  { name := "_PyXI_Preserve"
    pyFile := "Python/crossinterp.c"
    lineStart := 3071
    lineEnd := 3100
    params := ["session", "name", "value", "p_failure"]
    body := (.seq (.assignLocal "failure" (.opaque "compound_lit" [])) (.seq (.ifElse (.unop .not (.call "_session_is_active" [(.var "session")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "session not active")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "session") "_preserved") (.int 0)) (.seq (.assignField (.var "session") "_preserved" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "session") "_preserved") (.int 0)) (.seq (.exprStmt (.call "set_exc_with_cause" [(.var "PyExc_RuntimeError"), (.str "failed to initialize preserved objects")])) (.assignField (.var "failure") "code" (.int (-7)))) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.field (.var "session") "_preserved"), (.var "name"), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "set_exc_with_cause" [(.var "PyExc_RuntimeError"), (.str "failed to preserve object")])) (.assignField (.var "failure") "code" (.int (-7)))) .nop) (.seq (.ret (.int 0)) (.seq (.ifElse (.binop .ne (.var "p_failure") (.int 0)) (.exprStmt (.var "failure")) .nop) (.ret (.unop .neg (.int 1))))))))) }

def c_Python_crossinterp_c__PyXI_Preserve_L3071_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_name : CVal) (a_value : CVal) (a_p_failure : CVal),
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXI_Preserve_L3071_fn [(CVal.ptr o_session), a_name, a_value, a_p_failure] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__PyXI_Preserve_L3071_fn [(CVal.ptr o_session), a_name, a_value, a_p_failure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "PyDict_SetItemString" [(s_1.2.fields o_session "_preserved"), a_name, a_value] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_session "_preserved") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Preserve_L3071_fn [(CVal.ptr o_session), a_name, a_value, a_p_failure] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyXI_Preserve_L3071_thm : c_Python_crossinterp_c__PyXI_Preserve_L3071_spec := by unfold c_Python_crossinterp_c__PyXI_Preserve_L3071_spec c_Python_crossinterp_c__PyXI_Preserve_L3071_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:3140-3163` (`_Py_xi_state_init`). -/
def c_Python_crossinterp_c__Py_xi_state_init_L3140_fn : CFunc :=
  { name := "_Py_xi_state_init"
    pyFile := "Python/crossinterp.c"
    lineStart := 3140
    lineEnd := 3163
    params := ["state", "interp"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "interp") (.int 0)) (.binop .eq (.var "state") (.unop .addr (.field (.var "interp") "xi"))))])) (.seq (.assignField (.field (.var "state") "pickle") "dumps" (.int 0)) (.seq (.assignField (.field (.var "state") "pickle") "loads" (.int 0)) (.seq (.exprStmt (.call "xid_lookup_init" [(.unop .addr (.field (.var "state") "data_lookup"))])) (.seq (.ifElse (.binop .ne (.var "interp") (.int 0)) (.ifElse (.binop .lt (.call "init_static_exctypes" [(.unop .addr (.field (.var "state") "exceptions")), (.var "interp")]) (.int 0)) (.seq (.exprStmt (.call "fini_heap_exctypes" [(.unop .addr (.field (.var "state") "exceptions"))])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.ifElse (.binop .lt (.call "init_heap_exctypes" [(.unop .addr (.field (.var "state") "exceptions"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_crossinterp_c__Py_xi_state_init_L3140_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_interp : Nat),
    (let s_1 := defaultCEnv "xid_lookup_init" [(evalUnOp .addr ((setFieldVal (setFieldVal h (h.fields o_state "pickle") "dumps" (CVal.int 0)) ((setFieldVal h (h.fields o_state "pickle") "dumps" (CVal.int 0)).fields o_state "pickle") "loads" (CVal.int 0)).fields o_state "data_lookup"))] (setFieldVal (setFieldVal h (h.fields o_state "pickle") "dumps" (CVal.int 0)) ((setFieldVal h (h.fields o_state "pickle") "dumps" (CVal.int 0)).fields o_state "pickle") "loads" (CVal.int 0)); let s_2 := defaultCEnv "init_heap_exctypes" [(evalUnOp .addr (s_1.2.fields o_state "exceptions"))] s_1.2; (((evalBinOp .ne (CVal.ptr o_interp) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__Py_xi_state_init_L3140_fn [(CVal.ptr o_state), (CVal.ptr o_interp)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__Py_xi_state_init_L3140_thm : c_Python_crossinterp_c__Py_xi_state_init_L3140_spec := by unfold c_Python_crossinterp_c__Py_xi_state_init_L3140_spec c_Python_crossinterp_c__Py_xi_state_init_L3140_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:3186-3217` (`_PyXI_Init`). -/
def c_Python_crossinterp_c__PyXI_Init_L3186_fn : CFunc :=
  { name := "_PyXI_Init"
    pyFile := "Python/crossinterp.c"
    lineStart := 3186
    lineEnd := 3217
    params := ["interp"]
    body := (.seq (.ifElse (.call "_Py_IsMainInterpreter" [(.var "interp")]) (.seq (.assignLocal "global_state" (.unop .addr (.field (.field (.var "interp") "runtime") "xi"))) (.seq (.ifElse (.binop .eq (.var "global_state") (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret (.opaque "compound_lit" []))) .nop) (.ifElse (.binop .lt (.call "_Py_xi_global_state_init" [(.var "global_state")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret (.opaque "compound_lit" []))) .nop))) .nop) (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "xi"))) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret (.opaque "compound_lit" []))) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_xi_state_init" [(.var "state"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret (.opaque "compound_lit" []))) .nop) (.ret (.opaque "compound_lit" [])))))) }

def c_Python_crossinterp_c__PyXI_Init_L3186_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] h; ((s_1.1).truthy = false → ((evalBinOp .eq (evalUnOp .addr (s_1.2.fields o_interp "xi")) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Init_L3186_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] h; ((s_1.1).truthy = true → ((evalBinOp .eq (evalUnOp .addr (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "xi")) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Init_L3186_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] h; let s_2 := defaultCEnv "_Py_xi_state_init" [(evalUnOp .addr (s_1.2.fields o_interp "xi")), (CVal.int 0)] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .eq (evalUnOp .addr (s_1.2.fields o_interp "xi")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_Init_L3186_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_crossinterp_c__PyXI_Init_L3186_thm : c_Python_crossinterp_c__PyXI_Init_L3186_spec := by unfold c_Python_crossinterp_c__PyXI_Init_L3186_spec c_Python_crossinterp_c__PyXI_Init_L3186_fn; c_wp_loop

/-- Mirror of `Python/dtoa.c:1040-1082` (`d2b`). -/
def c_Python_dtoa_c_d2b_L1040_fn : CFunc :=
  { name := "d2b"
    pyFile := "Python/dtoa.c"
    lineStart := 1040
    lineEnd := 1082
    params := ["d", "e", "bits"]
    body := (.seq (.callAssign "b" "Balloc" [(.int 1)]) (.seq (.ifElse (.binop .eq (.var "b") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "x" (.field (.var "b") "x")) (.seq (.assignLocal "z" (.binop .band (.index (.field (.var "d") "L") (.int 1)) (.int 1048575))) (.seq (.assignIndex (.field (.var "d") "L") (.int 1) (.binop .band (.index (.field (.var "d") "L") (.int 1)) (.int 2147483647))) (.seq (.ifElse (.binop .shr (.index (.field (.var "d") "L") (.int 1)) (.int 20)) (.assignLocal "z" (.binop .bor (.var "z") (.int 1048576))) .nop) (.seq (.ifElse (.index (.field (.var "d") "L") (.int 0)) (.seq (.ifElse (.call "lo0bits" [(.unop .addr (.var "y"))]) (.seq (.assignIndex (.var "x") (.int 0) (.binop .bor (.var "y") (.binop .shl (.var "z") (.binop .sub (.int 32) (.var "k"))))) (.assignLocal "z" (.binop .shr (.var "z") (.var "k")))) (.assignIndex (.var "x") (.int 0) (.var "y"))) (.assignLocal "i" (.ite (.var "z") (.int 2) (.int 1)))) (.seq (.callAssign "k" "lo0bits" [(.unop .addr (.var "z"))]) (.seq (.assignIndex (.var "x") (.int 0) (.var "z")) (.seq (.assignLocal "i" (.int 1)) (.assignLocal "k" (.binop .add (.var "k") (.int 32))))))) (.seq (.ifElse (.var "de") (.seq (.exprStmt (.binop .add (.binop .sub (.binop .sub (.var "de") (.int 1023)) (.binop .sub (.int 53) (.int 1))) (.var "k"))) (.exprStmt (.binop .sub (.int 53) (.var "k")))) (.seq (.exprStmt (.binop .add (.binop .add (.binop .sub (.binop .sub (.var "de") (.int 1023)) (.binop .sub (.int 53) (.int 1))) (.int 1)) (.var "k"))) (.exprStmt (.binop .sub (.binop .mul (.int 32) (.var "i")) (.call "hi0bits" [(.index (.var "x") (.binop .sub (.var "i") (.int 1)))]))))) (.ret (.var "b")))))))))) }

def c_Python_dtoa_c_d2b_L1040_spec : Prop :=
  ∀ (h : CHeap) (o_d : Nat) (a_e : CVal) (a_bits : CVal),
    (let s_1 := defaultCEnv "Balloc" [(CVal.int 1)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_dtoa_c_d2b_L1040_fn [(CVal.ptr o_d), a_e, a_bits] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Balloc" [(CVal.int 1)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .shr (indexVal (setIndexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1) (evalBinOp .band (indexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1)) (CVal.int 2147483647))) ((setIndexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1) (evalBinOp .band (indexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1)) (CVal.int 2147483647))).fields o_d "L") (CVal.int 1)) (CVal.int 20))).truthy = true → ((indexVal (setIndexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1) (evalBinOp .band (indexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1)) (CVal.int 2147483647))) ((setIndexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1) (evalBinOp .band (indexVal s_1.2 (s_1.2.fields o_d "L") (CVal.int 1)) (CVal.int 2147483647))).fields o_d "L") (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Python_dtoa_c_d2b_L1040_fn [(CVal.ptr o_d), a_e, a_bits] h = s_1.1)))

theorem c_Python_dtoa_c_d2b_L1040_thm : c_Python_dtoa_c_d2b_L1040_spec := by unfold c_Python_dtoa_c_d2b_L1040_spec c_Python_dtoa_c_d2b_L1040_fn; c_wp_loop

/-- Mirror of `Python/dtoa.c:1142-1205` (`quorem`). -/
def c_Python_dtoa_c_quorem_L1142_fn (fuel : Nat) : CFunc :=
  { name := "quorem"
    pyFile := "Python/dtoa.c"
    lineStart := 1142
    lineEnd := 1205
    params := ["b", "S"]
    body := (.seq (.assignLocal "n" (.field (.var "S") "wds")) (.seq (.ifElse (.binop .lt (.field (.var "b") "wds") (.var "n")) (.ret (.int 0)) .nop) (.seq (.assignLocal "sx" (.field (.var "S") "x")) (.seq (.assignLocal "sxe" (.binop .add (.var "sx") (.binop .sub (.var "n") (.int 1)))) (.seq (.assignLocal "bx" (.field (.var "b") "x")) (.seq (.assignLocal "bxe" (.binop .add (.var "bx") (.var "n"))) (.seq (.assignLocal "q" (.binop .div (.unop .deref (.var "bxe")) (.binop .add (.unop .deref (.var "sxe")) (.int 1)))) (.seq (.ifElse (.var "q") (.seq (.assignLocal "borrow" (.int 0)) (.seq (.assignLocal "carry" (.int 0)) (.seq (.seq (.seq (.assignLocal "ys" (.binop .add (.binop .mul (.unop .deref (.binop .add (.var "sx") (.int 1))) (.var "q")) (.var "carry"))) (.seq (.assignLocal "carry" (.binop .shr (.var "ys") (.int 32))) (.seq (.assignLocal "y" (.binop .sub (.binop .sub (.unop .deref (.var "bx")) (.binop .band (.var "ys") (.int 4294967295))) (.var "borrow"))) (.seq (.assignLocal "borrow" (.binop .band (.binop .shr (.var "y") (.int 32)) (.int 1))) (.exprStmt (.binop .band (.var "y") (.int 4294967295))))))) (.whileLoop fuel (.binop .le (.var "sx") (.var "sxe")) (.seq (.assignLocal "ys" (.binop .add (.binop .mul (.unop .deref (.binop .add (.var "sx") (.int 1))) (.var "q")) (.var "carry"))) (.seq (.assignLocal "carry" (.binop .shr (.var "ys") (.int 32))) (.seq (.assignLocal "y" (.binop .sub (.binop .sub (.unop .deref (.var "bx")) (.binop .band (.var "ys") (.int 4294967295))) (.var "borrow"))) (.seq (.assignLocal "borrow" (.binop .band (.binop .shr (.var "y") (.int 32)) (.int 1))) (.exprStmt (.binop .band (.var "y") (.int 4294967295))))))))) (.ifElse (.unop .not (.unop .deref (.var "bxe"))) (.seq (.assignLocal "bx" (.field (.var "b") "x")) (.seq (.whileLoop fuel (.binop .and (.binop .gt (.binop .sub (.var "bxe") (.int 1)) (.var "bx")) (.unop .not (.unop .deref (.var "bxe")))) (.assignLocal "n" (.binop .sub (.var "n") (.int 1)))) (.assignField (.var "b") "wds" (.var "n")))) .nop)))) .nop) (.seq (.ifElse (.binop .ge (.call "cmp" [(.var "b"), (.var "S")]) (.int 0)) (.seq (.assignLocal "q" (.binop .add (.var "q") (.int 1))) (.seq (.assignLocal "borrow" (.int 0)) (.seq (.assignLocal "carry" (.int 0)) (.seq (.assignLocal "bx" (.field (.var "b") "x")) (.seq (.assignLocal "sx" (.field (.var "S") "x")) (.seq (.seq (.seq (.assignLocal "ys" (.binop .add (.unop .deref (.binop .add (.var "sx") (.int 1))) (.var "carry"))) (.seq (.assignLocal "carry" (.binop .shr (.var "ys") (.int 32))) (.seq (.assignLocal "y" (.binop .sub (.binop .sub (.unop .deref (.var "bx")) (.binop .band (.var "ys") (.int 4294967295))) (.var "borrow"))) (.seq (.assignLocal "borrow" (.binop .band (.binop .shr (.var "y") (.int 32)) (.int 1))) (.exprStmt (.binop .band (.var "y") (.int 4294967295))))))) (.whileLoop fuel (.binop .le (.var "sx") (.var "sxe")) (.seq (.assignLocal "ys" (.binop .add (.unop .deref (.binop .add (.var "sx") (.int 1))) (.var "carry"))) (.seq (.assignLocal "carry" (.binop .shr (.var "ys") (.int 32))) (.seq (.assignLocal "y" (.binop .sub (.binop .sub (.unop .deref (.var "bx")) (.binop .band (.var "ys") (.int 4294967295))) (.var "borrow"))) (.seq (.assignLocal "borrow" (.binop .band (.binop .shr (.var "y") (.int 32)) (.int 1))) (.exprStmt (.binop .band (.var "y") (.int 4294967295))))))))) (.seq (.assignLocal "bx" (.field (.var "b") "x")) (.seq (.assignLocal "bxe" (.binop .add (.var "bx") (.var "n"))) (.ifElse (.unop .not (.unop .deref (.var "bxe"))) (.seq (.whileLoop fuel (.binop .and (.binop .gt (.binop .sub (.var "bxe") (.int 1)) (.var "bx")) (.unop .not (.unop .deref (.var "bxe")))) (.assignLocal "n" (.binop .sub (.var "n") (.int 1)))) (.assignField (.var "b") "wds" (.var "n"))) .nop))))))))) .nop) (.ret (.var "q"))))))))))) }

def c_Python_dtoa_c_quorem_L1142_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_b : Nat) (o_S : Nat),
    (((evalBinOp .lt (h.fields o_b "wds") (h.fields o_S "wds"))).truthy = true → (callCFuncRet (c_Python_dtoa_c_quorem_L1142_fn (fuel + 2)) [(CVal.ptr o_b), (CVal.ptr o_S)] h = (CVal.int 0)))

theorem c_Python_dtoa_c_quorem_L1142_thm : c_Python_dtoa_c_quorem_L1142_spec := by unfold c_Python_dtoa_c_quorem_L1142_spec c_Python_dtoa_c_quorem_L1142_fn; c_wp_loop

/-- Mirror of `Python/dynload_hpux.c:18-76` (`_PyImport_FindSharedFuncptr`). -/
def c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_fn : CFunc :=
  { name := "_PyImport_FindSharedFuncptr"
    pyFile := "Python/dynload_hpux.c"
    lineStart := 18
    lineEnd := 76
    params := ["prefix", "shortname", "pathname", "fp"]
    body := (.seq (.assignLocal "verbose" (.opaque "RecoveryExpr" [])) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "printf" [(.str "shl_load %s\\n"), (.var "pathname")])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "perror" [(.var "pathname")])) .nop) (.seq (.exprStmt (.call "PyOS_snprintf" [(.var "buf"), (.opaque "sizeof_" []), (.str "Failed to load %.200s"), (.var "pathname")])) (.seq (.callAssign "buf_ob" "PyUnicode_DecodeFSDefault" [(.var "buf")]) (.seq (.ifElse (.binop .eq (.var "buf_ob") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "shortname_ob" "PyUnicode_FromString" [(.var "shortname")]) (.seq (.ifElse (.binop .eq (.var "shortname_ob") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "buf_ob")])) (.ret (.int 0))) .nop) (.seq (.callAssign "pathname_ob" "PyUnicode_DecodeFSDefault" [(.var "pathname")]) (.seq (.ifElse (.binop .eq (.var "pathname_ob") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "buf_ob")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "shortname_ob")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "PyErr_SetImportError" [(.var "buf_ob"), (.var "shortname_ob"), (.var "pathname_ob")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "buf_ob")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "shortname_ob")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pathname_ob")])) (.ret (.int 0)))))))))))))) .nop) (.seq (.exprStmt (.call "PyOS_snprintf" [(.var "funcname"), (.opaque "sizeof_" []), (.str "%.20s_%.200s"), (.var "prefix"), (.var "shortname")])) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "printf" [(.str "shl_findsym %s\\n"), (.var "funcname")])) .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.assignLocal "p" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "p") (.int 0)) (.var "verbose")) (.exprStmt (.call "perror" [(.var "funcname")])) .nop) (.ret (.var "p"))))))))) }

def c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_spec : Prop :=
  ∀ (h : CHeap) (a_prefix : CVal) (a_shortname : CVal) (a_pathname : CVal) (a_fp : CVal),
    (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .and (evalBinOp .eq CVal.null (CVal.int 0)) (CVal.opaque "RecoveryExpr" []))).truthy = true → (callCFuncRet c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_fn [a_prefix, a_shortname, a_pathname, a_fp] h = CVal.null)) ∧
    (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((evalBinOp .and (evalBinOp .eq CVal.null (CVal.int 0)) (CVal.opaque "RecoveryExpr" []))).truthy = false → (callCFuncRet c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_fn [a_prefix, a_shortname, a_pathname, a_fp] h = CVal.null))

theorem c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_thm : c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_spec := by unfold c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_spec c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_fn; c_wp_loop

/-- Mirror of `Python/errors.c:33-56` (`_PyErr_CreateException`). -/
def c_Python_errors_c__PyErr_CreateException_L33_fn : CFunc :=
  { name := "_PyErr_CreateException"
    pyFile := "Python/errors.c"
    lineStart := 33
    lineEnd := 56
    params := ["exception_type", "value"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.callAssign "exc" "_PyObject_CallNoArgs" [(.var "exception_type")]) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 26))]) (.callAssign "exc" "PyObject_Call" [(.var "exception_type"), (.var "value"), (.int 0)]) (.callAssign "exc" "PyObject_CallOneArg" [(.var "exception_type"), (.var "value")]))) (.seq (.ifElse (.binop .and (.binop .ne (.var "exc") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "calling %R should have returned an instance of BaseException, not %s"), (.var "exception_type"), (.field (.call "_Py_TYPE_impl" [(.var "exc")]) "tp_name")])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "exc"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) (.ret (.var "exc")))) }

def c_Python_errors_c__PyErr_CreateException_L33_spec : Prop :=
  ∀ (h : CHeap) (a_exception_type : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_PyObject_CallNoArgs" [a_exception_type] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_CreateException_L33_fn [a_exception_type, a_value] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallNoArgs" [a_exception_type] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_CreateException_L33_fn [a_exception_type, a_value] h).exc.isSome = true ∧ callCFuncRet c_Python_errors_c__PyErr_CreateException_L33_fn [a_exception_type, a_value] h = s_1.1)))

theorem c_Python_errors_c__PyErr_CreateException_L33_thm : c_Python_errors_c__PyErr_CreateException_L33_spec := by unfold c_Python_errors_c__PyErr_CreateException_L33_spec c_Python_errors_c__PyErr_CreateException_L33_fn; c_wp_loop

/-- Mirror of `Python/errors.c:59-99` (`_PyErr_Restore`). -/
def c_Python_errors_c__PyErr_Restore_L59_fn : CFunc :=
  { name := "_PyErr_Restore"
    pyFile := "Python/errors.c"
    lineStart := 59
    lineEnd := 99
    params := ["tstate", "type", "value", "traceback"]
    body := (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.int 0)])) (.ret .void)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.binop .eq (.var "type") (.call "_Py_TYPE_impl" [(.var "value")]))) .nop (.seq (.callAssign "exc" "_PyErr_CreateException" [(.var "type"), (.var "value")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "traceback")])) (.ret .void))) .nop) (.assignLocal "value" (.var "exc")))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "traceback") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyException_SetTraceback" [(.var "value"), (.var "traceback")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "traceback")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type")])) (.ret .void)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "traceback")]))) .nop) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "value")])) (.exprStmt (.call "Py_DECREF" [(.var "type")])))))))) }

def c_Python_errors_c__PyErr_Restore_L59_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_type : CVal) (a_value : CVal) (a_traceback : CVal),
    (((evalBinOp .eq a_type (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_Restore_L59_fn [a_tstate, a_type, a_value, a_traceback] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "_PyErr_CreateException" [a_type, a_value] s_1.2; (((evalBinOp .eq a_type (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalBinOp .eq a_type s_1.1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_Restore_L59_fn [a_tstate, a_type, a_value, a_traceback] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyException_SetTraceback" [a_value, a_traceback] s_1.2; (((evalBinOp .eq a_type (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalBinOp .eq a_type s_1.1))).truthy = true → ((evalBinOp .ne a_traceback (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_Restore_L59_fn [a_tstate, a_type, a_value, a_traceback] h = CVal.void)))

theorem c_Python_errors_c__PyErr_Restore_L59_thm : c_Python_errors_c__PyErr_Restore_L59_spec := by unfold c_Python_errors_c__PyErr_Restore_L59_spec c_Python_errors_c__PyErr_Restore_L59_fn; c_wp_loop

/-- Mirror of `Python/errors.c:152-241` (`_PyErr_SetObject`). -/
def c_Python_errors_c__PyErr_SetObject_L152_fn (fuel : Nat) : CFunc :=
  { name := "_PyErr_SetObject"
    pyFile := "Python/errors.c"
    lineStart := 152
    lineEnd := 241
    params := ["tstate", "exception", "value"]
    body := (.seq (.assignLocal "tb" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "exception") (.int 0)) (.unop .not (.binop .and (.call "PyType_Check" [(.var "exception")]) (.call "PyType_HasFeature" [(.var "exception"), (.binop .shl (.int 1) (.int 30))])))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "_PyErr_SetObject: exception %R is not a BaseException subclass"), (.var "exception")])) (.ret .void)) .nop) (.seq (.assignLocal "is_subclass" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 30))])) (.seq (.callAssign "is_subclass" "PyObject_IsSubclass" [(.call "_Py_TYPE_impl" [(.var "value")]), (.var "exception")]) (.ifElse (.binop .lt (.var "is_subclass") (.int 0)) (.ret .void) .nop)) .nop) (.seq (.exprStmt (.call "Py_XINCREF" [(.var "value")])) (.seq (.ifElse (.unop .not (.var "is_subclass")) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.seq (.callAssign "fixed_value" "_PyErr_CreateException" [(.var "exception"), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "fixed_value") (.int 0)) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "note" "get_normalization_failure_note" [(.var "tstate"), (.var "exception"), (.var "value")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.seq (.ifElse (.binop .ne (.var "note") (.int 0)) (.seq (.exprStmt (.call "_PyException_AddNote" [(.var "exc"), (.var "note")])) (.exprStmt (.call "Py_DECREF" [(.var "note")]))) .nop) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.ret .void))))))) .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "value"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "fixed_value")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")])))))))) .nop) (.seq (.assignLocal "exc_value" (.field (.call "_PyErr_GetTopmostException" [(.var "tstate")]) "exc_value")) (.seq (.ifElse (.binop .and (.binop .ne (.var "exc_value") (.int 0)) (.binop .ne (.var "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "exc_value")])) (.ifElse (.binop .ne (.var "exc_value") (.var "value")) (.seq (.assignLocal "o" (.var "exc_value")) (.seq (.assignLocal "slow_o" (.var "o")) (.seq (.assignLocal "slow_update_toggle" (.int 0)) (.seq (.whileLoop fuel (.call "PyException_GetContext" [(.var "o")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "context")])) (.seq (.ifElse (.binop .eq (.var "context") (.var "value")) (.exprStmt (.call "PyException_SetContext" [(.var "o"), (.int 0)])) .nop) (.seq (.assignLocal "o" (.var "context")) (.seq (.ifElse (.binop .eq (.var "o") (.var "slow_o")) .nop .nop) (.seq (.ifElse (.var "slow_update_toggle") (.seq (.callAssign "slow_o" "PyException_GetContext" [(.var "slow_o")]) (.exprStmt (.call "Py_DECREF" [(.var "slow_o")]))) .nop) (.assignLocal "slow_update_toggle" (.unop .not (.var "slow_update_toggle"))))))))) (.exprStmt (.call "PyException_SetContext" [(.var "value"), (.var "exc_value")])))))) (.exprStmt (.call "Py_DECREF" [(.var "exc_value")])))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 30))]) (.callAssign "tb" "PyException_GetTraceback" [(.var "value")]) .nop) (.exprStmt (.call "_PyErr_Restore" [(.var "tstate"), (.call "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.var "value")])]), (.var "value"), (.var "tb")])))))))))))) }

def c_Python_errors_c__PyErr_SetObject_L152_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_exception] h; let s_2 := defaultCEnv "PyType_HasFeature" [a_exception, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; (((evalBinOp .and (evalBinOp .ne a_exception (CVal.int 0)) (evalUnOp .not (evalBinOp .and s_1.1 s_2.1)))).truthy = true → (callCFuncRet (c_Python_errors_c__PyErr_SetObject_L152_fn (fuel + 2)) [a_tstate, a_exception, a_value] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_exception] h; let s_2 := defaultCEnv "PyType_HasFeature" [a_exception, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_value] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_value] s_4.2; let s_6 := defaultCEnv "PyObject_IsSubclass" [s_5.1, a_exception] s_5.2; (((evalBinOp .and (evalBinOp .ne a_exception (CVal.int 0)) (evalUnOp .not (evalBinOp .and s_1.1 s_2.1)))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) s_4.1)).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_errors_c__PyErr_SetObject_L152_fn (fuel + 2)) [a_tstate, a_exception, a_value] h = CVal.void)))

theorem c_Python_errors_c__PyErr_SetObject_L152_thm : c_Python_errors_c__PyErr_SetObject_L152_spec := by unfold c_Python_errors_c__PyErr_SetObject_L152_spec c_Python_errors_c__PyErr_SetObject_L152_fn; c_wp_loop

/-- Mirror of `Python/errors.c:332-370` (`PyErr_GivenExceptionMatches`). -/
def c_Python_errors_c_PyErr_GivenExceptionMatches_L332_fn (fuel : Nat) : CFunc :=
  { name := "PyErr_GivenExceptionMatches"
    pyFile := "Python/errors.c"
    lineStart := 332
    lineEnd := 370
    params := ["err", "exc"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "err") (.int 0)) (.binop .eq (.var "exc") (.int 0))) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "exc")]), (.binop .shl (.int 1) (.int 26))]) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "_Py_ReachedRecursionLimitWithMargin" [(.var "tstate"), (.int 2)]) (.seq (.callAssign "exc_value" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_RecursionError"), (.str "maximum recursion depth exceeded while checking exception tuple")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while checking exception tuple")])) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc_value")])) (.ret (.int 0)))))) .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "exc")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.ifElse (.call "PyErr_GivenExceptionMatches" [(.var "err"), (.index (.field (.var "exc") "ob_item") (.var "i"))]) (.assignLocal "res" (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "res"))))))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "err")]), (.binop .shl (.int 1) (.int 30))]) (.callAssign "err" "_Py_TYPE_impl" [(.var "err")]) .nop) (.seq (.ifElse (.binop .and (.binop .and (.call "PyType_Check" [(.var "err")]) (.call "PyType_HasFeature" [(.var "err"), (.binop .shl (.int 1) (.int 30))])) (.binop .and (.call "PyType_Check" [(.var "exc")]) (.call "PyType_HasFeature" [(.var "exc"), (.binop .shl (.int 1) (.int 30))]))) (.ret (.call "PyType_IsSubtype" [(.var "err"), (.var "exc")])) .nop) (.ret (.binop .eq (.var "err") (.var "exc"))))))) }

def c_Python_errors_c_PyErr_GivenExceptionMatches_L332_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_err : CVal) (o_exc : Nat),
    (((evalBinOp .or (evalBinOp .eq a_err (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc) (CVal.int 0)))).truthy = true → (callCFuncRet (c_Python_errors_c_PyErr_GivenExceptionMatches_L332_fn (fuel + 2)) [a_err, (CVal.ptr o_exc)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_exc)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_Py_ReachedRecursionLimitWithMargin" [s_3.1, (CVal.int 2)] s_3.2; (((evalBinOp .or (evalBinOp .eq a_err (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc) (CVal.int 0)))).truthy = false → (s_2.1).truthy = true → (s_4.1).truthy = true → (callCFuncRet (c_Python_errors_c_PyErr_GivenExceptionMatches_L332_fn (fuel + 2)) [a_err, (CVal.ptr o_exc)] h = (CVal.int 0))))

theorem c_Python_errors_c_PyErr_GivenExceptionMatches_L332_thm : c_Python_errors_c_PyErr_GivenExceptionMatches_L332_spec := by unfold c_Python_errors_c_PyErr_GivenExceptionMatches_L332_spec c_Python_errors_c_PyErr_GivenExceptionMatches_L332_fn; c_wp_loop

/-- Mirror of `Python/errors.c:399-498` (`_PyErr_NormalizeException`). -/
def c_Python_errors_c__PyErr_NormalizeException_L399_fn : CFunc :=
  { name := "_PyErr_NormalizeException"
    pyFile := "Python/errors.c"
    lineStart := 399
    lineEnd := 498
    params := ["tstate", "exc", "val", "tb"]
    body := (.seq (.assignLocal "recursion_depth" (.int 0)) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .add (.field (.var "tstate") "recursion_headroom") (.int 1))) (.seq (.assignLocal "type" (.unop .deref (.var "exc"))) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .sub (.field (.var "tstate") "recursion_headroom") (.int 1))) (.ret .void)) .nop) (.seq (.assignLocal "value" (.unop .deref (.var "val"))) (.seq (.ifElse (.unop .not (.var "value")) (.callAssign "value" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.ifElse (.binop .and (.call "PyType_Check" [(.var "type")]) (.call "PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 30))])) (.seq (.assignLocal "inclass" (.int 0)) (.seq (.assignLocal "is_subclass" (.int 0)) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 30))]) (.seq (.callAssign "inclass" "_Py_TYPE_impl" [(.var "value")]) (.seq (.callAssign "is_subclass" "PyObject_IsSubclass" [(.var "inclass"), (.var "type")]) (.ifElse (.binop .lt (.var "is_subclass") (.int 0)) .nop .nop))) .nop) (.ifElse (.unop .not (.var "is_subclass")) (.seq (.callAssign "fixed_value" "_PyErr_CreateException" [(.var "type"), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "fixed_value") (.int 0)) .nop .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "value"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "fixed_value")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))))) (.ifElse (.binop .ne (.var "inclass") (.var "type")) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "type"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "inclass")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop))))) .nop) (.seq (.exprStmt (.var "type")) (.seq (.exprStmt (.var "value")) (.seq (.assignField (.var "tstate") "recursion_headroom" (.binop .sub (.field (.var "tstate") "recursion_headroom") (.int 1))) (.seq (.ret .void) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.assignLocal "recursion_depth" (.binop .add (.var "recursion_depth") (.int 1))) (.seq (.ifElse (.binop .eq (.var "recursion_depth") (.int 32)) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_RecursionError"), (.str "maximum recursion depth exceeded while normalizing an exception")])) .nop) (.seq (.assignLocal "initial_tb" (.unop .deref (.var "tb"))) (.seq (.exprStmt (.call "_PyErr_Fetch" [(.var "tstate"), (.var "exc"), (.var "val"), (.var "tb")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.var "initial_tb") (.int 0)) (.ifElse (.binop .eq (.unop .deref (.var "tb")) (.int 0)) (.exprStmt (.var "initial_tb")) (.exprStmt (.call "Py_DECREF" [(.var "initial_tb")]))) .nop) (.ifElse (.binop .ge (.var "recursion_depth") (.binop .add (.int 32) (.int 2))) (.ifElse (.call "PyErr_GivenExceptionMatches" [(.unop .deref (.var "exc")), (.var "PyExc_MemoryError")]) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Cannot recover from MemoryErrors while normalizing exceptions.")])) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Cannot recover from the recursive normalization of an exception.")]))) .nop)))))))))))))))))))) }

def c_Python_errors_c__PyErr_NormalizeException_L399_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_exc : CVal) (a_val : CVal) (a_tb : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_exc) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_NormalizeException_L399_fn [(CVal.ptr o_tstate), a_exc, a_val, a_tb] h).fields o_tstate "recursion_headroom" = (evalBinOp .sub ((h.setField o_tstate "recursion_headroom" (evalBinOp .add (h.fields o_tstate "recursion_headroom") (CVal.int 1))).fields o_tstate "recursion_headroom") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "recursion_headroom" → (callCFuncHeap c_Python_errors_c__PyErr_NormalizeException_L399_fn [(CVal.ptr o_tstate), a_exc, a_val, a_tb] h).fields o_tstate f' = h.fields o_tstate f') ∧ callCFuncRet c_Python_errors_c__PyErr_NormalizeException_L399_fn [(CVal.ptr o_tstate), a_exc, a_val, a_tb] h = CVal.void))

theorem c_Python_errors_c__PyErr_NormalizeException_L399_thm : c_Python_errors_c__PyErr_NormalizeException_L399_spec := by unfold c_Python_errors_c__PyErr_NormalizeException_L399_spec c_Python_errors_c__PyErr_NormalizeException_L399_fn; c_wp_loop

/-- Mirror of `Python/errors.c:826-921` (`PyErr_SetFromErrnoWithFilenameObjects`). -/
def c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_fn : CFunc :=
  { name := "PyErr_SetFromErrnoWithFilenameObjects"
    pyFile := "Python/errors.c"
    lineStart := 826
    lineEnd := 921
    params := ["exc", "filenameObject", "filenameObject2"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "i" (.unop .deref (.call "__errno_location" []))) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.int 4)) (.call "PyErr_CheckSignals" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "i") (.int 0)) (.callAssign "message" "_Py_strerror" [(.var "i")]) (.callAssign "message" "PyUnicode_FromString" [(.str "Error")])) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "filenameObject") (.int 0)) (.ifElse (.binop .ne (.var "filenameObject2") (.int 0)) (.callAssign "args" "Py_BuildValue" [(.str "(iOOiO)"), (.var "i"), (.var "message"), (.var "filenameObject"), (.int 0), (.var "filenameObject2")]) (.callAssign "args" "Py_BuildValue" [(.str "(iOO)"), (.var "i"), (.var "message"), (.var "filenameObject")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "args" "Py_BuildValue" [(.str "(iO)"), (.var "i"), (.var "message")]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "message")])) (.seq (.ifElse (.binop .ne (.var "args") (.int 0)) (.seq (.callAssign "v" "PyObject_Call" [(.var "exc"), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ifElse (.binop .ne (.var "v") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.call "_Py_TYPE_impl" [(.var "v")]), (.var "v")])) (.exprStmt (.call "Py_DECREF" [(.var "v")]))) .nop))) .nop) (.ret (.int 0)))))))))) }

def c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_filenameObject : CVal) (a_filenameObject2 : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "PyErr_CheckSignals" [] s_2.2; (((evalBinOp .and (evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 4)) s_3.1)).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_fn [a_exc, a_filenameObject, a_filenameObject2] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "PyErr_CheckSignals" [] s_2.2; let s_4 := defaultCEnv "_Py_strerror" [(evalUnOp .deref s_2.1)] s_3.2; (((evalBinOp .and (evalBinOp .eq (evalUnOp .deref s_2.1) (CVal.int 4)) s_3.1)).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_2.1) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_fn [a_exc, a_filenameObject, a_filenameObject2] h = (CVal.int 0))))

theorem c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_thm : c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_spec := by unfold c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_spec c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1084-1135` (`new_importerror`). -/
def c_Python_errors_c_new_importerror_L1084_fn : CFunc :=
  { name := "new_importerror"
    pyFile := "Python/errors.c"
    lineStart := 1084
    lineEnd := 1135
    params := ["tstate", "exctype", "msg", "name", "path", "from_name"]
    body := (.seq (.assignLocal "exc" (.int 0)) (.seq (.assignLocal "kwargs" (.int 0)) (.seq (.callAssign "issubclass" "PyObject_IsSubclass" [(.var "exctype"), (.var "PyExc_ImportError")]) (.seq (.ifElse (.binop .lt (.var "issubclass") (.int 0)) (.ret (.int 0)) (.ifElse (.unop .not (.var "issubclass")) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "expected a subclass of ImportError")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "expected a message argument")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.assignLocal "name" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .eq (.var "path") (.int 0)) (.assignLocal "path" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.binop .eq (.var "from_name") (.int 0)) (.assignLocal "from_name" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "kwargs" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "kwargs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "name"), (.var "name")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "path"), (.var "path")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "name_from"), (.var "from_name")]) (.int 0)) .nop .nop) (.seq (.callAssign "exc" "PyObject_VectorcallDict" [(.var "exctype"), (.unop .addr (.var "msg")), (.int 1), (.var "kwargs")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "kwargs")])) (.ret (.var "exc"))))))))))))))))) }

def c_Python_errors_c_new_importerror_L1084_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exctype : CVal) (a_msg : CVal) (a_name : CVal) (a_path : CVal) (a_from_name : CVal),
    (let s_1 := defaultCEnv "PyObject_IsSubclass" [a_exctype, CVal.null] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_new_importerror_L1084_fn [a_tstate, a_exctype, a_msg, a_name, a_path, a_from_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsSubclass" [a_exctype, CVal.null] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_errors_c_new_importerror_L1084_fn [a_tstate, a_exctype, a_msg, a_name, a_path, a_from_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsSubclass" [a_exctype, CVal.null] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_msg (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_new_importerror_L1084_fn [a_tstate, a_exctype, a_msg, a_name, a_path, a_from_name] h = (CVal.int 0))))

theorem c_Python_errors_c_new_importerror_L1084_thm : c_Python_errors_c_new_importerror_L1084_spec := by unfold c_Python_errors_c_new_importerror_L1084_spec c_Python_errors_c_new_importerror_L1084_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1297-1347` (`PyErr_NewException`). -/
def c_Python_errors_c_PyErr_NewException_L1297_fn : CFunc :=
  { name := "PyErr_NewException"
    pyFile := "Python/errors.c"
    lineStart := 1297
    lineEnd := 1347
    params := ["name", "base", "dict"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "modulename" (.int 0)) (.seq (.assignLocal "mydict" (.int 0)) (.seq (.assignLocal "bases" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "dot" "strrchr" [(.var "name"), (.int 46)]) (.seq (.ifElse (.binop .eq (.var "dot") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyErr_NewException: name must be module.class")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "base") (.int 0)) (.assignLocal "base" (.var "PyExc_Exception")) .nop) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.assignLocal "dict" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.var "dict") (.int 0)) .nop .nop)) .nop) (.seq (.callAssign "r" "PyDict_Contains" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" []))]) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) (.seq (.callAssign "modulename" "PyUnicode_FromStringAndSize" [(.var "name"), (.binop .sub (.var "dot") (.var "name"))]) (.seq (.ifElse (.binop .eq (.var "modulename") (.int 0)) .nop .nop) (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__module__" [])), (.var "modulename")]) (.int 0)) .nop .nop))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "base")]), (.binop .shl (.int 1) (.int 26))]) (.callAssign "bases" "_Py_NewRef" [(.var "base")]) (.seq (.callAssign "bases" "PyTuple_Pack" [(.int 1), (.var "base")]) (.ifElse (.binop .eq (.var "bases") (.int 0)) .nop .nop))) (.seq (.callAssign "result" "PyObject_CallFunction" [(.unop .addr (.var "PyType_Type")), (.str "sOO"), (.binop .add (.var "dot") (.int 1)), (.var "bases"), (.var "dict")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "bases")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "mydict")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "modulename")])) (.ret (.var "result"))))))))))))))))))) }

def c_Python_errors_c_PyErr_NewException_L1297_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_base : CVal) (a_dict : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "strrchr" [a_name, (CVal.int 46)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_NewException_L1297_fn [a_name, a_base, a_dict] h = (CVal.int 0))))

theorem c_Python_errors_c_PyErr_NewException_L1297_thm : c_Python_errors_c_PyErr_NewException_L1297_spec := by unfold c_Python_errors_c_PyErr_NewException_L1297_spec c_Python_errors_c_PyErr_NewException_L1297_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1352-1381` (`PyErr_NewExceptionWithDoc`). -/
def c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_fn : CFunc :=
  { name := "PyErr_NewExceptionWithDoc"
    pyFile := "Python/errors.c"
    lineStart := 1352
    lineEnd := 1381
    params := ["name", "doc", "base", "dict"]
    body := (.seq (.assignLocal "ret" (.int 0)) (.seq (.assignLocal "mydict" (.int 0)) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.assignLocal "dict" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .ne (.var "doc") (.int 0)) (.seq (.callAssign "docobj" "PyUnicode_FromString" [(.var "doc")]) (.seq (.ifElse (.binop .eq (.var "docobj") (.int 0)) .nop .nop) (.seq (.callAssign "result" "PyDict_SetItemString" [(.var "dict"), (.str "__doc__"), (.var "docobj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "docobj")])) (.ifElse (.binop .lt (.var "result") (.int 0)) .nop .nop))))) .nop) (.seq (.callAssign "ret" "PyErr_NewException" [(.var "name"), (.var "base"), (.var "dict")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "mydict")])) (.ret (.var "ret")))))))) }

def c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_doc : CVal) (a_base : CVal) (a_dict : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_fn [a_name, a_doc, a_base, a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_NewException" [a_name, a_base, a_dict] h; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = false → ((evalBinOp .ne a_doc (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_fn [a_name, a_doc, a_base, a_dict] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyDict_New" [] h; let s_2 := defaultCEnv "PyErr_NewException" [a_name, a_base, s_1.1] s_1.2; (((evalBinOp .eq a_dict (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_doc (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_fn [a_name, a_doc, a_base, a_dict] h = s_2.1)))

theorem c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_thm : c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_spec := by unfold c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_spec c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1428-1459` (`make_unraisable_hook_args`). -/
def c_Python_errors_c_make_unraisable_hook_args_L1428_fn : CFunc :=
  { name := "make_unraisable_hook_args"
    pyFile := "Python/errors.c"
    lineStart := 1428
    lineEnd := 1459
    params := ["tstate", "exc_type", "exc_value", "exc_tb", "err_msg", "obj"]
    body := (.seq (.callAssign "args" "PyStructSequence_New" [(.unop .addr (.var "UnraisableHookArgsType"))]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.seq (.ifElse (.binop .eq (.var "exc_type") (.int 0)) (.assignLocal "exc_type" (.unop .addr (.opaque "Py_None" []))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "args"), (.binop .add (.var "pos") (.int 1)), (.call "_Py_NewRef" [(.var "exc_type")])]))) (.seq (.seq (.ifElse (.binop .eq (.var "exc_value") (.int 0)) (.assignLocal "exc_value" (.unop .addr (.opaque "Py_None" []))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "args"), (.binop .add (.var "pos") (.int 1)), (.call "_Py_NewRef" [(.var "exc_value")])]))) (.seq (.seq (.ifElse (.binop .eq (.var "exc_tb") (.int 0)) (.assignLocal "exc_tb" (.unop .addr (.opaque "Py_None" []))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "args"), (.binop .add (.var "pos") (.int 1)), (.call "_Py_NewRef" [(.var "exc_tb")])]))) (.seq (.seq (.ifElse (.binop .eq (.var "err_msg") (.int 0)) (.assignLocal "err_msg" (.unop .addr (.opaque "Py_None" []))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "args"), (.binop .add (.var "pos") (.int 1)), (.call "_Py_NewRef" [(.var "err_msg")])]))) (.seq (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.assignLocal "obj" (.unop .addr (.opaque "Py_None" []))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "args"), (.binop .add (.var "pos") (.int 1)), (.call "_Py_NewRef" [(.var "obj")])]))) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.int 0))) .nop) (.ret (.var "args"))))))))))) }

def c_Python_errors_c_make_unraisable_hook_args_L1428_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exc_type : CVal) (a_exc_value : CVal) (a_exc_tb : CVal) (a_err_msg : CVal) (a_obj : CVal),
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_make_unraisable_hook_args_L1428_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj] h = (CVal.int 0))))

theorem c_Python_errors_c_make_unraisable_hook_args_L1428_thm : c_Python_errors_c_make_unraisable_hook_args_L1428_spec := by unfold c_Python_errors_c_make_unraisable_hook_args_L1428_spec c_Python_errors_c_make_unraisable_hook_args_L1428_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-crossinterp-c-excinfo-clear-type-L1322"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_excinfo_clear_type"]
    statement := "_excinfo_clear_type satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:1322-1338"
    status := .proven
    prop := ``c_Python_crossinterp_c__excinfo_clear_type_L1322_spec
    thm := some ``c_Python_crossinterp_c__excinfo_clear_type_L1322_thm },
  { id := "c-wp-Python-crossinterp-c-excinfo-normalize-type-L1341"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_excinfo_normalize_type"]
    statement := "_excinfo_normalize_type satisfies exact postconditions on 2 branch path(s)"
    source := "Python/crossinterp.c:1341-1368"
    status := .proven
    prop := ``c_Python_crossinterp_c__excinfo_normalize_type_L1341_spec
    thm := some ``c_Python_crossinterp_c__excinfo_normalize_type_L1341_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-excinfo-TypeAsObject-L1563"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_excinfo_TypeAsObject"]
    statement := "_PyXI_excinfo_TypeAsObject satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/crossinterp.c:1563-1619"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_spec
    thm := some ``c_Python_crossinterp_c__PyXI_excinfo_TypeAsObject_L1563_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-excinfo-AsObject-L1622"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_excinfo_AsObject"]
    statement := "_PyXI_excinfo_AsObject satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/crossinterp.c:1622-1684"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_spec
    thm := some ``c_Python_crossinterp_c__PyXI_excinfo_AsObject_L1622_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-NewExcInfo-L1688"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_NewExcInfo"]
    statement := "_PyXI_NewExcInfo satisfies exact postconditions on 2 branch path(s)"
    source := "Python/crossinterp.c:1688-1713"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_spec
    thm := some ``c_Python_crossinterp_c__PyXI_NewExcInfo_L1688_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-ApplyErrorCode-L1743"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_ApplyErrorCode"]
    statement := "_PyXI_ApplyErrorCode satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/crossinterp.c:1743-1790"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_spec
    thm := some ``c_Python_crossinterp_c__PyXI_ApplyErrorCode_L1743_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-ApplyError-L2014"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_ApplyError"]
    statement := "_PyXI_ApplyError satisfies exact postconditions on 3 branch path(s)"
    source := "Python/crossinterp.c:2014-2066"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_ApplyError_L2014_spec
    thm := some ``c_Python_crossinterp_c__PyXI_ApplyError_L2014_thm },
  { id := "c-wp-Python-crossinterp-c-sharedns-check-consistency-L2245"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharedns_check_consistency"]
    statement := "_sharedns_check_consistency satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/crossinterp.c:2245-2296"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharedns_check_consistency_L2245_spec
    thm := some ``c_Python_crossinterp_c__sharedns_check_consistency_L2245_thm },
  { id := "c-wp-Python-crossinterp-c-sharedns-free-L2336"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharedns_free"]
    statement := "_sharedns_free satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/crossinterp.c:2336-2379"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharedns_free_L2336_spec
    thm := some ``c_Python_crossinterp_c__sharedns_free_L2336_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-Enter-L2672"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_Enter"]
    statement := "_PyXI_Enter satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:2672-2784"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_Enter_L2672_spec
    thm := some ``c_Python_crossinterp_c__PyXI_Enter_L2672_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-Exit-L2791"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_Exit"]
    statement := "_PyXI_Exit satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/crossinterp.c:2791-2890"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_Exit_L2791_spec
    thm := some ``c_Python_crossinterp_c__PyXI_Exit_L2791_thm },
  { id := "c-wp-Python-crossinterp-c-capture-session-error-L2896"
    pyFile := "Python/crossinterp.c"
    pyFns := ["capture_session_error"]
    statement := "capture_session_error satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/crossinterp.c:2896-2934"
    status := .proven
    prop := ``c_Python_crossinterp_c_capture_session_error_L2896_spec
    thm := some ``c_Python_crossinterp_c_capture_session_error_L2896_thm },
  { id := "c-wp-Python-crossinterp-c-pop-preserved-L2984"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_pop_preserved"]
    statement := "_pop_preserved satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:2984-3043"
    status := .proven
    prop := ``c_Python_crossinterp_c__pop_preserved_L2984_spec
    thm := some ``c_Python_crossinterp_c__pop_preserved_L2984_thm },
  { id := "c-wp-Python-crossinterp-c-finish-preserved-L3046"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_finish_preserved"]
    statement := "_finish_preserved satisfies exact postconditions on 3 branch path(s)"
    source := "Python/crossinterp.c:3046-3068"
    status := .proven
    prop := ``c_Python_crossinterp_c__finish_preserved_L3046_spec
    thm := some ``c_Python_crossinterp_c__finish_preserved_L3046_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-Preserve-L3071"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_Preserve"]
    statement := "_PyXI_Preserve satisfies exact postconditions on 2 branch path(s)"
    source := "Python/crossinterp.c:3071-3100"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_Preserve_L3071_spec
    thm := some ``c_Python_crossinterp_c__PyXI_Preserve_L3071_thm },
  { id := "c-wp-Python-crossinterp-c-Py-xi-state-init-L3140"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_Py_xi_state_init"]
    statement := "_Py_xi_state_init satisfies exact postconditions on 1 branch path(s)"
    source := "Python/crossinterp.c:3140-3163"
    status := .proven
    prop := ``c_Python_crossinterp_c__Py_xi_state_init_L3140_spec
    thm := some ``c_Python_crossinterp_c__Py_xi_state_init_L3140_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-Init-L3186"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_Init"]
    statement := "_PyXI_Init satisfies exact postconditions on 3 branch path(s)"
    source := "Python/crossinterp.c:3186-3217"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_Init_L3186_spec
    thm := some ``c_Python_crossinterp_c__PyXI_Init_L3186_thm },
  { id := "c-wp-Python-dtoa-c-d2b-L1040"
    pyFile := "Python/dtoa.c"
    pyFns := ["d2b"]
    statement := "d2b satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/dtoa.c:1040-1082"
    status := .proven
    prop := ``c_Python_dtoa_c_d2b_L1040_spec
    thm := some ``c_Python_dtoa_c_d2b_L1040_thm },
  { id := "c-wp-Python-dtoa-c-quorem-L1142"
    pyFile := "Python/dtoa.c"
    pyFns := ["quorem"]
    statement := "quorem satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/dtoa.c:1142-1205"
    status := .proven
    prop := ``c_Python_dtoa_c_quorem_L1142_spec
    thm := some ``c_Python_dtoa_c_quorem_L1142_thm },
  { id := "c-wp-Python-dynload-hpux-c-PyImport-FindSharedFuncptr-L18"
    pyFile := "Python/dynload_hpux.c"
    pyFns := ["_PyImport_FindSharedFuncptr"]
    statement := "_PyImport_FindSharedFuncptr satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/dynload_hpux.c:18-76"
    status := .proven
    prop := ``c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_spec
    thm := some ``c_Python_dynload_hpux_c__PyImport_FindSharedFuncptr_L18_thm },
  { id := "c-wp-Python-errors-c-PyErr-CreateException-L33"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_CreateException"]
    statement := "_PyErr_CreateException satisfies exact postconditions on 2 branch path(s)"
    source := "Python/errors.c:33-56"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_CreateException_L33_spec
    thm := some ``c_Python_errors_c__PyErr_CreateException_L33_thm },
  { id := "c-wp-Python-errors-c-PyErr-Restore-L59"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_Restore"]
    statement := "_PyErr_Restore satisfies exact postconditions on 3 branch path(s)"
    source := "Python/errors.c:59-99"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_Restore_L59_spec
    thm := some ``c_Python_errors_c__PyErr_Restore_L59_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetObject-L152"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetObject"]
    statement := "_PyErr_SetObject satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/errors.c:152-241"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetObject_L152_spec
    thm := some ``c_Python_errors_c__PyErr_SetObject_L152_thm },
  { id := "c-wp-Python-errors-c-PyErr-GivenExceptionMatches-L332"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_GivenExceptionMatches"]
    statement := "PyErr_GivenExceptionMatches satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/errors.c:332-370"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_GivenExceptionMatches_L332_spec
    thm := some ``c_Python_errors_c_PyErr_GivenExceptionMatches_L332_thm },
  { id := "c-wp-Python-errors-c-PyErr-NormalizeException-L399"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_NormalizeException"]
    statement := "_PyErr_NormalizeException satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/errors.c:399-498"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_NormalizeException_L399_spec
    thm := some ``c_Python_errors_c__PyErr_NormalizeException_L399_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetFromErrnoWithFilenameObjects-L826"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetFromErrnoWithFilenameObjects"]
    statement := "PyErr_SetFromErrnoWithFilenameObjects satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/errors.c:826-921"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_spec
    thm := some ``c_Python_errors_c_PyErr_SetFromErrnoWithFilenameObjects_L826_thm },
  { id := "c-wp-Python-errors-c-new-importerror-L1084"
    pyFile := "Python/errors.c"
    pyFns := ["new_importerror"]
    statement := "new_importerror satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/errors.c:1084-1135"
    status := .proven
    prop := ``c_Python_errors_c_new_importerror_L1084_spec
    thm := some ``c_Python_errors_c_new_importerror_L1084_thm },
  { id := "c-wp-Python-errors-c-PyErr-NewException-L1297"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_NewException"]
    statement := "PyErr_NewException satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/errors.c:1297-1347"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_NewException_L1297_spec
    thm := some ``c_Python_errors_c_PyErr_NewException_L1297_thm },
  { id := "c-wp-Python-errors-c-PyErr-NewExceptionWithDoc-L1352"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_NewExceptionWithDoc"]
    statement := "PyErr_NewExceptionWithDoc satisfies exact postconditions on 3 branch path(s)"
    source := "Python/errors.c:1352-1381"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_spec
    thm := some ``c_Python_errors_c_PyErr_NewExceptionWithDoc_L1352_thm },
  { id := "c-wp-Python-errors-c-make-unraisable-hook-args-L1428"
    pyFile := "Python/errors.c"
    pyFns := ["make_unraisable_hook_args"]
    statement := "make_unraisable_hook_args satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/errors.c:1428-1459"
    status := .proven
    prop := ``c_Python_errors_c_make_unraisable_hook_args_L1428_spec
    thm := some ``c_Python_errors_c_make_unraisable_hook_args_L1428_thm }
]

end PyLean.CWP.CWave29ak
