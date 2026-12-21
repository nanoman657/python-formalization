import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave13d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/instrumentation.c:2738-2745` (`_PyMonitoring_FirePyReturnEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_fn : CFunc :=
  { name := "_PyMonitoring_FirePyReturnEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2738
    lineEnd := 2745
    params := ["state", "codelike", "offset", "retval"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "retval")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 2)])))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_retval : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_fn [(.ptr o_state), a_codelike, a_offset, a_retval] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_retval]), (.int 3), (.int 2)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_thm : c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_spec c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2748-2755` (`_PyMonitoring_FirePyYieldEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_fn : CFunc :=
  { name := "_PyMonitoring_FirePyYieldEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2748
    lineEnd := 2755
    params := ["state", "codelike", "offset", "retval"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "retval")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 3)])))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_retval : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_fn [(.ptr o_state), a_codelike, a_offset, a_retval] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_retval]), (.int 3), (.int 3)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_thm : c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_spec c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2758-2765` (`_PyMonitoring_FireCallEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_fn : CFunc :=
  { name := "_PyMonitoring_FireCallEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2758
    lineEnd := 2765
    params := ["state", "codelike", "offset", "callable", "arg0"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "callable")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 4), (.int 4)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_callable : CVal) (a_arg0 : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_fn [(.ptr o_state), a_codelike, a_offset, a_callable, a_arg0] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_callable]), (.int 4), (.int 4)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_thm : c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_spec c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2768-2781` (`_PyMonitoring_FireLineEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_fn : CFunc :=
  { name := "_PyMonitoring_FireLineEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2768
    lineEnd := 2781
    params := ["state", "codelike", "offset", "lineno"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.callAssign "lno" "PyLong_FromLong" [(.var "lineno")]) (.seq (.ifElse (.binop .eq (.var "lno") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.var "lno")])) (.seq (.callAssign "res" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 2), (.int 5)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "lno")])) (.ret (.var "res")))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_lineno : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_lineno] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_fn [(.ptr o_state), a_codelike, a_offset, a_lineno] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_lineno] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_fn [(.ptr o_state), a_codelike, a_offset, a_lineno] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (defaultCEnv "PyLong_FromLong" [a_lineno] h).1]), (.int 2), (.int 5)] (defaultCEnv "PyLong_FromLong" [a_lineno] h).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_thm : c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_spec c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2784-2791` (`_PyMonitoring_FireJumpEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_fn : CFunc :=
  { name := "_PyMonitoring_FireJumpEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2784
    lineEnd := 2791
    params := ["state", "codelike", "offset", "target_offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "target_offset")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 7)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_target_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_fn [(.ptr o_state), a_codelike, a_offset, a_target_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_target_offset]), (.int 3), (.int 7)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_thm : c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_spec c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2794-2801` (`_PyMonitoring_FireBranchEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_fn : CFunc :=
  { name := "_PyMonitoring_FireBranchEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2794
    lineEnd := 2801
    params := ["state", "codelike", "offset", "target_offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "target_offset")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 9)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_target_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_fn [(.ptr o_state), a_codelike, a_offset, a_target_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_target_offset]), (.int 3), (.int 9)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_thm : c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_spec c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2804-2811` (`_PyMonitoring_FireBranchRightEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_fn : CFunc :=
  { name := "_PyMonitoring_FireBranchRightEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2804
    lineEnd := 2811
    params := ["state", "codelike", "offset", "target_offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "target_offset")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 9)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_target_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_fn [(.ptr o_state), a_codelike, a_offset, a_target_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_target_offset]), (.int 3), (.int 9)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_thm : c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_spec c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2814-2821` (`_PyMonitoring_FireBranchLeftEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_fn : CFunc :=
  { name := "_PyMonitoring_FireBranchLeftEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2814
    lineEnd := 2821
    params := ["state", "codelike", "offset", "target_offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "target_offset")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 8)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_target_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_fn [(.ptr o_state), a_codelike, a_offset, a_target_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_target_offset]), (.int 3), (.int 8)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_thm : c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_spec c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2824-2831` (`_PyMonitoring_FireCReturnEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_fn : CFunc :=
  { name := "_PyMonitoring_FireCReturnEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2824
    lineEnd := 2831
    params := ["state", "codelike", "offset", "retval"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "retval")])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.int 16)])))) }

def c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (a_retval : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_fn [(.ptr o_state), a_codelike, a_offset, a_retval] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_retval]), (.int 3), (.int 16)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_thm : c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_spec c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2834-2843` (`exception_event_setup`). -/
def c_Python_instrumentation_c_exception_event_setup_L2834_fn : CFunc :=
  { name := "exception_event_setup"
    pyFile := "Python/instrumentation.c"
    lineStart := 2834
    lineEnd := 2843
    params := ["exc", "event"]
    body := (.seq (.exprStmt (.call "PyErr_GetRaisedException" [])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "exc")) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Firing event %d with no exception set"), (.var "event")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Python_instrumentation_c_exception_event_setup_L2834_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_event : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_exc) (.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_exception_event_setup_L2834_fn [a_exc, a_event] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_exception_event_setup_L2834_fn [a_exc, a_event] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_exc) (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_exception_event_setup_L2834_fn [a_exc, a_event] h = (.int 0)))

theorem c_Python_instrumentation_c_exception_event_setup_L2834_thm : c_Python_instrumentation_c_exception_event_setup_L2834_spec := by unfold c_Python_instrumentation_c_exception_event_setup_L2834_spec c_Python_instrumentation_c_exception_event_setup_L2834_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1263-1269` (`_Py_call_instrumentation_2args`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_fn : CFunc :=
  { name := "_Py_call_instrumentation_2args"
    pyFile := "Python/instrumentation.c"
    lineStart := 1263
    lineEnd := 1269
    params := ["tstate", "event", "frame", "instr", "arg0", "arg1"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "arg0")])) (.ret (.call "call_instrumentation_vector" [(.var "instr"), (.var "tstate"), (.var "event"), (.var "frame"), (.var "instr"), (.int 4), (.var "args")]))) }

def c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_event : CVal) (a_frame : CVal) (a_instr : CVal) (a_arg0 : CVal) (a_arg1 : CVal),
    callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_fn [a_tstate, a_event, a_frame, a_instr, a_arg0, a_arg1] h = (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, (.int 4), (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_arg0])] h).1

theorem c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_thm : c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_spec c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1316-1323` (`_Py_call_instrumentation_exc2`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_fn : CFunc :=
  { name := "_Py_call_instrumentation_exc2"
    pyFile := "Python/instrumentation.c"
    lineStart := 1316
    lineEnd := 1323
    params := ["tstate", "event", "frame", "instr", "arg0", "arg1"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "arg0")])) (.exprStmt (.call "call_instrumentation_vector_protected" [(.var "tstate"), (.var "event"), (.var "frame"), (.var "instr"), (.int 4), (.var "args")])))) }

def c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_event : CVal) (a_frame : CVal) (a_instr : CVal) (a_arg0 : CVal) (a_arg1 : CVal),
    (callCFuncHeap c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_fn [a_tstate, a_event, a_frame, a_instr, a_arg0, a_arg1] h).fields = ((defaultCEnv "call_instrumentation_vector_protected" [a_tstate, a_event, a_frame, a_instr, (.int 4), (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_arg0])] h).2).fields ∧
    (callCFuncHeap c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_fn [a_tstate, a_event, a_frame, a_instr, a_arg0, a_arg1] h).exc = ((defaultCEnv "call_instrumentation_vector_protected" [a_tstate, a_event, a_frame, a_instr, (.int 4), (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_arg0])] h).2).exc

theorem c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_thm : c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_spec c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1326-1333` (`_Py_Instrumentation_GetLine`). -/
def c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_fn : CFunc :=
  { name := "_Py_Instrumentation_GetLine"
    pyFile := "Python/instrumentation.c"
    lineStart := 1326
    lineEnd := 1333
    params := ["code", "line_data", "index"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "line_data") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "index") (.call "__cwp_Py_SIZE" [(.var "code")]))])) (.seq (.callAssign "line_delta" "get_line_delta" [(.var "line_data"), (.var "index")]) (.seq (.callAssign "line" "compute_line" [(.var "code"), (.var "line_delta")]) (.ret (.var "line")))))) }

def c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_line_data : CVal) (a_index : CVal),
    callCFuncRet c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_fn [(.ptr o_code), a_line_data, a_index] h = (defaultCEnv "compute_line" [(.ptr o_code), (defaultCEnv "get_line_delta" [a_line_data, a_index] h).1] (defaultCEnv "get_line_delta" [a_line_data, a_index] h).2).1

theorem c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_thm : c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_spec := by unfold c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_spec c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1951-1964` (`instrument_lock_held`). -/
def c_Python_instrumentation_c_instrument_lock_held_L1951_fn : CFunc :=
  { name := "instrument_lock_held"
    pyFile := "Python/instrumentation.c"
    lineStart := 1951
    lineEnd := 1964
    params := ["code", "interp"]
    body := (.seq (.ifElse (.call "is_version_up_to_date" [(.var "code"), (.var "interp")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.field (.var "interp") "ceval") "instrumentation_version") (.int 0)) (.call "instrumentation_cross_checks" [(.var "interp"), (.var "code")]))])) (.ret (.int 0))) .nop) (.ret (.call "force_instrument_lock_held" [(.var "code"), (.var "interp")]))) }

def c_Python_instrumentation_c_instrument_lock_held_L1951_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_interp : Nat),
    (((defaultCEnv "is_version_up_to_date" [a_code, (.ptr o_interp)] h).1).truthy = true → (callCFuncRet c_Python_instrumentation_c_instrument_lock_held_L1951_fn [a_code, (.ptr o_interp)] h = (.int 0))) ∧
    (((defaultCEnv "is_version_up_to_date" [a_code, (.ptr o_interp)] h).1).truthy = false → (callCFuncRet c_Python_instrumentation_c_instrument_lock_held_L1951_fn [a_code, (.ptr o_interp)] h = (defaultCEnv "force_instrument_lock_held" [a_code, (.ptr o_interp)] (defaultCEnv "is_version_up_to_date" [a_code, (.ptr o_interp)] h).2).1))

theorem c_Python_instrumentation_c_instrument_lock_held_L1951_thm : c_Python_instrumentation_c_instrument_lock_held_L1951_spec := by unfold c_Python_instrumentation_c_instrument_lock_held_L1951_spec c_Python_instrumentation_c_instrument_lock_held_L1951_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1967-1974` (`_Py_Instrument`). -/
def c_Python_instrumentation_c__Py_Instrument_L1967_fn : CFunc :=
  { name := "_Py_Instrument"
    pyFile := "Python/instrumentation.c"
    lineStart := 1967
    lineEnd := 1974
    params := ["code", "interp"]
    body := (.seq (.callAssign "res" "instrument_lock_held" [(.var "code"), (.var "interp")]) (.ret (.var "res"))) }

def c_Python_instrumentation_c__Py_Instrument_L1967_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_interp : CVal),
    callCFuncRet c_Python_instrumentation_c__Py_Instrument_L1967_fn [a_code, a_interp] h = (defaultCEnv "instrument_lock_held" [a_code, a_interp] h).1

theorem c_Python_instrumentation_c__Py_Instrument_L1967_thm : c_Python_instrumentation_c__Py_Instrument_L1967_spec := by unfold c_Python_instrumentation_c__Py_Instrument_L1967_spec c_Python_instrumentation_c__Py_Instrument_L1967_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2109-2123` (`_PyMonitoring_GetLocalEvents`). -/
def c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_fn : CFunc :=
  { name := "_PyMonitoring_GetLocalEvents"
    pyFile := "Python/instrumentation.c"
    lineStart := 2109
    lineEnd := 2123
    params := ["code", "tool_id", "events"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "tool_id")) (.binop .lt (.var "tool_id") (.int 8)))])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "check_tool" [(.var "interp"), (.var "tool_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "code") "_co_monitoring") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.seq (.assignLocal "local" (.unop .addr (.field (.field (.var "code") "_co_monitoring") "local_monitors"))) (.seq (.exprStmt (.call "get_local_events" [(.var "local"), (.var "tool_id")])) (.ret (.int 0)))))))) }

def c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_tool_id : CVal) (a_events : CVal),
    (((defaultCEnv "check_tool" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_fn [(.ptr o_code), a_tool_id, a_events] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "check_tool" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = false → ((evalBinOp .eq ((defaultCEnv "check_tool" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2.fields o_code "_co_monitoring") (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_fn [(.ptr o_code), a_tool_id, a_events] h = (.int 0))) ∧
    (((defaultCEnv "check_tool" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = false → ((evalBinOp .eq ((defaultCEnv "check_tool" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2.fields o_code "_co_monitoring") (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_fn [(.ptr o_code), a_tool_id, a_events] h = (.int 0)))

theorem c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_thm : c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_spec := by unfold c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_spec c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2175-2182` (`check_valid_tool`). -/
def c_Python_instrumentation_c_check_valid_tool_L2175_fn : CFunc :=
  { name := "check_valid_tool"
    pyFile := "Python/instrumentation.c"
    lineStart := 2175
    lineEnd := 2182
    params := ["tool_id"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "tool_id") (.int 0)) (.binop .ge (.var "tool_id") (.int 6))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid tool %d (must be between 0 and 5)"), (.var "tool_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Python_instrumentation_c_check_valid_tool_L2175_spec : Prop :=
  ∀ (h : CHeap) (a_tool_id : CVal),
    (((evalBinOp .or (evalBinOp .lt a_tool_id (.int 0)) (evalBinOp .ge a_tool_id (.int 6)))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_check_valid_tool_L2175_fn [a_tool_id] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_check_valid_tool_L2175_fn [a_tool_id] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_tool_id (.int 0)) (evalBinOp .ge a_tool_id (.int 6)))).truthy = false → (callCFuncRet c_Python_instrumentation_c_check_valid_tool_L2175_fn [a_tool_id] h = (.int 0)))

theorem c_Python_instrumentation_c_check_valid_tool_L2175_thm : c_Python_instrumentation_c_check_valid_tool_L2175_spec := by unfold c_Python_instrumentation_c_check_valid_tool_L2175_spec c_Python_instrumentation_c_check_valid_tool_L2175_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2342-2351` (`monitoring_get_events_impl`). -/
def c_Python_instrumentation_c_monitoring_get_events_impl_L2342_fn : CFunc :=
  { name := "monitoring_get_events_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2342
    lineEnd := 2351
    params := ["module", "tool_id"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "m" (.unop .addr (.field (.call "_PyInterpreterState_GET" []) "monitors"))) (.seq (.callAssign "event_set" "get_events" [(.var "m"), (.var "tool_id")]) (.ret (.var "event_set"))))) }

def c_Python_instrumentation_c_monitoring_get_events_impl_L2342_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_tool_id : CVal),
    (((defaultCEnv "check_valid_tool" [a_tool_id] h).1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_get_events_impl_L2342_fn [a_module, a_tool_id] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "check_valid_tool" [a_tool_id] h).1).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_get_events_impl_L2342_fn [a_module, a_tool_id] h = (defaultCEnv "get_events" [(evalUnOp .addr (match (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [a_tool_id] h).2).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [a_tool_id] h).2).2.fields o "monitors" | v => CVal.opaque "field:monitors" [v])), a_tool_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "check_valid_tool" [a_tool_id] h).2).2).1))

theorem c_Python_instrumentation_c_monitoring_get_events_impl_L2342_thm : c_Python_instrumentation_c_monitoring_get_events_impl_L2342_spec := by unfold c_Python_instrumentation_c_monitoring_get_events_impl_L2342_spec c_Python_instrumentation_c_monitoring_get_events_impl_L2342_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2516-2525` (`add_power2_constant`). -/
def c_Python_instrumentation_c_add_power2_constant_L2516_fn : CFunc :=
  { name := "add_power2_constant"
    pyFile := "Python/instrumentation.c"
    lineStart := 2516
    lineEnd := 2525
    params := ["obj", "name", "i"]
    body := (.seq (.callAssign "val" "PyLong_FromLong" [(.binop .shl (.int 1) (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "val") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "obj"), (.var "name"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "val")])) (.ret (.var "err")))))) }

def c_Python_instrumentation_c_add_power2_constant_L2516_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_i : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [(evalBinOp .shl (.int 1) a_i)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_add_power2_constant_L2516_fn [a_obj, a_name, a_i] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [(evalBinOp .shl (.int 1) a_i)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_add_power2_constant_L2516_fn [a_obj, a_name, a_i] h = (defaultCEnv "PyObject_SetAttrString" [a_obj, a_name, (defaultCEnv "PyLong_FromLong" [(evalBinOp .shl (.int 1) a_i)] h).1] (defaultCEnv "PyLong_FromLong" [(evalBinOp .shl (.int 1) a_i)] h).2).1))

theorem c_Python_instrumentation_c_add_power2_constant_L2516_thm : c_Python_instrumentation_c_add_power2_constant_L2516_spec := by unfold c_Python_instrumentation_c_add_power2_constant_L2516_spec c_Python_instrumentation_c_add_power2_constant_L2516_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2712-2715` (`PyMonitoring_ExitScope`). -/
def c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_fn : CFunc :=
  { name := "PyMonitoring_ExitScope"
    pyFile := "Python/instrumentation.c"
    lineStart := 2712
    lineEnd := 2715
    params := []
    body := (.ret (.int 0)) }

def c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_fn [] h = (.int 0)

theorem c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_thm : c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_spec := by unfold c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_spec c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2859-2870` (`_PyMonitoring_FirePyThrowEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_fn : CFunc :=
  { name := "_PyMonitoring_FirePyThrowEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2859
    lineEnd := 2870
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 14)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 14)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 14)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 14)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 14)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 14)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 14)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_thm : c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_spec c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2873-2884` (`_PyMonitoring_FireRaiseEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_fn : CFunc :=
  { name := "_PyMonitoring_FireRaiseEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2873
    lineEnd := 2884
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 11)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 11)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 11)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 11)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 11)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 11)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 11)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_thm : c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_spec c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2887-2898` (`_PyMonitoring_FireCRaiseEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_fn : CFunc :=
  { name := "_PyMonitoring_FireCRaiseEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2887
    lineEnd := 2898
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 17)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 17)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 17)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 17)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 17)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 17)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 17)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_thm : c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_spec c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2901-2912` (`_PyMonitoring_FireReraiseEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_fn : CFunc :=
  { name := "_PyMonitoring_FireReraiseEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2901
    lineEnd := 2912
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 15)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 15)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 15)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 15)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 15)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 15)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 15)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_thm : c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_spec c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2915-2926` (`_PyMonitoring_FireExceptionHandledEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_fn : CFunc :=
  { name := "_PyMonitoring_FireExceptionHandledEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2915
    lineEnd := 2926
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 12)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 12)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 12)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 12)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 12)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 12)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 12)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_thm : c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_spec c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2929-2940` (`_PyMonitoring_FirePyUnwindEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_fn : CFunc :=
  { name := "_PyMonitoring_FirePyUnwindEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2929
    lineEnd := 2940
    params := ["state", "codelike", "offset"]
    body := (.seq (.assignLocal "event" (.int 13)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.ifElse (.binop .lt (.call "exception_event_setup" [(.unop .addr (.var "exc")), (.var "event")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "exc")])) (.seq (.callAssign "err" "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 3), (.var "event")]) (.ret (.call "exception_event_teardown" [(.var "err"), (.var "exc")]))))))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 13)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_fn [(.ptr o_state), a_codelike, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 13)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "exception_event_teardown" [(defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 13)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 13)] h).2).1, .null] (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0), .null]), (.int 3), (.int 13)] (defaultCEnv "exception_event_setup" [(evalUnOp .addr .null), (.int 13)] h).2).2).1))

theorem c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_thm : c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_spec c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2974-2979` (`dealloc_branch_handler`). -/
def c_Python_instrumentation_c_dealloc_branch_handler_L2974_fn : CFunc :=
  { name := "dealloc_branch_handler"
    pyFile := "Python/instrumentation.c"
    lineStart := 2974
    lineEnd := 2979
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "handler"))])) (.exprStmt (.call "PyObject_Free" [(.var "self")])))) }

def c_Python_instrumentation_c_dealloc_branch_handler_L2974_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (callCFuncHeap c_Python_instrumentation_c_dealloc_branch_handler_L2974_fn [(.ptr o_op)] h).fields = ((defaultCEnv "PyObject_Free" [(.ptr o_op)] h).2).fields ∧
    (callCFuncHeap c_Python_instrumentation_c_dealloc_branch_handler_L2974_fn [(.ptr o_op)] h).exc = ((defaultCEnv "PyObject_Free" [(.ptr o_op)] h).2).exc

theorem c_Python_instrumentation_c_dealloc_branch_handler_L2974_thm : c_Python_instrumentation_c_dealloc_branch_handler_L2974_spec := by unfold c_Python_instrumentation_c_dealloc_branch_handler_L2974_spec c_Python_instrumentation_c_dealloc_branch_handler_L2974_fn; c_wp

/-- Mirror of `Python/instrumentation.c:3214-3224` (`_PyInstrumentation_BranchesIterator`). -/
def c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_fn : CFunc :=
  { name := "_PyInstrumentation_BranchesIterator"
    pyFile := "Python/instrumentation.c"
    lineStart := 3214
    lineEnd := 3224
    params := ["code"]
    body := (.seq (.callAssign "bi" "PyType_GenericAlloc" [(.unop .addr (.var "_PyBranchesIterator")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "bi") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "bi") "bi_code" (.call "__cwp_Py_NewRef" [(.var "code")])) (.seq (.assignField (.var "bi") "bi_offset" (.int 0)) (.ret (.var "bi")))))) }

def c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat),
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_fn [(.ptr o_code)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_fn [(.ptr o_code)] h = (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr .null), (.int 0)] h).1))

theorem c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_thm : c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_spec := by unfold c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_spec c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyReturnEvent-L2738"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyReturnEvent"]
    statement := "_PyMonitoring_FirePyReturnEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2738-2745"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyReturnEvent_L2738_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyYieldEvent-L2748"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyYieldEvent"]
    statement := "_PyMonitoring_FirePyYieldEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2748-2755"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyYieldEvent_L2748_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireCallEvent-L2758"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireCallEvent"]
    statement := "_PyMonitoring_FireCallEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2758-2765"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireCallEvent_L2758_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireLineEvent-L2768"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireLineEvent"]
    statement := "_PyMonitoring_FireLineEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2768-2781"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireLineEvent_L2768_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireJumpEvent-L2784"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireJumpEvent"]
    statement := "_PyMonitoring_FireJumpEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2784-2791"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireJumpEvent_L2784_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireBranchEvent-L2794"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireBranchEvent"]
    statement := "_PyMonitoring_FireBranchEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2794-2801"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireBranchEvent_L2794_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireBranchRightEvent-L2804"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireBranchRightEvent"]
    statement := "_PyMonitoring_FireBranchRightEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2804-2811"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireBranchRightEvent_L2804_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireBranchLeftEvent-L2814"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireBranchLeftEvent"]
    statement := "_PyMonitoring_FireBranchLeftEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2814-2821"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireBranchLeftEvent_L2814_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireCReturnEvent-L2824"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireCReturnEvent"]
    statement := "_PyMonitoring_FireCReturnEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2824-2831"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireCReturnEvent_L2824_thm },
  { id := "c-wp-Python-instrumentation-c-exception-event-setup-L2834"
    pyFile := "Python/instrumentation.c"
    pyFns := ["exception_event_setup"]
    statement := "exception_event_setup satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2834-2843"
    status := .proven
    prop := ``c_Python_instrumentation_c_exception_event_setup_L2834_spec
    thm := some ``c_Python_instrumentation_c_exception_event_setup_L2834_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-2args-L1263"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation_2args"]
    statement := "_Py_call_instrumentation_2args satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1263-1269"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_2args_L1263_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-exc2-L1316"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation_exc2"]
    statement := "_Py_call_instrumentation_exc2 satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/instrumentation.c:1316-1323"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_exc2_L1316_thm },
  { id := "c-wp-Python-instrumentation-c-Py-Instrumentation-GetLine-L1326"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_Instrumentation_GetLine"]
    statement := "_Py_Instrumentation_GetLine satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1326-1333"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_spec
    thm := some ``c_Python_instrumentation_c__Py_Instrumentation_GetLine_L1326_thm },
  { id := "c-wp-Python-instrumentation-c-instrument-lock-held-L1951"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrument_lock_held"]
    statement := "instrument_lock_held satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:1951-1964"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrument_lock_held_L1951_spec
    thm := some ``c_Python_instrumentation_c_instrument_lock_held_L1951_thm },
  { id := "c-wp-Python-instrumentation-c-Py-Instrument-L1967"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_Instrument"]
    statement := "_Py_Instrument satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1967-1974"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_Instrument_L1967_spec
    thm := some ``c_Python_instrumentation_c__Py_Instrument_L1967_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-GetLocalEvents-L2109"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_GetLocalEvents"]
    statement := "_PyMonitoring_GetLocalEvents satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/instrumentation.c:2109-2123"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_GetLocalEvents_L2109_thm },
  { id := "c-wp-Python-instrumentation-c-check-valid-tool-L2175"
    pyFile := "Python/instrumentation.c"
    pyFns := ["check_valid_tool"]
    statement := "check_valid_tool satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2175-2182"
    status := .proven
    prop := ``c_Python_instrumentation_c_check_valid_tool_L2175_spec
    thm := some ``c_Python_instrumentation_c_check_valid_tool_L2175_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-get-events-impl-L2342"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_get_events_impl"]
    statement := "monitoring_get_events_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2342-2351"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_get_events_impl_L2342_spec
    thm := some ``c_Python_instrumentation_c_monitoring_get_events_impl_L2342_thm },
  { id := "c-wp-Python-instrumentation-c-add-power2-constant-L2516"
    pyFile := "Python/instrumentation.c"
    pyFns := ["add_power2_constant"]
    statement := "add_power2_constant satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2516-2525"
    status := .proven
    prop := ``c_Python_instrumentation_c_add_power2_constant_L2516_spec
    thm := some ``c_Python_instrumentation_c_add_power2_constant_L2516_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-ExitScope-L2712"
    pyFile := "Python/instrumentation.c"
    pyFns := ["PyMonitoring_ExitScope"]
    statement := "PyMonitoring_ExitScope satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2712-2715"
    status := .proven
    prop := ``c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_spec
    thm := some ``c_Python_instrumentation_c_PyMonitoring_ExitScope_L2712_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyThrowEvent-L2859"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyThrowEvent"]
    statement := "_PyMonitoring_FirePyThrowEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2859-2870"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyThrowEvent_L2859_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireRaiseEvent-L2873"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireRaiseEvent"]
    statement := "_PyMonitoring_FireRaiseEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2873-2884"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireRaiseEvent_L2873_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireCRaiseEvent-L2887"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireCRaiseEvent"]
    statement := "_PyMonitoring_FireCRaiseEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2887-2898"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireCRaiseEvent_L2887_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireReraiseEvent-L2901"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireReraiseEvent"]
    statement := "_PyMonitoring_FireReraiseEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2901-2912"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireReraiseEvent_L2901_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FireExceptionHandledEvent-L2915"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FireExceptionHandledEvent"]
    statement := "_PyMonitoring_FireExceptionHandledEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2915-2926"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FireExceptionHandledEvent_L2915_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyUnwindEvent-L2929"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyUnwindEvent"]
    statement := "_PyMonitoring_FirePyUnwindEvent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:2929-2940"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyUnwindEvent_L2929_thm },
  { id := "c-wp-Python-instrumentation-c-dealloc-branch-handler-L2974"
    pyFile := "Python/instrumentation.c"
    pyFns := ["dealloc_branch_handler"]
    statement := "dealloc_branch_handler satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/instrumentation.c:2974-2979"
    status := .proven
    prop := ``c_Python_instrumentation_c_dealloc_branch_handler_L2974_spec
    thm := some ``c_Python_instrumentation_c_dealloc_branch_handler_L2974_thm },
  { id := "c-wp-Python-instrumentation-c-PyInstrumentation-BranchesIterator-L3214"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyInstrumentation_BranchesIterator"]
    statement := "_PyInstrumentation_BranchesIterator satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:3214-3224"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_spec
    thm := some ``c_Python_instrumentation_c__PyInstrumentation_BranchesIterator_L3214_thm }
]

end PyLean.CWP.CWave13d
