import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/errors.c:285-289` (`PyErr_SetNone`). -/
def c_Python_errors_c_PyErr_SetNone_L285_fn : CFunc :=
  { name := "PyErr_SetNone"
    pyFile := "Python/errors.c"
    lineStart := 285
    lineEnd := 289
    params := ["exception"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetNone" [(.var "tstate"), (.var "exception")]))) }

def c_Python_errors_c_PyErr_SetNone_L285_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetNone_L285_fn [a_exception] h).fields = ((defaultCEnv "_PyErr_SetNone" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetNone_L285_fn [a_exception] h).exc = ((defaultCEnv "_PyErr_SetNone" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_SetNone_L285_thm : c_Python_errors_c_PyErr_SetNone_L285_spec := by unfold c_Python_errors_c_PyErr_SetNone_L285_spec c_Python_errors_c_PyErr_SetNone_L285_fn; c_wp

/-- Mirror of `Python/errors.c:293-301` (`_PyErr_SetString`). -/
def c_Python_errors_c__PyErr_SetString_L293_fn : CFunc :=
  { name := "_PyErr_SetString"
    pyFile := "Python/errors.c"
    lineStart := 293
    lineEnd := 301
    params := ["tstate", "exception", "string"]
    body := (.seq (.callAssign "value" "PyUnicode_FromString" [(.var "string")]) (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "exception"), (.var "value")])) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop)) }

def c_Python_errors_c__PyErr_SetString_L293_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_string : CVal),
    (((evalBinOp .ne (defaultCEnv "PyUnicode_FromString" [a_string] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_SetString_L293_fn [a_tstate, a_exception, a_string] h).fields = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyUnicode_FromString" [a_string] h).1] (defaultCEnv "_PyErr_SetObject" [a_tstate, a_exception, (defaultCEnv "PyUnicode_FromString" [a_string] h).1] (defaultCEnv "PyUnicode_FromString" [a_string] h).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_SetString_L293_fn [a_tstate, a_exception, a_string] h).exc = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyUnicode_FromString" [a_string] h).1] (defaultCEnv "_PyErr_SetObject" [a_tstate, a_exception, (defaultCEnv "PyUnicode_FromString" [a_string] h).1] (defaultCEnv "PyUnicode_FromString" [a_string] h).2).2).2).exc)) ∧
    (((evalBinOp .ne (defaultCEnv "PyUnicode_FromString" [a_string] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_SetString_L293_fn [a_tstate, a_exception, a_string] h).fields = ((defaultCEnv "PyUnicode_FromString" [a_string] h).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_SetString_L293_fn [a_tstate, a_exception, a_string] h).exc = ((defaultCEnv "PyUnicode_FromString" [a_string] h).2).exc))

theorem c_Python_errors_c__PyErr_SetString_L293_thm : c_Python_errors_c__PyErr_SetString_L293_spec := by unfold c_Python_errors_c__PyErr_SetString_L293_spec c_Python_errors_c__PyErr_SetString_L293_fn; c_wp

/-- Mirror of `Python/errors.c:304-308` (`PyErr_SetString`). -/
def c_Python_errors_c_PyErr_SetString_L304_fn : CFunc :=
  { name := "PyErr_SetString"
    pyFile := "Python/errors.c"
    lineStart := 304
    lineEnd := 308
    params := ["exception", "string"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "exception"), (.var "string")]))) }

def c_Python_errors_c_PyErr_SetString_L304_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_string : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetString_L304_fn [a_exception, a_string] h).fields = ((defaultCEnv "_PyErr_SetString" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_string] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetString_L304_fn [a_exception, a_string] h).exc = ((defaultCEnv "_PyErr_SetString" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_string] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_SetString_L304_thm : c_Python_errors_c_PyErr_SetString_L304_spec := by unfold c_Python_errors_c_PyErr_SetString_L304_spec c_Python_errors_c_PyErr_SetString_L304_fn; c_wp

/-- Mirror of `Python/errors.c:311-318` (`_PyErr_SetLocaleString`). -/
def c_Python_errors_c__PyErr_SetLocaleString_L311_fn : CFunc :=
  { name := "_PyErr_SetLocaleString"
    pyFile := "Python/errors.c"
    lineStart := 311
    lineEnd := 318
    params := ["exception", "string"]
    body := (.seq (.callAssign "value" "PyUnicode_DecodeLocale" [(.var "string"), (.str "surrogateescape")]) (.ifElse (.binop .ne (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "exception"), (.var "value")])) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop)) }

def c_Python_errors_c__PyErr_SetLocaleString_L311_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_string : CVal),
    (((evalBinOp .ne (defaultCEnv "PyUnicode_DecodeLocale" [a_string, (.str "surrogateescape")] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_SetLocaleString_L311_fn [a_exception, a_string] h).exc.isSome = true)) ∧
    (((evalBinOp .ne (defaultCEnv "PyUnicode_DecodeLocale" [a_string, (.str "surrogateescape")] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_SetLocaleString_L311_fn [a_exception, a_string] h).fields = ((defaultCEnv "PyUnicode_DecodeLocale" [a_string, (.str "surrogateescape")] h).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_SetLocaleString_L311_fn [a_exception, a_string] h).exc = ((defaultCEnv "PyUnicode_DecodeLocale" [a_string, (.str "surrogateescape")] h).2).exc))

theorem c_Python_errors_c__PyErr_SetLocaleString_L311_thm : c_Python_errors_c__PyErr_SetLocaleString_L311_spec := by unfold c_Python_errors_c__PyErr_SetLocaleString_L311_spec c_Python_errors_c__PyErr_SetLocaleString_L311_fn; c_wp

/-- Mirror of `Python/errors.c:321-328` (`PyErr_Occurred`). -/
def c_Python_errors_c_PyErr_Occurred_L321_fn : CFunc :=
  { name := "PyErr_Occurred"
    pyFile := "Python/errors.c"
    lineStart := 321
    lineEnd := 328
    params := []
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_Occurred" [(.var "tstate")])))) }

def c_Python_errors_c_PyErr_Occurred_L321_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_errors_c_PyErr_Occurred_L321_fn [] h = (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_Py_AssertHoldsTstateFunc" [(.str "__func__")] h).2).2).1

theorem c_Python_errors_c_PyErr_Occurred_L321_thm : c_Python_errors_c_PyErr_Occurred_L321_spec := by unfold c_Python_errors_c_PyErr_Occurred_L321_spec c_Python_errors_c_PyErr_Occurred_L321_fn; c_wp

/-- Mirror of `Python/errors.c:374-377` (`_PyErr_ExceptionMatches`). -/
def c_Python_errors_c__PyErr_ExceptionMatches_L374_fn : CFunc :=
  { name := "_PyErr_ExceptionMatches"
    pyFile := "Python/errors.c"
    lineStart := 374
    lineEnd := 377
    params := ["tstate", "exc"]
    body := (.ret (.call "PyErr_GivenExceptionMatches" [(.call "_PyErr_Occurred" [(.var "tstate")]), (.var "exc")])) }

def c_Python_errors_c__PyErr_ExceptionMatches_L374_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exc : CVal),
    callCFuncRet c_Python_errors_c__PyErr_ExceptionMatches_L374_fn [a_tstate, a_exc] h = (defaultCEnv "PyErr_GivenExceptionMatches" [(defaultCEnv "_PyErr_Occurred" [a_tstate] h).1, a_exc] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1

theorem c_Python_errors_c__PyErr_ExceptionMatches_L374_thm : c_Python_errors_c__PyErr_ExceptionMatches_L374_spec := by unfold c_Python_errors_c__PyErr_ExceptionMatches_L374_spec c_Python_errors_c__PyErr_ExceptionMatches_L374_fn; c_wp

/-- Mirror of `Python/errors.c:381-385` (`PyErr_ExceptionMatches`). -/
def c_Python_errors_c_PyErr_ExceptionMatches_L381_fn : CFunc :=
  { name := "PyErr_ExceptionMatches"
    pyFile := "Python/errors.c"
    lineStart := 381
    lineEnd := 385
    params := ["exc"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "exc")]))) }

def c_Python_errors_c_PyErr_ExceptionMatches_L381_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    callCFuncRet c_Python_errors_c_PyErr_ExceptionMatches_L381_fn [a_exc] h = (defaultCEnv "_PyErr_ExceptionMatches" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_errors_c_PyErr_ExceptionMatches_L381_thm : c_Python_errors_c_PyErr_ExceptionMatches_L381_spec := by unfold c_Python_errors_c_PyErr_ExceptionMatches_L381_spec c_Python_errors_c_PyErr_ExceptionMatches_L381_fn; c_wp

/-- Mirror of `Python/errors.c:502-506` (`PyErr_NormalizeException`). -/
def c_Python_errors_c_PyErr_NormalizeException_L502_fn : CFunc :=
  { name := "PyErr_NormalizeException"
    pyFile := "Python/errors.c"
    lineStart := 502
    lineEnd := 506
    params := ["exc", "val", "tb"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_NormalizeException" [(.var "tstate"), (.var "exc"), (.var "val"), (.var "tb")]))) }

def c_Python_errors_c_PyErr_NormalizeException_L502_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_val : CVal) (a_tb : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_NormalizeException_L502_fn [a_exc, a_val, a_tb] h).fields = ((defaultCEnv "_PyErr_NormalizeException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc, a_val, a_tb] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_NormalizeException_L502_fn [a_exc, a_val, a_tb] h).exc = ((defaultCEnv "_PyErr_NormalizeException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc, a_val, a_tb] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_NormalizeException_L502_thm : c_Python_errors_c_PyErr_NormalizeException_L502_spec := by unfold c_Python_errors_c_PyErr_NormalizeException_L502_spec c_Python_errors_c_PyErr_NormalizeException_L502_fn; c_wp

/-- Mirror of `Python/errors.c:510-514` (`_PyErr_GetRaisedException`). -/
def c_Python_errors_c__PyErr_GetRaisedException_L510_fn : CFunc :=
  { name := "_PyErr_GetRaisedException"
    pyFile := "Python/errors.c"
    lineStart := 510
    lineEnd := 514
    params := ["tstate"]
    body := (.seq (.assignLocal "exc" (.field (.var "tstate") "current_exception")) (.seq (.assignField (.var "tstate") "current_exception" (.int 0)) (.ret (.var "exc")))) }

def c_Python_errors_c__PyErr_GetRaisedException_L510_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_errors_c__PyErr_GetRaisedException_L510_fn [(.ptr o_tstate)] h).fields o_tstate "current_exception" = (.int 0) ∧
    (∀ f' : String, f' ≠ "current_exception" → (callCFuncHeap c_Python_errors_c__PyErr_GetRaisedException_L510_fn [(.ptr o_tstate)] h).fields o_tstate f' = h.fields o_tstate f') ∧
    callCFuncRet c_Python_errors_c__PyErr_GetRaisedException_L510_fn [(.ptr o_tstate)] h = (h.fields o_tstate "current_exception")

theorem c_Python_errors_c__PyErr_GetRaisedException_L510_thm : c_Python_errors_c__PyErr_GetRaisedException_L510_spec := by unfold c_Python_errors_c__PyErr_GetRaisedException_L510_spec c_Python_errors_c__PyErr_GetRaisedException_L510_fn; c_wp

/-- Mirror of `Python/errors.c:517-521` (`PyErr_GetRaisedException`). -/
def c_Python_errors_c_PyErr_GetRaisedException_L517_fn : CFunc :=
  { name := "PyErr_GetRaisedException"
    pyFile := "Python/errors.c"
    lineStart := 517
    lineEnd := 521
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_GetRaisedException" [(.var "tstate")]))) }

def c_Python_errors_c_PyErr_GetRaisedException_L517_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_errors_c_PyErr_GetRaisedException_L517_fn [] h = (defaultCEnv "_PyErr_GetRaisedException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_errors_c_PyErr_GetRaisedException_L517_thm : c_Python_errors_c_PyErr_GetRaisedException_L517_spec := by unfold c_Python_errors_c_PyErr_GetRaisedException_L517_spec c_Python_errors_c_PyErr_GetRaisedException_L517_fn; c_wp

/-- Mirror of `Python/errors.c:524-537` (`_PyErr_Fetch`). -/
def c_Python_errors_c__PyErr_Fetch_L524_fn : CFunc :=
  { name := "_PyErr_Fetch"
    pyFile := "Python/errors.c"
    lineStart := 524
    lineEnd := 537
    params := ["tstate", "p_type", "p_value", "p_traceback"]
    body := (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.var "exc")) (.ifElse (.binop .eq (.var "exc") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.int 0))) (.seq (.exprStmt (.call "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.var "exc")])])) (.exprStmt (.call "PyException_GetTraceback" [(.var "exc")])))))) }

def c_Python_errors_c__PyErr_Fetch_L524_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_p_type : CVal) (a_p_value : CVal) (a_p_traceback : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_Fetch_L524_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).fields = ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_Fetch_L524_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).exc = ((defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_Fetch_L524_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).fields = ((defaultCEnv "PyException_GetTraceback" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).1] (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_Fetch_L524_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).exc = ((defaultCEnv "PyException_GetTraceback" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).1] (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).1] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h).2).2).2).2).exc))

theorem c_Python_errors_c__PyErr_Fetch_L524_thm : c_Python_errors_c__PyErr_Fetch_L524_spec := by unfold c_Python_errors_c__PyErr_Fetch_L524_spec c_Python_errors_c__PyErr_Fetch_L524_fn; c_wp

/-- Mirror of `Python/errors.c:541-545` (`PyErr_Fetch`). -/
def c_Python_errors_c_PyErr_Fetch_L541_fn : CFunc :=
  { name := "PyErr_Fetch"
    pyFile := "Python/errors.c"
    lineStart := 541
    lineEnd := 545
    params := ["p_type", "p_value", "p_traceback"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_Fetch" [(.var "tstate"), (.var "p_type"), (.var "p_value"), (.var "p_traceback")]))) }

def c_Python_errors_c_PyErr_Fetch_L541_spec : Prop :=
  ∀ (h : CHeap) (a_p_type : CVal) (a_p_value : CVal) (a_p_traceback : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_Fetch_L541_fn [a_p_type, a_p_value, a_p_traceback] h).fields = ((defaultCEnv "_PyErr_Fetch" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_p_type, a_p_value, a_p_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_Fetch_L541_fn [a_p_type, a_p_value, a_p_traceback] h).exc = ((defaultCEnv "_PyErr_Fetch" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_p_type, a_p_value, a_p_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_Fetch_L541_thm : c_Python_errors_c_PyErr_Fetch_L541_spec := by unfold c_Python_errors_c_PyErr_Fetch_L541_spec c_Python_errors_c_PyErr_Fetch_L541_fn; c_wp

/-- Mirror of `Python/errors.c:549-552` (`_PyErr_Clear`). -/
def c_Python_errors_c__PyErr_Clear_L549_fn : CFunc :=
  { name := "_PyErr_Clear"
    pyFile := "Python/errors.c"
    lineStart := 549
    lineEnd := 552
    params := ["tstate"]
    body := (.exprStmt (.call "_PyErr_Restore" [(.var "tstate"), (.int 0), (.int 0), (.int 0)])) }

def c_Python_errors_c__PyErr_Clear_L549_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_Clear_L549_fn [a_tstate] h).fields = ((defaultCEnv "_PyErr_Restore" [a_tstate, (.int 0), (.int 0), (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_Clear_L549_fn [a_tstate] h).exc = ((defaultCEnv "_PyErr_Restore" [a_tstate, (.int 0), (.int 0), (.int 0)] h).2).exc

theorem c_Python_errors_c__PyErr_Clear_L549_thm : c_Python_errors_c__PyErr_Clear_L549_spec := by unfold c_Python_errors_c__PyErr_Clear_L549_spec c_Python_errors_c__PyErr_Clear_L549_fn; c_wp

/-- Mirror of `Python/errors.c:556-560` (`PyErr_Clear`). -/
def c_Python_errors_c_PyErr_Clear_L556_fn : CFunc :=
  { name := "PyErr_Clear"
    pyFile := "Python/errors.c"
    lineStart := 556
    lineEnd := 560
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")]))) }

def c_Python_errors_c_PyErr_Clear_L556_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_errors_c_PyErr_Clear_L556_fn [] h).fields = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_Clear_L556_fn [] h).exc = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_Clear_L556_thm : c_Python_errors_c_PyErr_Clear_L556_spec := by unfold c_Python_errors_c_PyErr_Clear_L556_spec c_Python_errors_c_PyErr_Clear_L556_fn; c_wp

/-- Mirror of `Python/errors.c:563-574` (`get_exc_type`). -/
def c_Python_errors_c_get_exc_type_L563_fn : CFunc :=
  { name := "get_exc_type"
    pyFile := "Python/errors.c"
    lineStart := 563
    lineEnd := 574
    params := ["exc_value"]
    body := (.ifElse (.binop .or (.binop .eq (.var "exc_value") (.int 0)) (.binop .eq (.var "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.ret (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "exc_value")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_Py_NewRef" [(.var "type")])))))) }

def c_Python_errors_c_get_exc_type_L563_spec : Prop :=
  ∀ (h : CHeap) (a_exc_value : CVal),
    (((evalBinOp .or (evalBinOp .eq a_exc_value (.int 0)) (evalBinOp .eq a_exc_value (evalUnOp .addr (.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_errors_c_get_exc_type_L563_fn [a_exc_value] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .or (evalBinOp .eq a_exc_value (.int 0)) (evalBinOp .eq a_exc_value (evalUnOp .addr (.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Python_errors_c_get_exc_type_L563_fn [a_exc_value] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [a_exc_value] h).1] (defaultCEnv "_Py_TYPE_impl" [a_exc_value] h).2).1))

theorem c_Python_errors_c_get_exc_type_L563_thm : c_Python_errors_c_get_exc_type_L563_spec := by unfold c_Python_errors_c_get_exc_type_L563_spec c_Python_errors_c_get_exc_type_L563_fn; c_wp

/-- Mirror of `Python/errors.c:577-587` (`get_exc_traceback`). -/
def c_Python_errors_c_get_exc_traceback_L577_fn : CFunc :=
  { name := "get_exc_traceback"
    pyFile := "Python/errors.c"
    lineStart := 577
    lineEnd := 587
    params := ["exc_value"]
    body := (.ifElse (.binop .or (.binop .eq (.var "exc_value") (.int 0)) (.binop .eq (.var "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.ret (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tb" "PyException_GetTraceback" [(.var "exc_value")]) (.ret (.ite (.var "tb") (.var "tb") (.unop .addr (.opaque "Py_None" []))))))) }

def c_Python_errors_c_get_exc_traceback_L577_spec : Prop :=
  ∀ (h : CHeap) (a_exc_value : CVal),
    (((evalBinOp .or (evalBinOp .eq a_exc_value (.int 0)) (evalBinOp .eq a_exc_value (evalUnOp .addr (.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_errors_c_get_exc_traceback_L577_fn [a_exc_value] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .or (evalBinOp .eq a_exc_value (.int 0)) (evalBinOp .eq a_exc_value (evalUnOp .addr (.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Python_errors_c_get_exc_traceback_L577_fn [a_exc_value] h = (if ((defaultCEnv "PyException_GetTraceback" [a_exc_value] h).1).truthy then (defaultCEnv "PyException_GetTraceback" [a_exc_value] h).1 else (evalUnOp .addr (.opaque "Py_None" [])))))

theorem c_Python_errors_c_get_exc_traceback_L577_thm : c_Python_errors_c_get_exc_traceback_L577_spec := by unfold c_Python_errors_c_get_exc_traceback_L577_spec c_Python_errors_c_get_exc_traceback_L577_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2703-2718` (`treebuilder_add_subelement`). -/
def c_Modules__elementtree_c_treebuilder_add_subelement_L2703_fn : CFunc :=
  { name := "treebuilder_add_subelement"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2703
    lineEnd := 2718
    params := ["st", "element", "child"]
    body := (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "element"), (.field (.var "st") "Element_Type")]) (.seq (.assignLocal "elem" (.var "element")) (.ret (.call "element_add_subelement" [(.var "st"), (.var "elem"), (.var "child")]))) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.var "element"), (.field (.var "st") "str_append"), (.var "child")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0)))))) }

def c_Modules__elementtree_c_treebuilder_add_subelement_L2703_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_element : Nat) (a_child : CVal),
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).1).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_add_subelement_L2703_fn [(.ptr o_st), (.ptr o_element), a_child] h = (defaultCEnv "element_add_subelement" [(.ptr o_st), (.ptr o_element), a_child] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).2).1)) ∧
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [(.ptr o_element), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).2.fields o_st "str_append"), a_child] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_add_subelement_L2703_fn [(.ptr o_st), (.ptr o_element), a_child] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [(.ptr o_element), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).2.fields o_st "str_append"), a_child] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_element), (h.fields o_st "Element_Type")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_add_subelement_L2703_fn [(.ptr o_st), (.ptr o_element), a_child] h = (.int 0)))

theorem c_Modules__elementtree_c_treebuilder_add_subelement_L2703_thm : c_Modules__elementtree_c_treebuilder_add_subelement_L2703_spec := by unfold c_Modules__elementtree_c_treebuilder_add_subelement_L2703_spec c_Modules__elementtree_c_treebuilder_add_subelement_L2703_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2721-2736` (`treebuilder_append_event`). -/
def c_Modules__elementtree_c_treebuilder_append_event_L2721_fn : CFunc :=
  { name := "treebuilder_append_event"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2721
    lineEnd := 2736
    params := ["self", "action", "node"]
    body := (.seq (.ifElse (.binop .ne (.var "action") (.int 0)) (.seq (.callAssign "event" "_PyTuple_FromPair" [(.var "action"), (.var "node")]) (.seq (.ifElse (.binop .eq (.var "event") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "events_append"), (.var "event")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "event")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")]))))))) .nop) (.ret (.int 0))) }

def c_Modules__elementtree_c_treebuilder_append_event_L2721_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_action : CVal) (a_node : CVal),
    (((evalBinOp .ne a_action (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_append_event_L2721_fn [(.ptr o_self), a_action, a_node] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne a_action (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [((defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).2.fields o_self "events_append"), (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).1] (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_append_event_L2721_fn [(.ptr o_self), a_action, a_node] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne a_action (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallOneArg" [((defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).2.fields o_self "events_append"), (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).1] (defaultCEnv "_PyTuple_FromPair" [a_action, a_node] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_append_event_L2721_fn [(.ptr o_self), a_action, a_node] h = (.int 0))) ∧
    (((evalBinOp .ne a_action (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_append_event_L2721_fn [(.ptr o_self), a_action, a_node] h = (.int 0)))

theorem c_Modules__elementtree_c_treebuilder_append_event_L2721_thm : c_Modules__elementtree_c_treebuilder_append_event_L2721_spec := by unfold c_Modules__elementtree_c_treebuilder_append_event_L2721_spec c_Modules__elementtree_c_treebuilder_append_event_L2721_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2966-2984` (`treebuilder_handle_start_ns`). -/
def c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn : CFunc :=
  { name := "treebuilder_handle_start_ns"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2966
    lineEnd := 2984
    params := ["self", "prefix", "uri"]
    body := (.seq (.ifElse (.binop .and (.field (.var "self") "events_append") (.field (.var "self") "start_ns_event_obj")) (.seq (.callAssign "parcel" "_PyTuple_FromPair" [(.var "prefix"), (.var "uri")]) (.seq (.ifElse (.unop .not (.var "parcel")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "start_ns_event_obj"), (.var "parcel")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "parcel")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "parcel")]))))) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_prefix : CVal) (a_uri : CVal),
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "start_ns_event_obj"))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn [(.ptr o_self), a_prefix, a_uri] h = (.int 0))) ∧
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "start_ns_event_obj"))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "treebuilder_append_event" [(.ptr o_self), ((defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).2.fields o_self "start_ns_event_obj"), (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).1] (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn [(.ptr o_self), a_prefix, a_uri] h = (.int 0))) ∧
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "start_ns_event_obj"))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "treebuilder_append_event" [(.ptr o_self), ((defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).2.fields o_self "start_ns_event_obj"), (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).1] (defaultCEnv "_PyTuple_FromPair" [a_prefix, a_uri] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn [(.ptr o_self), a_prefix, a_uri] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "start_ns_event_obj"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn [(.ptr o_self), a_prefix, a_uri] h = (.opaque "Py_None" [])))

theorem c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_thm : c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_spec c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2987-2996` (`treebuilder_handle_end_ns`). -/
def c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_fn : CFunc :=
  { name := "treebuilder_handle_end_ns"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2987
    lineEnd := 2996
    params := ["self", "prefix"]
    body := (.seq (.ifElse (.binop .and (.field (.var "self") "events_append") (.field (.var "self") "end_ns_event_obj")) (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "end_ns_event_obj"), (.var "prefix")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_prefix : CVal),
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "end_ns_event_obj"))).truthy = true → ((evalBinOp .lt (defaultCEnv "treebuilder_append_event" [(.ptr o_self), (h.fields o_self "end_ns_event_obj"), a_prefix] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_fn [(.ptr o_self), a_prefix] h = (.int 0))) ∧
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "end_ns_event_obj"))).truthy = true → ((evalBinOp .lt (defaultCEnv "treebuilder_append_event" [(.ptr o_self), (h.fields o_self "end_ns_event_obj"), a_prefix] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_fn [(.ptr o_self), a_prefix] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .and (h.fields o_self "events_append") (h.fields o_self "end_ns_event_obj"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_fn [(.ptr o_self), a_prefix] h = (.opaque "Py_None" [])))

theorem c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_thm : c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_spec c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3010-3014` (`_elementtree_TreeBuilder_data_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_data_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3010
    lineEnd := 3014
    params := ["self", "data"]
    body := (.ret (.call "treebuilder_handle_data" [(.var "self"), (.var "data")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_data : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_fn [a_self, a_data] h = (defaultCEnv "treebuilder_handle_data" [a_self, a_data] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_spec c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3025-3029` (`_elementtree_TreeBuilder_end_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_end_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3025
    lineEnd := 3029
    params := ["self", "tag"]
    body := (.ret (.call "treebuilder_handle_end" [(.var "self"), (.var "tag")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_tag : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_fn [a_self, a_tag] h = (defaultCEnv "treebuilder_handle_end" [a_self, a_tag] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_spec c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3040-3045` (`_elementtree_TreeBuilder_comment_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_comment_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3040
    lineEnd := 3045
    params := ["self", "text"]
    body := (.ret (.call "treebuilder_handle_comment" [(.var "self"), (.var "text")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_text : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_fn [a_self, a_text] h = (defaultCEnv "treebuilder_handle_comment" [a_self, a_text] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_spec c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3057-3062` (`_elementtree_TreeBuilder_pi_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_pi_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3057
    lineEnd := 3062
    params := ["self", "target", "text"]
    body := (.ret (.call "treebuilder_handle_pi" [(.var "self"), (.var "target"), (.var "text")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_target : CVal) (a_text : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_fn [a_self, a_target, a_text] h = (defaultCEnv "treebuilder_handle_pi" [a_self, a_target, a_text] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_spec c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3065-3077` (`treebuilder_done`). -/
def c_Modules__elementtree_c_treebuilder_done_L3065_fn : CFunc :=
  { name := "treebuilder_done"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3065
    lineEnd := 3077
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "root") (.assignLocal "res" (.field (.var "self") "root")) (.assignLocal "res" (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "__cwp_Py_NewRef" [(.var "res")]))) }

def c_Modules__elementtree_c_treebuilder_done_L3065_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "root")).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_done_L3065_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "root")] h).1)) ∧
    (((h.fields o_self "root")).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_done_L3065_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1))

theorem c_Modules__elementtree_c_treebuilder_done_L3065_thm : c_Modules__elementtree_c_treebuilder_done_L3065_spec := by unfold c_Modules__elementtree_c_treebuilder_done_L3065_spec c_Modules__elementtree_c_treebuilder_done_L3065_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3085-3089` (`_elementtree_TreeBuilder_close_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_close_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3085
    lineEnd := 3089
    params := ["self"]
    body := (.ret (.call "treebuilder_done" [(.var "self")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_fn [a_self] h = (defaultCEnv "treebuilder_done" [a_self] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_spec c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3101-3106` (`_elementtree_TreeBuilder_start_impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_fn : CFunc :=
  { name := "_elementtree_TreeBuilder_start_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3101
    lineEnd := 3106
    params := ["self", "tag", "attrs"]
    body := (.ret (.call "treebuilder_handle_start" [(.var "self"), (.var "tag"), (.var "attrs")])) }

def c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_tag : CVal) (a_attrs : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_fn [a_self, a_tag, a_attrs] h = (defaultCEnv "treebuilder_handle_start" [a_self, a_tag, a_attrs] h).1

theorem c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_thm : c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_spec c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_fn; c_wp

/-- Mirror of `Python/errors.c:612-616` (`PyErr_GetHandledException`). -/
def c_Python_errors_c_PyErr_GetHandledException_L612_fn : CFunc :=
  { name := "PyErr_GetHandledException"
    pyFile := "Python/errors.c"
    lineStart := 612
    lineEnd := 616
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyErr_GetHandledException" [(.var "tstate")]))) }

def c_Python_errors_c_PyErr_GetHandledException_L612_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_errors_c_PyErr_GetHandledException_L612_fn [] h = (defaultCEnv "_PyErr_GetHandledException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_errors_c_PyErr_GetHandledException_L612_thm : c_Python_errors_c_PyErr_GetHandledException_L612_spec := by unfold c_Python_errors_c_PyErr_GetHandledException_L612_spec c_Python_errors_c_PyErr_GetHandledException_L612_fn; c_wp

/-- Mirror of `Python/errors.c:625-629` (`PyErr_SetHandledException`). -/
def c_Python_errors_c_PyErr_SetHandledException_L625_fn : CFunc :=
  { name := "PyErr_SetHandledException"
    pyFile := "Python/errors.c"
    lineStart := 625
    lineEnd := 629
    params := ["exc"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetHandledException" [(.var "tstate"), (.var "exc")]))) }

def c_Python_errors_c_PyErr_SetHandledException_L625_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetHandledException_L625_fn [a_exc] h).fields = ((defaultCEnv "_PyErr_SetHandledException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetHandledException_L625_fn [a_exc] h).exc = ((defaultCEnv "_PyErr_SetHandledException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_SetHandledException_L625_thm : c_Python_errors_c_PyErr_SetHandledException_L625_spec := by unfold c_Python_errors_c_PyErr_SetHandledException_L625_spec c_Python_errors_c_PyErr_SetHandledException_L625_fn; c_wp

/-- Mirror of `Python/errors.c:632-636` (`PyErr_GetExcInfo`). -/
def c_Python_errors_c_PyErr_GetExcInfo_L632_fn : CFunc :=
  { name := "PyErr_GetExcInfo"
    pyFile := "Python/errors.c"
    lineStart := 632
    lineEnd := 636
    params := ["p_type", "p_value", "p_traceback"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_GetExcInfo" [(.var "tstate"), (.var "p_type"), (.var "p_value"), (.var "p_traceback")]))) }

def c_Python_errors_c_PyErr_GetExcInfo_L632_spec : Prop :=
  ∀ (h : CHeap) (a_p_type : CVal) (a_p_value : CVal) (a_p_traceback : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_GetExcInfo_L632_fn [a_p_type, a_p_value, a_p_traceback] h).fields = ((defaultCEnv "_PyErr_GetExcInfo" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_p_type, a_p_value, a_p_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_GetExcInfo_L632_fn [a_p_type, a_p_value, a_p_traceback] h).exc = ((defaultCEnv "_PyErr_GetExcInfo" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_p_type, a_p_value, a_p_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_GetExcInfo_L632_thm : c_Python_errors_c_PyErr_GetExcInfo_L632_spec := by unfold c_Python_errors_c_PyErr_GetExcInfo_L632_spec c_Python_errors_c_PyErr_GetExcInfo_L632_fn; c_wp

/-- Mirror of `Python/errors.c:639-646` (`PyErr_SetExcInfo`). -/
def c_Python_errors_c_PyErr_SetExcInfo_L639_fn : CFunc :=
  { name := "PyErr_SetExcInfo"
    pyFile := "Python/errors.c"
    lineStart := 639
    lineEnd := 646
    params := ["type", "value", "traceback"]
    body := (.seq (.exprStmt (.call "PyErr_SetHandledException" [(.var "value")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "type")])) (.exprStmt (.call "Py_XDECREF" [(.var "traceback")]))))) }

def c_Python_errors_c_PyErr_SetExcInfo_L639_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_value : CVal) (a_traceback : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetExcInfo_L639_fn [a_type, a_value, a_traceback] h).fields = ((defaultCEnv "Py_XDECREF" [a_traceback] (defaultCEnv "Py_XDECREF" [a_type] (defaultCEnv "Py_XDECREF" [a_value] (defaultCEnv "PyErr_SetHandledException" [a_value] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetExcInfo_L639_fn [a_type, a_value, a_traceback] h).exc = ((defaultCEnv "Py_XDECREF" [a_traceback] (defaultCEnv "Py_XDECREF" [a_type] (defaultCEnv "Py_XDECREF" [a_value] (defaultCEnv "PyErr_SetHandledException" [a_value] h).2).2).2).2).exc

theorem c_Python_errors_c_PyErr_SetExcInfo_L639_thm : c_Python_errors_c_PyErr_SetExcInfo_L639_spec := by unfold c_Python_errors_c_PyErr_SetExcInfo_L639_spec c_Python_errors_c_PyErr_SetExcInfo_L639_fn; c_wp

/-- Mirror of `Python/errors.c:717-730` (`_PyErr_ChainExceptions1Tstate`). -/
def c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn : CFunc :=
  { name := "_PyErr_ChainExceptions1Tstate"
    pyFile := "Python/errors.c"
    lineStart := 717
    lineEnd := 730
    params := ["tstate", "exc"]
    body := (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret .void) .nop) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.seq (.callAssign "exc2" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyException_SetContext" [(.var "exc2"), (.var "exc")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc2")])))) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))) }

def c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exc : CVal),
    (((evalBinOp .eq a_exc (.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn [a_tstate, a_exc] h = .void)) ∧
    (((evalBinOp .eq a_exc (.int 0))).truthy = false → ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn [a_tstate, a_exc] h).fields = ((defaultCEnv "_PyErr_SetRaisedException" [a_tstate, (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "PyException_SetContext" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1, a_exc] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn [a_tstate, a_exc] h).exc = ((defaultCEnv "_PyErr_SetRaisedException" [a_tstate, (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1] (defaultCEnv "PyException_SetContext" [(defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).1, a_exc] (defaultCEnv "_PyErr_GetRaisedException" [a_tstate] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).2).2).exc)) ∧
    (((evalBinOp .eq a_exc (.int 0))).truthy = false → ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn [a_tstate, a_exc] h).fields = ((defaultCEnv "_PyErr_SetRaisedException" [a_tstate, a_exc] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn [a_tstate, a_exc] h).exc = ((defaultCEnv "_PyErr_SetRaisedException" [a_tstate, a_exc] (defaultCEnv "_PyErr_Occurred" [a_tstate] h).2).2).exc))

theorem c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_thm : c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_spec := by unfold c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_spec c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_fn; c_wp

/-- Mirror of `Python/errors.c:733-737` (`_PyErr_ChainExceptions1`). -/
def c_Python_errors_c__PyErr_ChainExceptions1_L733_fn : CFunc :=
  { name := "_PyErr_ChainExceptions1"
    pyFile := "Python/errors.c"
    lineStart := 733
    lineEnd := 737
    params := ["exc"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_ChainExceptions1Tstate" [(.var "tstate"), (.var "exc")]))) }

def c_Python_errors_c__PyErr_ChainExceptions1_L733_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1_L733_fn [a_exc] h).fields = ((defaultCEnv "_PyErr_ChainExceptions1Tstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions1_L733_fn [a_exc] h).exc = ((defaultCEnv "_PyErr_ChainExceptions1Tstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c__PyErr_ChainExceptions1_L733_thm : c_Python_errors_c__PyErr_ChainExceptions1_L733_spec := by unfold c_Python_errors_c__PyErr_ChainExceptions1_L733_spec c_Python_errors_c__PyErr_ChainExceptions1_L733_fn; c_wp

/-- Mirror of `Python/errors.c:780-788` (`_PyErr_FormatFromCauseTstate`). -/
def c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_fn : CFunc :=
  { name := "_PyErr_FormatFromCauseTstate"
    pyFile := "Python/errors.c"
    lineStart := 780
    lineEnd := 788
    params := ["tstate", "exception", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.exprStmt (.call "_PyErr_FormatVFromCause" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")])) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.int 0))))) }

def c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_format : CVal),
    callCFuncRet c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_fn [a_tstate, a_exception, a_format] h = (.int 0)

theorem c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_thm : c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_spec := by unfold c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_spec c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_fn; c_wp

/-- Mirror of `Python/errors.c:791-799` (`_PyErr_FormatFromCause`). -/
def c_Python_errors_c__PyErr_FormatFromCause_L791_fn : CFunc :=
  { name := "_PyErr_FormatFromCause"
    pyFile := "Python/errors.c"
    lineStart := 791
    lineEnd := 799
    params := ["exception", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.exprStmt (.call "_PyErr_FormatVFromCause" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")])) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.int 0)))))) }

def c_Python_errors_c__PyErr_FormatFromCause_L791_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_format : CVal),
    callCFuncRet c_Python_errors_c__PyErr_FormatFromCause_L791_fn [a_exception, a_format] h = (.int 0)

theorem c_Python_errors_c__PyErr_FormatFromCause_L791_thm : c_Python_errors_c__PyErr_FormatFromCause_L791_spec := by unfold c_Python_errors_c__PyErr_FormatFromCause_L791_spec c_Python_errors_c__PyErr_FormatFromCause_L791_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-errors-c-PyErr-SetNone-L285"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetNone"]
    statement := "PyErr_SetNone satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:285-289"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetNone_L285_spec
    thm := some ``c_Python_errors_c_PyErr_SetNone_L285_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetString-L293"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetString"]
    statement := "_PyErr_SetString satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:293-301"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetString_L293_spec
    thm := some ``c_Python_errors_c__PyErr_SetString_L293_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetString-L304"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetString"]
    statement := "PyErr_SetString satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:304-308"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetString_L304_spec
    thm := some ``c_Python_errors_c_PyErr_SetString_L304_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetLocaleString-L311"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetLocaleString"]
    statement := "_PyErr_SetLocaleString satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:311-318"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetLocaleString_L311_spec
    thm := some ``c_Python_errors_c__PyErr_SetLocaleString_L311_thm },
  { id := "c-wp-Python-errors-c-PyErr-Occurred-L321"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_Occurred"]
    statement := "PyErr_Occurred satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:321-328"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_Occurred_L321_spec
    thm := some ``c_Python_errors_c_PyErr_Occurred_L321_thm },
  { id := "c-wp-Python-errors-c-PyErr-ExceptionMatches-L374"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ExceptionMatches"]
    statement := "_PyErr_ExceptionMatches satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:374-377"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ExceptionMatches_L374_spec
    thm := some ``c_Python_errors_c__PyErr_ExceptionMatches_L374_thm },
  { id := "c-wp-Python-errors-c-PyErr-ExceptionMatches-L381"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_ExceptionMatches"]
    statement := "PyErr_ExceptionMatches satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:381-385"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_ExceptionMatches_L381_spec
    thm := some ``c_Python_errors_c_PyErr_ExceptionMatches_L381_thm },
  { id := "c-wp-Python-errors-c-PyErr-NormalizeException-L502"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_NormalizeException"]
    statement := "PyErr_NormalizeException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:502-506"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_NormalizeException_L502_spec
    thm := some ``c_Python_errors_c_PyErr_NormalizeException_L502_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetRaisedException-L510"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_GetRaisedException"]
    statement := "_PyErr_GetRaisedException satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Python/errors.c:510-514"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_GetRaisedException_L510_spec
    thm := some ``c_Python_errors_c__PyErr_GetRaisedException_L510_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetRaisedException-L517"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_GetRaisedException"]
    statement := "PyErr_GetRaisedException satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:517-521"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_GetRaisedException_L517_spec
    thm := some ``c_Python_errors_c_PyErr_GetRaisedException_L517_thm },
  { id := "c-wp-Python-errors-c-PyErr-Fetch-L524"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_Fetch"]
    statement := "_PyErr_Fetch satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:524-537"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_Fetch_L524_spec
    thm := some ``c_Python_errors_c__PyErr_Fetch_L524_thm },
  { id := "c-wp-Python-errors-c-PyErr-Fetch-L541"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_Fetch"]
    statement := "PyErr_Fetch satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:541-545"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_Fetch_L541_spec
    thm := some ``c_Python_errors_c_PyErr_Fetch_L541_thm },
  { id := "c-wp-Python-errors-c-PyErr-Clear-L549"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_Clear"]
    statement := "_PyErr_Clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:549-552"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_Clear_L549_spec
    thm := some ``c_Python_errors_c__PyErr_Clear_L549_thm },
  { id := "c-wp-Python-errors-c-PyErr-Clear-L556"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_Clear"]
    statement := "PyErr_Clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:556-560"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_Clear_L556_spec
    thm := some ``c_Python_errors_c_PyErr_Clear_L556_thm },
  { id := "c-wp-Python-errors-c-get-exc-type-L563"
    pyFile := "Python/errors.c"
    pyFns := ["get_exc_type"]
    statement := "get_exc_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:563-574"
    status := .proven
    prop := ``c_Python_errors_c_get_exc_type_L563_spec
    thm := some ``c_Python_errors_c_get_exc_type_L563_thm },
  { id := "c-wp-Python-errors-c-get-exc-traceback-L577"
    pyFile := "Python/errors.c"
    pyFns := ["get_exc_traceback"]
    statement := "get_exc_traceback satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:577-587"
    status := .proven
    prop := ``c_Python_errors_c_get_exc_traceback_L577_spec
    thm := some ``c_Python_errors_c_get_exc_traceback_L577_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-add-subelement-L2703"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_add_subelement"]
    statement := "treebuilder_add_subelement satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:2703-2718"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_add_subelement_L2703_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_add_subelement_L2703_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-append-event-L2721"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_append_event"]
    statement := "treebuilder_append_event satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:2721-2736"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_append_event_L2721_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_append_event_L2721_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-start-ns-L2966"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_start_ns"]
    statement := "treebuilder_handle_start_ns satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:2966-2984"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_start_ns_L2966_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-end-ns-L2987"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_end_ns"]
    statement := "treebuilder_handle_end_ns satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:2987-2996"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_end_ns_L2987_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-data-impl-L3010"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_data_impl"]
    statement := "_elementtree_TreeBuilder_data_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3010-3014"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_data_impl_L3010_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-end-impl-L3025"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_end_impl"]
    statement := "_elementtree_TreeBuilder_end_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3025-3029"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_end_impl_L3025_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-comment-impl-L3040"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_comment_impl"]
    statement := "_elementtree_TreeBuilder_comment_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3040-3045"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_comment_impl_L3040_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-pi-impl-L3057"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_pi_impl"]
    statement := "_elementtree_TreeBuilder_pi_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3057-3062"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_pi_impl_L3057_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-done-L3065"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_done"]
    statement := "treebuilder_done satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:3065-3077"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_done_L3065_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_done_L3065_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-close-impl-L3085"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_close_impl"]
    statement := "_elementtree_TreeBuilder_close_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3085-3089"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_close_impl_L3085_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-start-impl-L3101"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder_start_impl"]
    statement := "_elementtree_TreeBuilder_start_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:3101-3106"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder_start_impl_L3101_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetHandledException-L612"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_GetHandledException"]
    statement := "PyErr_GetHandledException satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:612-616"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_GetHandledException_L612_spec
    thm := some ``c_Python_errors_c_PyErr_GetHandledException_L612_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetHandledException-L625"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetHandledException"]
    statement := "PyErr_SetHandledException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:625-629"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetHandledException_L625_spec
    thm := some ``c_Python_errors_c_PyErr_SetHandledException_L625_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetExcInfo-L632"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_GetExcInfo"]
    statement := "PyErr_GetExcInfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:632-636"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_GetExcInfo_L632_spec
    thm := some ``c_Python_errors_c_PyErr_GetExcInfo_L632_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetExcInfo-L639"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetExcInfo"]
    statement := "PyErr_SetExcInfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:639-646"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetExcInfo_L639_spec
    thm := some ``c_Python_errors_c_PyErr_SetExcInfo_L639_thm },
  { id := "c-wp-Python-errors-c-PyErr-ChainExceptions1Tstate-L717"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ChainExceptions1Tstate"]
    statement := "_PyErr_ChainExceptions1Tstate satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:717-730"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_spec
    thm := some ``c_Python_errors_c__PyErr_ChainExceptions1Tstate_L717_thm },
  { id := "c-wp-Python-errors-c-PyErr-ChainExceptions1-L733"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ChainExceptions1"]
    statement := "_PyErr_ChainExceptions1 satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:733-737"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ChainExceptions1_L733_spec
    thm := some ``c_Python_errors_c__PyErr_ChainExceptions1_L733_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatFromCauseTstate-L780"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FormatFromCauseTstate"]
    statement := "_PyErr_FormatFromCauseTstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:780-788"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_spec
    thm := some ``c_Python_errors_c__PyErr_FormatFromCauseTstate_L780_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatFromCause-L791"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FormatFromCause"]
    statement := "_PyErr_FormatFromCause satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:791-799"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FormatFromCause_L791_spec
    thm := some ``c_Python_errors_c__PyErr_FormatFromCause_L791_thm }
]

end PyLean.CWP.CWave12f
