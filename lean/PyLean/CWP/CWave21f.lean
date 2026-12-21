import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/unicodedata.c:1827-1841` (`update_incb_state`). -/
def c_Modules_unicodedata_c_update_incb_state_L1827_fn : CFunc :=
  { name := "update_incb_state"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1827
    lineEnd := 1841
    params := ["state", "incb"]
    body := (.seq (.ifElse (.binop .eq (.var "incb") (.int 2)) (.ret (.ite (.binop .eq (.var "state") (.int 2)) (.int 3) (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "state") (.int 0)) (.seq (.ifElse (.binop .eq (.var "incb") (.int 3)) (.ret (.ite (.binop .eq (.var "state") (.int 2)) (.int 2) (.int 1))) .nop) (.ifElse (.binop .eq (.var "incb") (.int 1)) (.ret (.int 2)) .nop)) .nop) (.ret (.int 0)))) }

def c_Modules_unicodedata_c_update_incb_state_L1827_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_incb : CVal),
    (((evalBinOp .eq a_incb (CVal.int 2))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_incb_state_L1827_fn [a_state, a_incb] h = (if ((evalBinOp .eq a_state (CVal.int 2))).truthy then ((CVal.int 3), h) else ((CVal.int 1), h)).1)) ∧
    (((evalBinOp .eq a_incb (CVal.int 2))).truthy = false → ((evalBinOp .ne a_state (CVal.int 0))).truthy = true → ((evalBinOp .eq a_incb (CVal.int 3))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_incb_state_L1827_fn [a_state, a_incb] h = (if ((evalBinOp .eq a_state (CVal.int 2))).truthy then ((CVal.int 2), h) else ((CVal.int 1), h)).1)) ∧
    (((evalBinOp .eq a_incb (CVal.int 2))).truthy = false → ((evalBinOp .ne a_state (CVal.int 0))).truthy = true → ((evalBinOp .eq a_incb (CVal.int 3))).truthy = false → ((evalBinOp .eq a_incb (CVal.int 1))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_update_incb_state_L1827_fn [a_state, a_incb] h = (CVal.int 2))) ∧
    (((evalBinOp .eq a_incb (CVal.int 2))).truthy = false → ((evalBinOp .ne a_state (CVal.int 0))).truthy = true → ((evalBinOp .eq a_incb (CVal.int 3))).truthy = false → ((evalBinOp .eq a_incb (CVal.int 1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_update_incb_state_L1827_fn [a_state, a_incb] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_incb (CVal.int 2))).truthy = false → ((evalBinOp .ne a_state (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_update_incb_state_L1827_fn [a_state, a_incb] h = (CVal.int 0)))

theorem c_Modules_unicodedata_c_update_incb_state_L1827_thm : c_Modules_unicodedata_c_update_incb_state_L1827_spec := by unfold c_Modules_unicodedata_c_update_incb_state_L1827_spec c_Modules_unicodedata_c_update_incb_state_L1827_fn; c_wp_ext

/-- Mirror of `Python/bltinmodule.c:2024-2042` (`builtin_locals_impl`). -/
def c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn : CFunc :=
  { name := "builtin_locals_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2024
    lineEnd := 2042
    params := ["module"]
    body := (.seq (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.seq (.callAssign "locals" "_PyEval_GetFrameLocals" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .ne (.var "locals") (.int 0)) (.call "PyErr_Occurred" []))])) (.ret (.var "locals")))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "locals" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "locals") (.int 0)) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "locals")])))))) }

def c_Python_bltinmodule_c_builtin_locals_impl_L2024_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyEval_GetFrame" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn [a_module] h = (defaultCEnv "_PyEval_GetFrameLocals" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyEval_GetFrame" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).2).1).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn [a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_PyEval_GetFrame" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).2).1).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn [a_module] h = (CVal.opaque "Py_None" []))) ∧
    (((evalBinOp .ne (defaultCEnv "_PyEval_GetFrame" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn [a_module] h = (defaultCEnv "__cwp_Py_NewRef" [(defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).1] (defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyEval_GetFrame" [] h).2).2).2).1))

theorem c_Python_bltinmodule_c_builtin_locals_impl_L2024_thm : c_Python_bltinmodule_c_builtin_locals_impl_L2024_spec := by unfold c_Python_bltinmodule_c_builtin_locals_impl_L2024_spec c_Python_bltinmodule_c_builtin_locals_impl_L2024_fn; c_wp_ext

/-- Mirror of `Python/bltinmodule.c:2838-2848` (`cs_add`). -/
def c_Python_bltinmodule_c_cs_add_L2838_fn : CFunc :=
  { name := "cs_add"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2838
    lineEnd := 2848
    params := ["total", "x"]
    body := (.seq (.assignLocal "t" (.binop .add (.field (.var "total") "hi") (.var "x"))) (.seq (.ifElse (.binop .ge (.call "fabs" [(.field (.var "total") "hi")]) (.call "fabs" [(.var "x")])) (.assignField (.var "total") "lo" (.binop .add (.field (.var "total") "lo") (.binop .add (.binop .sub (.field (.var "total") "hi") (.var "t")) (.var "x")))) (.assignField (.var "total") "lo" (.binop .add (.field (.var "total") "lo") (.binop .add (.binop .sub (.var "x") (.var "t")) (.field (.var "total") "hi"))))) (.ret (.opaque "compound_lit" [])))) }

def c_Python_bltinmodule_c_cs_add_L2838_spec : Prop :=
  ∀ (h : CHeap) (o_total : Nat) (a_x : CVal),
    (((evalBinOp .ge (defaultCEnv "fabs" [(h.fields o_total "hi")] h).1 (defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).1)).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h).fields o_total "lo" = (evalBinOp .add ((defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).2.fields o_total "lo") (evalBinOp .add (evalBinOp .sub ((defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).2.fields o_total "hi") (evalBinOp .add (h.fields o_total "hi") a_x)) a_x)) ∧ (∀ f' : String, f' ≠ "lo" → (callCFuncHeap c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h).fields o_total f' = h.fields o_total f') ∧ callCFuncRet c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .ge (defaultCEnv "fabs" [(h.fields o_total "hi")] h).1 (defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).1)).truthy = false → ((callCFuncHeap c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h).fields o_total "lo" = (evalBinOp .add ((defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).2.fields o_total "lo") (evalBinOp .add (evalBinOp .sub a_x (evalBinOp .add (h.fields o_total "hi") a_x)) ((defaultCEnv "fabs" [a_x] (defaultCEnv "fabs" [(h.fields o_total "hi")] h).2).2.fields o_total "hi"))) ∧ (∀ f' : String, f' ≠ "lo" → (callCFuncHeap c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h).fields o_total f' = h.fields o_total f') ∧ callCFuncRet c_Python_bltinmodule_c_cs_add_L2838_fn [(CVal.ptr o_total), a_x] h = (CVal.opaque "compound_lit" [])))

theorem c_Python_bltinmodule_c_cs_add_L2838_thm : c_Python_bltinmodule_c_cs_add_L2838_spec := by unfold c_Python_bltinmodule_c_cs_add_L2838_spec c_Python_bltinmodule_c_cs_add_L2838_fn; c_wp_ext

/-- Mirror of `Python/context.c:143-151` (`context_event_name`). -/
def c_Python_context_c_context_event_name_L143_fn : CFunc :=
  { name := "context_event_name"
    pyFile := "Python/context.c"
    lineStart := 143
    lineEnd := 151
    params := ["event"]
    body := (.seq (.switch (.var "event") [(1, (.ret (.str "Py_CONTEXT_SWITCHED")))] (.ret (.str "?"))) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_context_c_context_event_name_L143_spec : Prop :=
  ∀ (h : CHeap) (i_event : Int),
    (i_event = 1 → (callCFuncRet c_Python_context_c_context_event_name_L143_fn [(CVal.int i_event)] h = (CVal.str "Py_CONTEXT_SWITCHED"))) ∧
    ((i_event == 1) = false → (callCFuncRet c_Python_context_c_context_event_name_L143_fn [(CVal.int i_event)] h = (CVal.str "?")))

theorem c_Python_context_c_context_event_name_L143_thm : c_Python_context_c_context_event_name_L143_spec := by unfold c_Python_context_c_context_event_name_L143_spec c_Python_context_c_context_event_name_L143_fn; c_wp_ext

/-- Mirror of `Python/gc.c:1794-1809` (`PyGC_Collect`). -/
def c_Python_gc_c_PyGC_Collect_L1794_fn : CFunc :=
  { name := "PyGC_Collect"
    pyFile := "Python/gc.c"
    lineStart := 1794
    lineEnd := 1809
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "gcstate" (.unop .addr (.field (.field (.var "tstate") "interp") "gc"))) (.seq (.ifElse (.unop .not (.field (.var "gcstate") "enabled")) (.ret (.int 0)) .nop) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "n" "gc_collect_main" [(.var "tstate"), (.binop .sub (.int 3) (.int 1)), (.int 2)]) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.ret (.var "n")))))))) }

def c_Python_gc_c_PyGC_Collect_L1794_spec : Prop :=
  ∀ (h : CHeap),
    (((evalUnOp .not (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "gc")) "enabled"))).truthy = true → (callCFuncRet c_Python_gc_c_PyGC_Collect_L1794_fn [] h = (CVal.int 0))) ∧
    (((evalUnOp .not (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (evalUnOp .addr (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "gc")) "enabled"))).truthy = false → (callCFuncRet c_Python_gc_c_PyGC_Collect_L1794_fn [] h = (defaultCEnv "gc_collect_main" [(defaultCEnv "_PyThreadState_GET" [] h).1, (evalBinOp .sub (CVal.int 3) (CVal.int 1)), (CVal.int 2)] (defaultCEnv "_PyErr_GetRaisedException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1))

theorem c_Python_gc_c_PyGC_Collect_L1794_thm : c_Python_gc_c_PyGC_Collect_L1794_spec := by unfold c_Python_gc_c_PyGC_Collect_L1794_spec c_Python_gc_c_PyGC_Collect_L1794_fn; c_wp_ext

/-- Mirror of `Python/gc.c:2002-2009` (`_Py_RunGC`). -/
def c_Python_gc_c__Py_RunGC_L2002_fn : CFunc :=
  { name := "_Py_RunGC"
    pyFile := "Python/gc.c"
    lineStart := 2002
    lineEnd := 2009
    params := ["tstate"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.ifElse (.unop .not (.field (.var "gcstate") "enabled")) (.ret .void) .nop) (.exprStmt (.call "gc_collect_main" [(.var "tstate"), (.unop .neg (.int 1)), (.int 0)])))) }

def c_Python_gc_c__Py_RunGC_L2002_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalUnOp .not (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "enabled"))).truthy = true → (callCFuncRet c_Python_gc_c__Py_RunGC_L2002_fn [a_tstate] h = CVal.void)) ∧
    (((evalUnOp .not (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "enabled"))).truthy = false → ((callCFuncHeap c_Python_gc_c__Py_RunGC_L2002_fn [a_tstate] h).fields = ((defaultCEnv "gc_collect_main" [a_tstate, (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] (defaultCEnv "get_gc_state" [] h).2).2).fields ∧ (callCFuncHeap c_Python_gc_c__Py_RunGC_L2002_fn [a_tstate] h).exc = ((defaultCEnv "gc_collect_main" [a_tstate, (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] (defaultCEnv "get_gc_state" [] h).2).2).exc))

theorem c_Python_gc_c__Py_RunGC_L2002_thm : c_Python_gc_c__Py_RunGC_L2002_spec := by unfold c_Python_gc_c__Py_RunGC_L2002_spec c_Python_gc_c__Py_RunGC_L2002_fn; c_wp_ext

/-- Mirror of `Modules/timemodule.c:150-170` (`py_clock`). -/
def c_Modules_timemodule_c_py_clock_L150_fn : CFunc :=
  { name := "py_clock"
    pyFile := "Modules/timemodule.c"
    lineStart := 150
    lineEnd := 170
    params := ["state", "tp", "info"]
    body := (.seq (.assignLocal "base" (.unop .addr (.field (.var "state") "clock_base"))) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.str "clock()")) (.seq (.assignField (.var "info") "resolution" (.call "_PyTimeFraction_Resolution" [(.var "base")])) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.assignField (.var "info") "adjustable" (.int 0))))) .nop) (.seq (.callAssign "ticks" "clock" []) (.seq (.ifElse (.binop .eq (.var "ticks") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "the processor time used is not available or its value cannot be represented")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_PyTimeFraction_Mul" [(.var "ticks"), (.var "base")])) (.ret (.int 0))))))) }

def c_Modules_timemodule_c_py_clock_L150_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_tp : CVal) (o_info : Nat),
    (((CVal.ptr o_info)).truthy = true → ((evalBinOp .eq (defaultCEnv "clock" [] ((((defaultCEnv "_PyTimeFraction_Resolution" [(evalUnOp .addr (h.fields o_state "clock_base"))] (h.setField o_info "implementation" (CVal.str "clock()"))).2.setField o_info "resolution" (defaultCEnv "_PyTimeFraction_Resolution" [(evalUnOp .addr (h.fields o_state "clock_base"))] (h.setField o_info "implementation" (CVal.str "clock()"))).1).setField o_info "monotonic" (CVal.int 1)).setField o_info "adjustable" (CVal.int 0))).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((CVal.ptr o_info)).truthy = true → ((evalBinOp .eq (defaultCEnv "clock" [] ((((defaultCEnv "_PyTimeFraction_Resolution" [(evalUnOp .addr (h.fields o_state "clock_base"))] (h.setField o_info "implementation" (CVal.str "clock()"))).2.setField o_info "resolution" (defaultCEnv "_PyTimeFraction_Resolution" [(evalUnOp .addr (h.fields o_state "clock_base"))] (h.setField o_info "implementation" (CVal.str "clock()"))).1).setField o_info "monotonic" (CVal.int 1)).setField o_info "adjustable" (CVal.int 0))).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (CVal.int 0))) ∧
    (((CVal.ptr o_info)).truthy = false → ((evalBinOp .eq (defaultCEnv "clock" [] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((CVal.ptr o_info)).truthy = false → ((evalBinOp .eq (defaultCEnv "clock" [] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules_timemodule_c_py_clock_L150_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))

theorem c_Modules_timemodule_c_py_clock_L150_thm : c_Modules_timemodule_c_py_clock_L150_spec := by unfold c_Modules_timemodule_c_py_clock_L150_spec c_Modules_timemodule_c_py_clock_L150_fn; c_wp_ext

/-- Mirror of `Modules/timemodule.c:336-352` (`time_clock_getres`). -/
def c_Modules_timemodule_c_time_clock_getres_L336_fn : CFunc :=
  { name := "time_clock_getres"
    pyFile := "Modules/timemodule.c"
    lineStart := 336
    lineEnd := 352
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "i:clock_getres"), (.unop .addr (.var "clk_id"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "clock_getres" [(.var "clk_id"), (.unop .addr (.var "tp"))]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.ret (.call "PyFloat_FromDouble" [(.binop .add (.field (.var "tp") "tv_sec") (.binop .mul (.field (.var "tp") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))]))))) }

def c_Modules_timemodule_c_time_clock_getres_L336_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_getres_L336_fn [a_self, a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "clock_getres" [CVal.null, (evalUnOp .addr CVal.null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_getres_L336_fn [a_self, a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .ne (defaultCEnv "clock_getres" [CVal.null, (evalUnOp .addr CVal.null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clock_getres_L336_fn [a_self, a_args] h = (defaultCEnv "PyFloat_FromDouble" [(evalBinOp .add (fieldVal (defaultCEnv "clock_getres" [CVal.null, (evalUnOp .addr CVal.null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).2).2 CVal.null "tv_sec") (evalBinOp .mul (fieldVal (defaultCEnv "clock_getres" [CVal.null, (evalUnOp .addr CVal.null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).2).2 CVal.null "tv_nsec") (CVal.opaque "float_1.0000000000000001E-9" [])))] (defaultCEnv "clock_getres" [CVal.null, (evalUnOp .addr CVal.null)] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "i:clock_getres"), (evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Modules_timemodule_c_time_clock_getres_L336_thm : c_Modules_timemodule_c_time_clock_getres_L336_spec := by unfold c_Modules_timemodule_c_time_clock_getres_L336_spec c_Modules_timemodule_c_time_clock_getres_L336_fn; c_wp_ext

/-- Mirror of `Modules/timemodule.c:508-524` (`parse_time_t_args`). -/
def c_Modules_timemodule_c_parse_time_t_args_L508_fn : CFunc :=
  { name := "parse_time_t_args"
    pyFile := "Modules/timemodule.c"
    lineStart := 508
    lineEnd := 524
    params := ["args", "format", "pwhen"]
    body := (.seq (.assignLocal "ot" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.var "format"), (.unop .addr (.var "ot"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "ot") (.int 0)) (.binop .eq (.var "ot") (.unop .addr (.opaque "Py_None" [])))) (.callAssign "whent" "time" [(.int 0)]) (.ifElse (.binop .eq (.call "_PyTime_ObjectToTime_t" [(.var "ot"), (.unop .addr (.var "whent")), (.int 0)]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.var "whent")) (.ret (.int 1)))))) }

def c_Modules_timemodule_c_parse_time_t_args_L508_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal) (a_format : CVal) (a_pwhen : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_parse_time_t_args_L508_fn [a_args, a_format, a_pwhen] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((evalBinOp .or (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Modules_timemodule_c_parse_time_t_args_L508_fn [a_args, a_format, a_pwhen] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((evalBinOp .or (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyTime_ObjectToTime_t" [(CVal.int 0), (evalUnOp .addr CVal.null), (CVal.int 0)] (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_timemodule_c_parse_time_t_args_L508_fn [a_args, a_format, a_pwhen] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((evalBinOp .or (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyTime_ObjectToTime_t" [(CVal.int 0), (evalUnOp .addr CVal.null), (CVal.int 0)] (defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr (CVal.int 0))] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules_timemodule_c_parse_time_t_args_L508_fn [a_args, a_format, a_pwhen] h = (CVal.int 1)))

theorem c_Modules_timemodule_c_parse_time_t_args_L508_thm : c_Modules_timemodule_c_parse_time_t_args_L508_spec := by unfold c_Modules_timemodule_c_parse_time_t_args_L508_spec c_Modules_timemodule_c_parse_time_t_args_L508_fn; c_wp_ext

/-- Mirror of `Modules/timemodule.c:1014-1032` (`_asctime`). -/
def c_Modules_timemodule_c__asctime_L1014_fn : CFunc :=
  { name := "_asctime"
    pyFile := "Modules/timemodule.c"
    lineStart := 1014
    lineEnd := 1032
    params := ["timeptr"]
    body := (.seq (.assignLocal "wday_name" (.opaque "init_list" [(.str "Sun"), (.str "Mon"), (.str "Tue"), (.str "Wed")])) (.seq (.assignLocal "mon_name" (.opaque "init_list" [(.str "Jan"), (.str "Feb"), (.str "Mar"), (.str "Apr")])) (.ret (.call "PyUnicode_FromFormat" [(.str "%s %s%3d %.2d:%.2d:%.2d %d"), (.index (.var "wday_name") (.field (.var "timeptr") "tm_wday")), (.index (.var "mon_name") (.field (.var "timeptr") "tm_mon")), (.field (.var "timeptr") "tm_mday"), (.field (.var "timeptr") "tm_hour"), (.field (.var "timeptr") "tm_min"), (.field (.var "timeptr") "tm_sec")])))) }

def c_Modules_timemodule_c__asctime_L1014_spec : Prop :=
  ∀ (h : CHeap) (o_timeptr : Nat),
    callCFuncRet c_Modules_timemodule_c__asctime_L1014_fn [(CVal.ptr o_timeptr)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s %s%3d %.2d:%.2d:%.2d %d"), (indexVal h (CVal.opaque "init_list" [(CVal.str "Sun"), (CVal.str "Mon"), (CVal.str "Tue"), (CVal.str "Wed")]) (h.fields o_timeptr "tm_wday")), (indexVal h (CVal.opaque "init_list" [(CVal.str "Jan"), (CVal.str "Feb"), (CVal.str "Mar"), (CVal.str "Apr")]) (h.fields o_timeptr "tm_mon")), (h.fields o_timeptr "tm_mday"), (h.fields o_timeptr "tm_hour"), (h.fields o_timeptr "tm_min"), (h.fields o_timeptr "tm_sec")] h).1

theorem c_Modules_timemodule_c__asctime_L1014_thm : c_Modules_timemodule_c__asctime_L1014_spec := by unfold c_Modules_timemodule_c__asctime_L1014_spec c_Modules_timemodule_c__asctime_L1014_fn; c_wp_ext

/-- Mirror of `Python/gc.c:1368-1382` (`gc_get_stats`). -/
def c_Python_gc_c_gc_get_stats_L1368_fn : CFunc :=
  { name := "gc_get_stats"
    pyFile := "Python/gc.c"
    lineStart := 1368
    lineEnd := 1382
    params := ["gcstate", "gen"]
    body := (.ifElse (.binop .eq (.var "gen") (.int 0)) (.seq (.assignLocal "buffer" (.unop .addr (.field (.field (.var "gcstate") "generation_stats") "young"))) (.seq (.assignField (.var "buffer") "index" (.binop .mod (.binop .add (.field (.var "buffer") "index") (.int 1)) (.int 11))) (.seq (.assignLocal "stats" (.unop .addr (.index (.field (.var "buffer") "items") (.field (.var "buffer") "index")))) (.ret (.var "stats"))))) (.seq (.assignLocal "buffer" (.unop .addr (.index (.field (.field (.var "gcstate") "generation_stats") "old") (.binop .sub (.var "gen") (.int 1))))) (.seq (.assignField (.var "buffer") "index" (.binop .mod (.binop .add (.field (.var "buffer") "index") (.int 1)) (.int 3))) (.seq (.assignLocal "stats" (.unop .addr (.index (.field (.var "buffer") "items") (.field (.var "buffer") "index")))) (.ret (.var "stats")))))) }

def c_Python_gc_c_gc_get_stats_L1368_spec : Prop :=
  ∀ (h : CHeap) (o_gcstate : Nat) (a_gen : CVal),
    (((evalBinOp .eq a_gen (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_gc_c_gc_get_stats_L1368_fn [(CVal.ptr o_gcstate), a_gen] h).fields = ((setFieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "index" (evalBinOp .mod (evalBinOp .add (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "index") (CVal.int 1)) (CVal.int 11)))).fields ∧ (callCFuncHeap c_Python_gc_c_gc_get_stats_L1368_fn [(CVal.ptr o_gcstate), a_gen] h).exc = ((setFieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "index" (evalBinOp .mod (evalBinOp .add (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "index") (CVal.int 1)) (CVal.int 11)))).exc)) ∧
    (((evalBinOp .eq a_gen (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_gc_c_gc_get_stats_L1368_fn [(CVal.ptr o_gcstate), a_gen] h).fields = ((setFieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "index" (evalBinOp .mod (evalBinOp .add (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "index") (CVal.int 1)) (CVal.int 3)))).fields ∧ (callCFuncHeap c_Python_gc_c_gc_get_stats_L1368_fn [(CVal.ptr o_gcstate), a_gen] h).exc = ((setFieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "index" (evalBinOp .mod (evalBinOp .add (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "index") (CVal.int 1)) (CVal.int 3)))).exc))

theorem c_Python_gc_c_gc_get_stats_L1368_thm : c_Python_gc_c_gc_get_stats_L1368_spec := by unfold c_Python_gc_c_gc_get_stats_L1368_spec c_Python_gc_c_gc_get_stats_L1368_fn; c_wp_ext

/-- Mirror of `Python/gc.c:1385-1397` (`gc_get_prev_stats`). -/
def c_Python_gc_c_gc_get_prev_stats_L1385_fn : CFunc :=
  { name := "gc_get_prev_stats"
    pyFile := "Python/gc.c"
    lineStart := 1385
    lineEnd := 1397
    params := ["gcstate", "gen"]
    body := (.ifElse (.binop .eq (.var "gen") (.int 0)) (.seq (.assignLocal "buffer" (.unop .addr (.field (.field (.var "gcstate") "generation_stats") "young"))) (.seq (.assignLocal "stats" (.unop .addr (.index (.field (.var "buffer") "items") (.field (.var "buffer") "index")))) (.ret (.var "stats")))) (.seq (.assignLocal "buffer" (.unop .addr (.index (.field (.field (.var "gcstate") "generation_stats") "old") (.binop .sub (.var "gen") (.int 1))))) (.seq (.assignLocal "stats" (.unop .addr (.index (.field (.var "buffer") "items") (.field (.var "buffer") "index")))) (.ret (.var "stats"))))) }

def c_Python_gc_c_gc_get_prev_stats_L1385_spec : Prop :=
  ∀ (h : CHeap) (o_gcstate : Nat) (a_gen : CVal),
    (((evalBinOp .eq a_gen (CVal.int 0))).truthy = true → (callCFuncRet c_Python_gc_c_gc_get_prev_stats_L1385_fn [(CVal.ptr o_gcstate), a_gen] h = (evalUnOp .addr (indexVal h (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "items") (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_gcstate "generation_stats") "young")) "index"))))) ∧
    (((evalBinOp .eq a_gen (CVal.int 0))).truthy = false → (callCFuncRet c_Python_gc_c_gc_get_prev_stats_L1385_fn [(CVal.ptr o_gcstate), a_gen] h = (evalUnOp .addr (indexVal h (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "items") (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_gcstate "generation_stats") "old") (evalBinOp .sub a_gen (CVal.int 1)))) "index")))))

theorem c_Python_gc_c_gc_get_prev_stats_L1385_thm : c_Python_gc_c_gc_get_prev_stats_L1385_spec := by unfold c_Python_gc_c_gc_get_prev_stats_L1385_spec c_Python_gc_c_gc_get_prev_stats_L1385_fn; c_wp_ext

/-- Mirror of `Python/gc.c:1752-1757` (`_PyGC_Unfreeze`). -/
def c_Python_gc_c__PyGC_Unfreeze_L1752_fn : CFunc :=
  { name := "_PyGC_Unfreeze"
    pyFile := "Python/gc.c"
    lineStart := 1752
    lineEnd := 1757
    params := ["interp"]
    body := (.seq (.assignLocal "gcstate" (.unop .addr (.field (.var "interp") "gc"))) (.exprStmt (.call "gc_list_merge" [(.unop .addr (.field (.field (.var "gcstate") "permanent_generation") "head")), (.unop .addr (.field (.index (.field (.var "gcstate") "generations") (.binop .sub (.int 3) (.int 1))) "head"))]))) }

def c_Python_gc_c__PyGC_Unfreeze_L1752_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_gc_c__PyGC_Unfreeze_L1752_fn [(CVal.ptr o_interp)] h).fields = ((defaultCEnv "gc_list_merge" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.fields o_interp "gc")) "permanent_generation") "head")), (evalUnOp .addr (fieldVal h (indexVal h (fieldVal h (evalUnOp .addr (h.fields o_interp "gc")) "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "head"))] h).2).fields ∧
    (callCFuncHeap c_Python_gc_c__PyGC_Unfreeze_L1752_fn [(CVal.ptr o_interp)] h).exc = ((defaultCEnv "gc_list_merge" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.fields o_interp "gc")) "permanent_generation") "head")), (evalUnOp .addr (fieldVal h (indexVal h (fieldVal h (evalUnOp .addr (h.fields o_interp "gc")) "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "head"))] h).2).exc

theorem c_Python_gc_c__PyGC_Unfreeze_L1752_thm : c_Python_gc_c__PyGC_Unfreeze_L1752_spec := by unfold c_Python_gc_c__PyGC_Unfreeze_L1752_spec c_Python_gc_c__PyGC_Unfreeze_L1752_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-unicodedata-c-update-incb-state-L1827"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["update_incb_state"]
    statement := "update_incb_state satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/unicodedata.c:1827-1841"
    status := .proven
    prop := ``c_Modules_unicodedata_c_update_incb_state_L1827_spec
    thm := some ``c_Modules_unicodedata_c_update_incb_state_L1827_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-locals-impl-L2024"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_locals_impl"]
    statement := "builtin_locals_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:2024-2042"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_locals_impl_L2024_spec
    thm := some ``c_Python_bltinmodule_c_builtin_locals_impl_L2024_thm },
  { id := "c-wp-Python-bltinmodule-c-cs-add-L2838"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["cs_add"]
    statement := "cs_add satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/bltinmodule.c:2838-2848"
    status := .proven
    prop := ``c_Python_bltinmodule_c_cs_add_L2838_spec
    thm := some ``c_Python_bltinmodule_c_cs_add_L2838_thm },
  { id := "c-wp-Python-context-c-context-event-name-L143"
    pyFile := "Python/context.c"
    pyFns := ["context_event_name"]
    statement := "context_event_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:143-151"
    status := .proven
    prop := ``c_Python_context_c_context_event_name_L143_spec
    thm := some ``c_Python_context_c_context_event_name_L143_thm },
  { id := "c-wp-Python-gc-c-PyGC-Collect-L1794"
    pyFile := "Python/gc.c"
    pyFns := ["PyGC_Collect"]
    statement := "PyGC_Collect satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1794-1809"
    status := .proven
    prop := ``c_Python_gc_c_PyGC_Collect_L1794_spec
    thm := some ``c_Python_gc_c_PyGC_Collect_L1794_thm },
  { id := "c-wp-Python-gc-c-Py-RunGC-L2002"
    pyFile := "Python/gc.c"
    pyFns := ["_Py_RunGC"]
    statement := "_Py_RunGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:2002-2009"
    status := .proven
    prop := ``c_Python_gc_c__Py_RunGC_L2002_spec
    thm := some ``c_Python_gc_c__Py_RunGC_L2002_thm },
  { id := "c-wp-Modules-timemodule-c-py-clock-L150"
    pyFile := "Modules/timemodule.c"
    pyFns := ["py_clock"]
    statement := "py_clock satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/timemodule.c:150-170"
    status := .proven
    prop := ``c_Modules_timemodule_c_py_clock_L150_spec
    thm := some ``c_Modules_timemodule_c_py_clock_L150_thm },
  { id := "c-wp-Modules-timemodule-c-time-clock-getres-L336"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clock_getres"]
    statement := "time_clock_getres satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:336-352"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clock_getres_L336_spec
    thm := some ``c_Modules_timemodule_c_time_clock_getres_L336_thm },
  { id := "c-wp-Modules-timemodule-c-parse-time-t-args-L508"
    pyFile := "Modules/timemodule.c"
    pyFns := ["parse_time_t_args"]
    statement := "parse_time_t_args satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/timemodule.c:508-524"
    status := .proven
    prop := ``c_Modules_timemodule_c_parse_time_t_args_L508_spec
    thm := some ``c_Modules_timemodule_c_parse_time_t_args_L508_thm },
  { id := "c-wp-Modules-timemodule-c-asctime-L1014"
    pyFile := "Modules/timemodule.c"
    pyFns := ["_asctime"]
    statement := "_asctime satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/timemodule.c:1014-1032"
    status := .proven
    prop := ``c_Modules_timemodule_c__asctime_L1014_spec
    thm := some ``c_Modules_timemodule_c__asctime_L1014_thm },
  { id := "c-wp-Python-gc-c-gc-get-stats-L1368"
    pyFile := "Python/gc.c"
    pyFns := ["gc_get_stats"]
    statement := "gc_get_stats satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1368-1382"
    status := .proven
    prop := ``c_Python_gc_c_gc_get_stats_L1368_spec
    thm := some ``c_Python_gc_c_gc_get_stats_L1368_thm },
  { id := "c-wp-Python-gc-c-gc-get-prev-stats-L1385"
    pyFile := "Python/gc.c"
    pyFns := ["gc_get_prev_stats"]
    statement := "gc_get_prev_stats satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1385-1397"
    status := .proven
    prop := ``c_Python_gc_c_gc_get_prev_stats_L1385_spec
    thm := some ``c_Python_gc_c_gc_get_prev_stats_L1385_thm },
  { id := "c-wp-Python-gc-c-PyGC-Unfreeze-L1752"
    pyFile := "Python/gc.c"
    pyFns := ["_PyGC_Unfreeze"]
    statement := "_PyGC_Unfreeze satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc.c:1752-1757"
    status := .proven
    prop := ``c_Python_gc_c__PyGC_Unfreeze_L1752_spec
    thm := some ``c_Python_gc_c__PyGC_Unfreeze_L1752_thm }
]

end PyLean.CWP.CWave21f
