import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave11f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/gc.c:1954-1962` (`PyObject_GC_UnTrack`). -/
def c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn : CFunc :=
  { name := "PyObject_GC_UnTrack"
    pyFile := "Python/gc.c"
    lineStart := 1954
    lineEnd := 1962
    params := ["op_raw"]
    body := (.seq (.assignLocal "op" (.var "op_raw")) (.ifElse (.call "_PyObject_GC_IS_TRACKED" [(.var "op")]) (.exprStmt (.call "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1960), (.var "op")])) .nop)) }

def c_Python_gc_c_PyObject_GC_UnTrack_L1954_spec : Prop :=
  ∀ (h : CHeap) (a_op_raw : CVal),
    (((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).1).truthy = true → ((callCFuncHeap c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn [a_op_raw] h).fields = ((defaultCEnv "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1960), a_op_raw] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn [a_op_raw] h).exc = ((defaultCEnv "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 1960), a_op_raw] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).2).exc)) ∧
    (((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).1).truthy = false → ((callCFuncHeap c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn [a_op_raw] h).fields = ((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).fields ∧ (callCFuncHeap c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn [a_op_raw] h).exc = ((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op_raw] h).2).exc))

theorem c_Python_gc_c_PyObject_GC_UnTrack_L1954_thm : c_Python_gc_c_PyObject_GC_UnTrack_L1954_spec := by unfold c_Python_gc_c_PyObject_GC_UnTrack_L1954_spec c_Python_gc_c_PyObject_GC_UnTrack_L1954_fn; c_wp

/-- Mirror of `Python/gc.c:1965-1968` (`PyObject_IS_GC`). -/
def c_Python_gc_c_PyObject_IS_GC_L1965_fn : CFunc :=
  { name := "PyObject_IS_GC"
    pyFile := "Python/gc.c"
    lineStart := 1965
    lineEnd := 1968
    params := ["obj"]
    body := (.ret (.call "_PyObject_IS_GC" [(.var "obj")])) }

def c_Python_gc_c_PyObject_IS_GC_L1965_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Python_gc_c_PyObject_IS_GC_L1965_fn [a_obj] h = (defaultCEnv "_PyObject_IS_GC" [a_obj] h).1

theorem c_Python_gc_c_PyObject_IS_GC_L1965_thm : c_Python_gc_c_PyObject_IS_GC_L1965_spec := by unfold c_Python_gc_c_PyObject_IS_GC_L1965_spec c_Python_gc_c_PyObject_IS_GC_L1965_fn; c_wp

/-- Mirror of `Python/gc.c:1971-1977` (`_Py_ScheduleGC`). -/
def c_Python_gc_c__Py_ScheduleGC_L1971_fn : CFunc :=
  { name := "_Py_ScheduleGC"
    pyFile := "Python/gc.c"
    lineStart := 1971
    lineEnd := 1977
    params := ["tstate"]
    body := (.ifElse (.unop .not (.call "_Py_eval_breaker_bit_is_set" [(.var "tstate"), (.binop .shl (.int 1) (.int 4))])) (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 4))])) .nop) }

def c_Python_gc_c__Py_ScheduleGC_L1971_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).1)).truthy = true → ((callCFuncHeap c_Python_gc_c__Py_ScheduleGC_L1971_fn [a_tstate] h).fields = ((defaultCEnv "_Py_set_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] (defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).2).2).fields ∧ (callCFuncHeap c_Python_gc_c__Py_ScheduleGC_L1971_fn [a_tstate] h).exc = ((defaultCEnv "_Py_set_eval_breaker_bit" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] (defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).2).2).exc)) ∧
    (((evalUnOp .not (defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).1)).truthy = false → ((callCFuncHeap c_Python_gc_c__Py_ScheduleGC_L1971_fn [a_tstate] h).fields = ((defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).2).fields ∧ (callCFuncHeap c_Python_gc_c__Py_ScheduleGC_L1971_fn [a_tstate] h).exc = ((defaultCEnv "_Py_eval_breaker_bit_is_set" [a_tstate, (evalBinOp .shl (.int 1) (.int 4))] h).2).exc))

theorem c_Python_gc_c__Py_ScheduleGC_L1971_thm : c_Python_gc_c__Py_ScheduleGC_L1971_spec := by unfold c_Python_gc_c__Py_ScheduleGC_L1971_spec c_Python_gc_c__Py_ScheduleGC_L1971_fn; c_wp

/-- Mirror of `Python/gc.c:2012-2028` (`gc_alloc`). -/
def c_Python_gc_c_gc_alloc_L2012_fn : CFunc :=
  { name := "gc_alloc"
    pyFile := "Python/gc.c"
    lineStart := 2012
    lineEnd := 2028
    params := ["tp", "basicsize", "presize"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .gt (.var "basicsize") (.binop .sub (.int 9223372036854775807) (.var "presize"))) (.ret (.call "_PyErr_NoMemory" [(.var "tstate")])) .nop) (.seq (.assignLocal "size" (.binop .add (.var "presize") (.var "basicsize"))) (.seq (.callAssign "mem" "_PyObject_MallocWithType" [(.var "tp"), (.var "size")]) (.seq (.ifElse (.binop .eq (.var "mem") (.int 0)) (.ret (.call "_PyErr_NoMemory" [(.var "tstate")])) .nop) (.seq (.assignIndex (.var "mem") (.int 0) (.int 0)) (.seq (.assignIndex (.var "mem") (.int 1) (.int 0)) (.seq (.assignLocal "op" (.binop .add (.var "mem") (.var "presize"))) (.seq (.exprStmt (.call "_PyObject_GC_Link" [(.var "op")])) (.ret (.var "op"))))))))))) }

def c_Python_gc_c_gc_alloc_L2012_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_basicsize : CVal) (a_presize : CVal),
    (((evalBinOp .gt a_basicsize (evalBinOp .sub (.int 9223372036854775807) a_presize))).truthy = true → (callCFuncRet c_Python_gc_c_gc_alloc_L2012_fn [a_tp, a_basicsize, a_presize] h = (defaultCEnv "_PyErr_NoMemory" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .gt a_basicsize (evalBinOp .sub (.int 9223372036854775807) a_presize))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_MallocWithType" [a_tp, (evalBinOp .add a_presize a_basicsize)] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_gc_c_gc_alloc_L2012_fn [a_tp, a_basicsize, a_presize] h = (defaultCEnv "_PyErr_NoMemory" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyObject_MallocWithType" [a_tp, (evalBinOp .add a_presize a_basicsize)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1)) ∧
    (((evalBinOp .gt a_basicsize (evalBinOp .sub (.int 9223372036854775807) a_presize))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_MallocWithType" [a_tp, (evalBinOp .add a_presize a_basicsize)] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_gc_c_gc_alloc_L2012_fn [a_tp, a_basicsize, a_presize] h = (evalBinOp .add (defaultCEnv "_PyObject_MallocWithType" [a_tp, (evalBinOp .add a_presize a_basicsize)] (defaultCEnv "_PyThreadState_GET" [] h).2).1 a_presize)))

theorem c_Python_gc_c_gc_alloc_L2012_thm : c_Python_gc_c_gc_alloc_L2012_spec := by unfold c_Python_gc_c_gc_alloc_L2012_spec c_Python_gc_c_gc_alloc_L2012_fn; c_wp

/-- Mirror of `Python/gc.c:2051-2067` (`_PyObject_GC_NewVar`). -/
def c_Python_gc_c__PyObject_GC_NewVar_L2051_fn : CFunc :=
  { name := "_PyObject_GC_NewVar"
    pyFile := "Python/gc.c"
    lineStart := 2051
    lineEnd := 2067
    params := ["tp", "nitems"]
    body := (.seq (.ifElse (.binop .lt (.var "nitems") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/gc.c"), (.int 2056)])) (.ret (.int 0))) .nop) (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.var "tp")]) (.seq (.callAssign "size" "_PyObject_VAR_SIZE" [(.var "tp"), (.var "nitems")]) (.seq (.callAssign "op" "gc_alloc" [(.var "tp"), (.var "size"), (.var "presize")]) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_InitVar" [(.var "op"), (.var "tp"), (.var "nitems")])) (.ret (.var "op")))))))) }

def c_Python_gc_c__PyObject_GC_NewVar_L2051_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_nitems : CVal),
    (((evalBinOp .lt a_nitems (.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_NewVar_L2051_fn [a_tp, a_nitems] h = (.int 0))) ∧
    (((evalBinOp .lt a_nitems (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "gc_alloc" [a_tp, (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1, (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_gc_c__PyObject_GC_NewVar_L2051_fn [a_tp, a_nitems] h = (.int 0))) ∧
    (((evalBinOp .lt a_nitems (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "gc_alloc" [a_tp, (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1, (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_gc_c__PyObject_GC_NewVar_L2051_fn [a_tp, a_nitems] h = (defaultCEnv "gc_alloc" [a_tp, (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).1, (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).1] (defaultCEnv "_PyObject_VAR_SIZE" [a_tp, a_nitems] (defaultCEnv "_PyType_PreHeaderSize" [a_tp] h).2).2).1))

theorem c_Python_gc_c__PyObject_GC_NewVar_L2051_thm : c_Python_gc_c__PyObject_GC_NewVar_L2051_spec := by unfold c_Python_gc_c__PyObject_GC_NewVar_L2051_spec c_Python_gc_c__PyObject_GC_NewVar_L2051_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-gc-c-PyObject-GC-UnTrack-L1954"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_GC_UnTrack"]
    statement := "PyObject_GC_UnTrack satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1954-1962"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_GC_UnTrack_L1954_spec
    thm := some ``c_Python_gc_c_PyObject_GC_UnTrack_L1954_thm },
  { id := "c-wp-Python-gc-c-PyObject-IS-GC-L1965"
    pyFile := "Python/gc.c"
    pyFns := ["PyObject_IS_GC"]
    statement := "PyObject_IS_GC satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1965-1968"
    status := .proven
    prop := ``c_Python_gc_c_PyObject_IS_GC_L1965_spec
    thm := some ``c_Python_gc_c_PyObject_IS_GC_L1965_thm },
  { id := "c-wp-Python-gc-c-Py-ScheduleGC-L1971"
    pyFile := "Python/gc.c"
    pyFns := ["_Py_ScheduleGC"]
    statement := "_Py_ScheduleGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/gc.c:1971-1977"
    status := .proven
    prop := ``c_Python_gc_c__Py_ScheduleGC_L1971_spec
    thm := some ``c_Python_gc_c__Py_ScheduleGC_L1971_thm },
  { id := "c-wp-Python-gc-c-gc-alloc-L2012"
    pyFile := "Python/gc.c"
    pyFns := ["gc_alloc"]
    statement := "gc_alloc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:2012-2028"
    status := .proven
    prop := ``c_Python_gc_c_gc_alloc_L2012_spec
    thm := some ``c_Python_gc_c_gc_alloc_L2012_thm },
  { id := "c-wp-Python-gc-c-PyObject-GC-NewVar-L2051"
    pyFile := "Python/gc.c"
    pyFns := ["_PyObject_GC_NewVar"]
    statement := "_PyObject_GC_NewVar satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/gc.c:2051-2067"
    status := .proven
    prop := ``c_Python_gc_c__PyObject_GC_NewVar_L2051_spec
    thm := some ``c_Python_gc_c__PyObject_GC_NewVar_L2051_thm }
]

end PyLean.CWP.CWave11f
