import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/perf_trampoline.c:607-613` (`PyUnstable_PerfTrampoline_SetPersistAfterFork`). -/
def c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_fn : CFunc :=
  { name := "PyUnstable_PerfTrampoline_SetPersistAfterFork"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 607
    lineEnd := 613
    params := ["enable"]
    body := (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "persist_after_fork" (.var "enable")) (.seq (.ret (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "persist_after_fork")) (.ret (.int 0)))) }

def c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_spec : Prop :=
  ∀ (h : CHeap) (a_enable : CVal),
    callCFuncRet c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_fn [a_enable] h = (fieldVal (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork" a_enable) (fieldVal (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork" a_enable) (fieldVal (setFieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork" a_enable) CVal.null "ceval") "perf") "persist_after_fork")

theorem c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_thm : c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_spec := by unfold c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_spec c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_fn; c_wp_ext

/-- Mirror of `Python/perf_trampoline.c:616-647` (`_PyPerfTrampoline_AfterFork_Child`). -/
def c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn : CFunc :=
  { name := "_PyPerfTrampoline_AfterFork_Child"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 616
    lineEnd := 647
    params := []
    body := (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "persist_after_fork") (.seq (.ifElse (.binop .ne (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "perf_trampoline_type") (.int 1)) (.ret (.call "PyStatus_Error" [(.str "Failed to copy perf map file as perf trampoline type is not type map.")])) .nop) (.seq (.exprStmt (.call "_PyPerfTrampoline_Fini" [])) (.seq (.callAssign "parent_pid" "getppid" []) (.seq (.exprStmt (.call "snprintf" [(.var "filename"), (.opaque "sizeof_" []), (.str "/tmp/perf-%d.map"), (.var "parent_pid")])) (.ifElse (.binop .ne (.call "PyUnstable_CopyPerfMapFile" [(.var "filename")]) (.int 0)) (.ret (.call "PyStatus_Error" [(.str "Failed to copy perf map file.")])) .nop))))) (.seq (.callAssign "was_active" "_PyIsPerfTrampolineActive" []) (.seq (.exprStmt (.call "_PyPerfTrampoline_Fini" [])) (.ifElse (.var "was_active") (.seq (.exprStmt (.call "perf_trampoline_clear_code_watcher" [])) (.exprStmt (.call "_PyPerfTrampoline_Init" [(.int 1)]))) .nop)))) (.ret (.call "PyStatus_Ok" []))) }

def c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_spec : Prop :=
  ∀ (h : CHeap),
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork")).truthy = true → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "perf_trampoline_type") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn [] h = (defaultCEnv "PyStatus_Error" [(CVal.str "Failed to copy perf map file as perf trampoline type is not type map.")] h).1)) ∧
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork")).truthy = true → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "perf_trampoline_type") (CVal.int 1))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyUnstable_CopyPerfMapFile" [CVal.null] (defaultCEnv "snprintf" [CVal.null, (CVal.opaque "sizeof_" []), (CVal.str "/tmp/perf-%d.map"), (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).1] (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn [] h = (defaultCEnv "PyStatus_Error" [(CVal.str "Failed to copy perf map file.")] (defaultCEnv "PyUnstable_CopyPerfMapFile" [CVal.null] (defaultCEnv "snprintf" [CVal.null, (CVal.opaque "sizeof_" []), (CVal.str "/tmp/perf-%d.map"), (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).1] (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).2).2).2).1)) ∧
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork")).truthy = true → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "perf_trampoline_type") (CVal.int 1))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyUnstable_CopyPerfMapFile" [CVal.null] (defaultCEnv "snprintf" [CVal.null, (CVal.opaque "sizeof_" []), (CVal.str "/tmp/perf-%d.map"), (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).1] (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn [] h = (defaultCEnv "PyStatus_Ok" [] (defaultCEnv "PyUnstable_CopyPerfMapFile" [CVal.null] (defaultCEnv "snprintf" [CVal.null, (CVal.opaque "sizeof_" []), (CVal.str "/tmp/perf-%d.map"), (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).1] (defaultCEnv "getppid" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] h).2).2).2).2).1)) ∧
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork")).truthy = false → ((defaultCEnv "_PyIsPerfTrampolineActive" [] h).1).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn [] h = (defaultCEnv "PyStatus_Ok" [] (defaultCEnv "_PyPerfTrampoline_Init" [(CVal.int 1)] (defaultCEnv "perf_trampoline_clear_code_watcher" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] (defaultCEnv "_PyIsPerfTrampolineActive" [] h).2).2).2).2).1)) ∧
    (((fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "persist_after_fork")).truthy = false → ((defaultCEnv "_PyIsPerfTrampolineActive" [] h).1).truthy = false → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn [] h = (defaultCEnv "PyStatus_Ok" [] (defaultCEnv "_PyPerfTrampoline_Fini" [] (defaultCEnv "_PyIsPerfTrampolineActive" [] h).2).2).1))

theorem c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_thm : c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_spec := by unfold c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_spec c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_fn; c_wp_ext

/-- Mirror of `Python/pytime.c:180-201` (`_PyTimeFraction_Mul`). -/
def c_Python_pytime_c__PyTimeFraction_Mul_L180_fn : CFunc :=
  { name := "_PyTimeFraction_Mul"
    pyFile := "Python/pytime.c"
    lineStart := 180
    lineEnd := 201
    params := ["ticks", "frac"]
    body := (.seq (.assignLocal "mul" (.field (.var "frac") "numer")) (.seq (.assignLocal "div" (.field (.var "frac") "denom")) (.seq (.ifElse (.binop .eq (.var "div") (.int 1)) (.ret (.call "_PyTime_Mul" [(.var "ticks"), (.var "mul")])) .nop) (.seq (.assignLocal "intpart" (.binop .div (.var "ticks") (.var "div"))) (.seq (.assignLocal "ticks" (.binop .mod (.var "ticks") (.var "div"))) (.seq (.assignLocal "remaining" (.binop .div (.call "_PyTime_Mul" [(.var "ticks"), (.var "mul")]) (.var "div"))) (.ret (.call "_PyTime_Add" [(.call "_PyTime_Mul" [(.var "intpart"), (.var "mul")]), (.var "remaining")])))))))) }

def c_Python_pytime_c__PyTimeFraction_Mul_L180_spec : Prop :=
  ∀ (h : CHeap) (a_ticks : CVal) (o_frac : Nat),
    (((evalBinOp .eq (h.fields o_frac "denom") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_pytime_c__PyTimeFraction_Mul_L180_fn [a_ticks, (CVal.ptr o_frac)] h = (defaultCEnv "_PyTime_Mul" [a_ticks, (h.fields o_frac "numer")] h).1)) ∧
    (((evalBinOp .eq (h.fields o_frac "denom") (CVal.int 1))).truthy = false → (callCFuncRet c_Python_pytime_c__PyTimeFraction_Mul_L180_fn [a_ticks, (CVal.ptr o_frac)] h = (defaultCEnv "_PyTime_Add" [(defaultCEnv "_PyTime_Mul" [(evalBinOp .div a_ticks (h.fields o_frac "denom")), (h.fields o_frac "numer")] (defaultCEnv "_PyTime_Mul" [(evalBinOp .mod a_ticks (h.fields o_frac "denom")), (h.fields o_frac "numer")] h).2).1, (evalBinOp .div (defaultCEnv "_PyTime_Mul" [(evalBinOp .mod a_ticks (h.fields o_frac "denom")), (h.fields o_frac "numer")] h).1 (h.fields o_frac "denom"))] (defaultCEnv "_PyTime_Mul" [(evalBinOp .div a_ticks (h.fields o_frac "denom")), (h.fields o_frac "numer")] (defaultCEnv "_PyTime_Mul" [(evalBinOp .mod a_ticks (h.fields o_frac "denom")), (h.fields o_frac "numer")] h).2).2).1))

theorem c_Python_pytime_c__PyTimeFraction_Mul_L180_thm : c_Python_pytime_c__PyTimeFraction_Mul_L180_spec := by unfold c_Python_pytime_c__PyTimeFraction_Mul_L180_spec c_Python_pytime_c__PyTimeFraction_Mul_L180_fn; c_wp_ext

/-- Mirror of `Python/pytime.c:381-401` (`pytime_round`). -/
def c_Python_pytime_c_pytime_round_L381_fn : CFunc :=
  { name := "pytime_round"
    pyFile := "Python/pytime.c"
    lineStart := 381
    lineEnd := 401
    params := ["x", "round"]
    body := (.seq (.assignLocal "d" (.var "x")) (.seq (.ifElse (.binop .eq (.var "round") (.int 2)) (.callAssign "d" "pytime_round_half_even" [(.var "d")]) (.ifElse (.binop .eq (.var "round") (.int 1)) (.callAssign "d" "ceil" [(.var "d")]) (.ifElse (.binop .eq (.var "round") (.int 0)) (.callAssign "d" "floor" [(.var "d")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "d" (.ite (.binop .ge (.var "d") (.opaque "float_0" [])) (.call "ceil" [(.var "d")]) (.call "floor" [(.var "d")]))))))) (.ret (.var "d")))) }

def c_Python_pytime_c_pytime_round_L381_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_round : CVal),
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_round_L381_fn [a_x, a_round] h = (defaultCEnv "pytime_round_half_even" [a_x] h).1)) ∧
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_round_L381_fn [a_x, a_round] h = (defaultCEnv "ceil" [a_x] h).1)) ∧
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = false → ((evalBinOp .eq a_round (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_round_L381_fn [a_x, a_round] h = (defaultCEnv "floor" [a_x] h).1)) ∧
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = false → ((evalBinOp .eq a_round (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_round_L381_fn [a_x, a_round] h = (if ((evalBinOp .ge a_x (CVal.opaque "float_0" []))).truthy then ((defaultCEnv "ceil" [a_x] h).1, (defaultCEnv "ceil" [a_x] h).2) else ((defaultCEnv "floor" [a_x] h).1, (defaultCEnv "floor" [a_x] h).2)).1))

theorem c_Python_pytime_c_pytime_round_L381_thm : c_Python_pytime_c_pytime_round_L381_spec := by unfold c_Python_pytime_c_pytime_round_L381_spec c_Python_pytime_c_pytime_round_L381_fn; c_wp_ext

/-- Mirror of `Python/pytime.c:453-480` (`pytime_object_to_denominator`). -/
def c_Python_pytime_c_pytime_object_to_denominator_L453_fn : CFunc :=
  { name := "pytime_object_to_denominator"
    pyFile := "Python/pytime.c"
    lineStart := 453
    lineEnd := 480
    params := ["obj", "sec", "numerator", "denominator", "round"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.call "PyIndex_Check" [(.var "obj")]) (.seq (.exprStmt (.call "_PyLong_AsTime_t" [(.var "obj")])) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.unop .deref (.var "sec")) (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) (.seq (.callAssign "d" "PyFloat_AsDouble" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "d") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "d")]) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid value NaN (not a number)")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.call "pytime_double_to_denominator" [(.var "d"), (.var "sec"), (.var "numerator"), (.var "denominator"), (.var "round")]))))))) }

def c_Python_pytime_c_pytime_object_to_denominator_L453_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_sec : CVal) (a_numerator : CVal) (a_denominator : CVal) (a_round : CVal),
    (((defaultCEnv "PyIndex_Check" [a_obj] h).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref a_sec) (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsTime_t" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).1)).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((defaultCEnv "PyIndex_Check" [a_obj] h).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref a_sec) (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyLong_AsTime_t" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).1)).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyIndex_Check" [a_obj] h).1).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).1)).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((defaultCEnv "PyIndex_Check" [a_obj] h).1).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).1)).truthy = false → ((defaultCEnv "__builtin_isnan" [(defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).2).1).truthy = true → ((callCFuncHeap c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h).exc.isSome = true ∧ callCFuncRet c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((defaultCEnv "PyIndex_Check" [a_obj] h).1).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).1)).truthy = false → ((defaultCEnv "__builtin_isnan" [(defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).2).1).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_object_to_denominator_L453_fn [a_obj, a_sec, a_numerator, a_denominator, a_round] h = (defaultCEnv "pytime_double_to_denominator" [(defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1, a_sec, a_numerator, a_denominator, a_round] (defaultCEnv "__builtin_isnan" [(defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyFloat_AsDouble" [a_obj] (defaultCEnv "PyIndex_Check" [a_obj] h).2).2).2).2).1))

theorem c_Python_pytime_c_pytime_object_to_denominator_L453_thm : c_Python_pytime_c_pytime_object_to_denominator_L453_spec := by unfold c_Python_pytime_c_pytime_object_to_denominator_L453_spec c_Python_pytime_c_pytime_object_to_denominator_L453_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:163-171` (`cached_code_metadata_destroy`). -/
def c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_fn : CFunc :=
  { name := "cached_code_metadata_destroy"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 163
    lineEnd := 171
    params := ["ptr"]
    body := (.seq (.assignLocal "meta" (.var "ptr")) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "meta") "func_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "meta") "file_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "meta") "linetable")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "meta") "last_frame_info")])) (.exprStmt (.call "PyMem_RawFree" [(.var "meta")]))))))) }

def c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_spec : Prop :=
  ∀ (h : CHeap) (o_ptr : Nat),
    (callCFuncHeap c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_fn [(CVal.ptr o_ptr)] h).fields = ((defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2.fields o_ptr "linetable")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2).2.fields o_ptr "last_frame_info")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2.fields o_ptr "linetable")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_fn [(CVal.ptr o_ptr)] h).exc = ((defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2.fields o_ptr "linetable")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2).2.fields o_ptr "last_frame_info")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2.fields o_ptr "linetable")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2.fields o_ptr "file_name")] (defaultCEnv "Py_DECREF" [(h.fields o_ptr "func_name")] h).2).2).2).2).exc

theorem c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_thm : c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_spec := by unfold c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_spec c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:190-197` (`RemoteDebugging_GetStateFromObject`). -/
def c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn : CFunc :=
  { name := "RemoteDebugging_GetStateFromObject"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 190
    lineEnd := 197
    params := ["obj"]
    body := (.seq (.assignLocal "unwinder" (.var "obj")) (.seq (.ifElse (.binop .eq (.field (.var "unwinder") "cached_state") (.int 0)) (.assignField (.var "unwinder") "cached_state" (.call "RemoteDebugging_GetStateFromType" [(.call "_Py_TYPE_impl" [(.var "obj")])])) .nop) (.ret (.field (.var "unwinder") "cached_state")))) }

def c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (((evalBinOp .eq (h.fields o_obj "cached_state") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn [(CVal.ptr o_obj)] h).fields o_obj "cached_state" = (defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).2).1 ∧ (∀ f' : String, f' ≠ "cached_state" → (callCFuncHeap c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn [(CVal.ptr o_obj)] h).fields o_obj f' = h.fields o_obj f') ∧ callCFuncRet c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn [(CVal.ptr o_obj)] h = (((defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).2).2.setField o_obj "cached_state" (defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h).2).1).fields o_obj "cached_state"))) ∧
    (((evalBinOp .eq (h.fields o_obj "cached_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn [(CVal.ptr o_obj)] h = (h.fields o_obj "cached_state")))

theorem c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_thm : c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_spec := by unfold c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_spec c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_fn; c_wp_ext

/-- Mirror of `Objects/weakrefobject.c:319-328` (`insert_head`). -/
def c_Objects_weakrefobject_c_insert_head_L319_fn : CFunc :=
  { name := "insert_head"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 319
    lineEnd := 328
    params := ["newref", "list"]
    body := (.seq (.assignLocal "next" (.unop .deref (.var "list"))) (.seq (.assignField (.var "newref") "wr_prev" (.int 0)) (.seq (.assignField (.var "newref") "wr_next" (.var "next")) (.seq (.ifElse (.binop .ne (.var "next") (.int 0)) (.assignField (.var "next") "wr_prev" (.var "newref")) .nop) (.exprStmt (.var "newref")))))) }

def c_Objects_weakrefobject_c_insert_head_L319_spec : Prop :=
  ∀ (h : CHeap) (o_newref : Nat) (a_list : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_list) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_insert_head_L319_fn [(CVal.ptr o_newref), a_list] h).fields = ((setFieldVal ((h.setField o_newref "wr_prev" (CVal.int 0)).setField o_newref "wr_next" (evalUnOp .deref a_list)) (evalUnOp .deref a_list) "wr_prev" (CVal.ptr o_newref))).fields ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_head_L319_fn [(CVal.ptr o_newref), a_list] h).exc = ((setFieldVal ((h.setField o_newref "wr_prev" (CVal.int 0)).setField o_newref "wr_next" (evalUnOp .deref a_list)) (evalUnOp .deref a_list) "wr_prev" (CVal.ptr o_newref))).exc)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_list) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_weakrefobject_c_insert_head_L319_fn [(CVal.ptr o_newref), a_list] h).fields o_newref "wr_prev" = (CVal.int 0) ∧ (callCFuncHeap c_Objects_weakrefobject_c_insert_head_L319_fn [(CVal.ptr o_newref), a_list] h).fields o_newref "wr_next" = (evalUnOp .deref a_list) ∧ (∀ f' : String, f' ≠ "wr_next" → f' ≠ "wr_prev" → (callCFuncHeap c_Objects_weakrefobject_c_insert_head_L319_fn [(CVal.ptr o_newref), a_list] h).fields o_newref f' = h.fields o_newref f')))

theorem c_Objects_weakrefobject_c_insert_head_L319_thm : c_Objects_weakrefobject_c_insert_head_L319_spec := by unfold c_Objects_weakrefobject_c_insert_head_L319_spec c_Objects_weakrefobject_c_insert_head_L319_fn; c_wp_ext

/-- Mirror of `Objects/weakrefobject.c:543-553` (`proxy_unwrap`). -/
def c_Objects_weakrefobject_c_proxy_unwrap_L543_fn : CFunc :=
  { name := "proxy_unwrap"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 543
    lineEnd := 553
    params := ["obj"]
    body := (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))])) (.seq (.callAssign "referent" "_PyWeakref_GET_REF" [(.var "obj")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "referent")])) (.ret (.int 0)) .nop) (.ret (.var "referent")))) .nop) (.ret (.call "_Py_NewRef" [(.var "obj")]))) }

def c_Objects_weakrefobject_c_proxy_unwrap_L543_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → ((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1] (defaultCEnv "_PyWeakref_GET_REF" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_unwrap_L543_fn [a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → ((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1] (defaultCEnv "_PyWeakref_GET_REF" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_unwrap_L543_fn [a_obj] h = (defaultCEnv "_PyWeakref_GET_REF" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_unwrap_L543_fn [a_obj] h = (defaultCEnv "_Py_NewRef" [a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_unwrap_L543_thm : c_Objects_weakrefobject_c_proxy_unwrap_L543_spec := by unfold c_Objects_weakrefobject_c_proxy_unwrap_L543_spec c_Objects_weakrefobject_c_proxy_unwrap_L543_fn; c_wp_ext

/-- Mirror of `Objects/weakrefobject.c:965-976` (`PyWeakref_IsDead`). -/
def c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn : CFunc :=
  { name := "PyWeakref_IsDead"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 965
    lineEnd := 976
    params := ["ref"]
    body := (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/weakrefobject.c"), (.int 968)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.binop .or (.call "PyObject_TypeCheck" [(.var "ref"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))])))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected a weakref, got %T"), (.var "ref")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyWeakref_IS_DEAD" [(.var "ref")])))) }

def c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn [a_ref] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn [a_ref] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn [a_ref] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn [a_ref] h = (defaultCEnv "_PyWeakref_IS_DEAD" [a_ref] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_thm : c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_spec := by unfold c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_spec c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_fn; c_wp_ext

/-- Mirror of `Objects/weakrefobject.c:979-993` (`PyWeakref_GetRef`). -/
def c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn : CFunc :=
  { name := "PyWeakref_GetRef"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 979
    lineEnd := 993
    params := ["ref", "pobj"]
    body := (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/weakrefobject.c"), (.int 983)])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.unop .not (.binop .or (.call "PyObject_TypeCheck" [(.var "ref"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))])))) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected a weakref")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "_PyWeakref_GET_REF" [(.var "ref")])) (.ret (.binop .ne (.unop .deref (.var "pobj")) (.int 0)))))) }

def c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal) (a_pobj : CVal),
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn [a_ref, a_pobj] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn [a_ref, a_pobj] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn [a_ref, a_pobj] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_ref (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn [a_ref, a_pobj] h = (evalBinOp .ne (evalUnOp .deref a_pobj) (CVal.int 0))))

theorem c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_thm : c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_spec := by unfold c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_spec c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_fn; c_wp_ext

/-- Mirror of `Objects/weakrefobject.c:997-1010` (`PyWeakref_GetObject`). -/
def c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_fn : CFunc :=
  { name := "PyWeakref_GetObject"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 997
    lineEnd := 1010
    params := ["ref"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "ref") (.int 0)) (.unop .not (.binop .or (.call "PyObject_TypeCheck" [(.var "ref"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "ref"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))]))))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/weakrefobject.c"), (.int 1001)])) (.ret (.int 0))) .nop) (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "obj")))))) }

def c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .or (evalBinOp .eq a_ref (CVal.int 0)) (evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1))))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_fn [a_ref] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_ref (CVal.int 0)) (evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1))))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [a_ref] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_fn [a_ref] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .or (evalBinOp .eq a_ref (CVal.int 0)) (evalUnOp .not (evalBinOp .or (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).1))))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [a_ref] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_fn [a_ref] h = (defaultCEnv "_PyWeakref_GET_REF" [a_ref] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_ref, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_ref, (evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_thm : c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_spec := by unfold c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_spec c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:1367-1373` (`cleanup_runtime_offsets`). -/
def c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_fn : CFunc :=
  { name := "cleanup_runtime_offsets"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1367
    lineEnd := 1373
    params := ["offsets"]
    body := (.ifElse (.binop .ne (.field (.field (.var "offsets") "handle") "pid") (.int 0)) (.seq (.exprStmt (.call "_Py_RemoteDebug_ClearCache" [(.unop .addr (.field (.var "offsets") "handle"))])) (.exprStmt (.call "_Py_RemoteDebug_CleanupProcHandle" [(.unop .addr (.field (.var "offsets") "handle"))]))) .nop) }

def c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_spec : Prop :=
  ∀ (h : CHeap) (o_offsets : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_offsets "handle") "pid") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_fn [(CVal.ptr o_offsets)] h).fields = ((defaultCEnv "_Py_RemoteDebug_CleanupProcHandle" [(evalUnOp .addr ((defaultCEnv "_Py_RemoteDebug_ClearCache" [(evalUnOp .addr (h.fields o_offsets "handle"))] h).2.fields o_offsets "handle"))] (defaultCEnv "_Py_RemoteDebug_ClearCache" [(evalUnOp .addr (h.fields o_offsets "handle"))] h).2).2).fields ∧ (callCFuncHeap c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_fn [(CVal.ptr o_offsets)] h).exc = ((defaultCEnv "_Py_RemoteDebug_CleanupProcHandle" [(evalUnOp .addr ((defaultCEnv "_Py_RemoteDebug_ClearCache" [(evalUnOp .addr (h.fields o_offsets "handle"))] h).2.fields o_offsets "handle"))] (defaultCEnv "_Py_RemoteDebug_ClearCache" [(evalUnOp .addr (h.fields o_offsets "handle"))] h).2).2).exc)) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_offsets "handle") "pid") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_fn [(CVal.ptr o_offsets)] h) = h))

theorem c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_thm : c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_spec := by unfold c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_spec c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:1475-1481` (`_remote_debugging_GCMonitor_get_gc_stats_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_fn : CFunc :=
  { name := "_remote_debugging_GCMonitor_get_gc_stats_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1475
    lineEnd := 1481
    params := ["self", "all_interpreters"]
    body := (.seq (.callAssign "st" "RemoteDebugging_GetStateFromType" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ret (.call "get_gc_stats" [(.unop .addr (.field (.var "self") "offsets")), (.var "all_interpreters"), (.field (.var "st") "GCStatsInfo_Type")]))) }

def c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_all_interpreters : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_fn [(CVal.ptr o_self), a_all_interpreters] h = (defaultCEnv "get_gc_stats" [(evalUnOp .addr ((defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2.fields o_self "offsets")), a_all_interpreters, (fieldVal (defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2 (defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).1 "GCStatsInfo_Type")] (defaultCEnv "RemoteDebugging_GetStateFromType" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h).2).2).1

theorem c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_thm : c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_spec c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:1941-1963` (`_remote_debugging_BinaryWriter___exit___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter___exit___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1941
    lineEnd := 1963
    params := ["self", "exc_type", "exc_val", "exc_tb"]
    body := (.seq (.ifElse (.field (.var "self") "writer") (.ifElse (.binop .ne (.field (.field (.var "self") "writer") "state") (.int 2)) (.ifElse (.binop .lt (.call "binary_writer_finalize_and_cache" [(.var "self")]) (.int 0)) (.seq (.ifElse (.field (.var "self") "writer") (.seq (.exprStmt (.call "binary_writer_destroy" [(.field (.var "self") "writer")])) (.assignField (.var "self") "writer" (.int 0))) .nop) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "binary_writer_destroy" [(.field (.var "self") "writer")])) (.assignField (.var "self") "writer" (.int 0)))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_exc_type : CVal) (a_exc_val : CVal) (a_exc_tb : CVal),
    (((h.fields o_self "writer")).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = true → ((evalBinOp .lt (defaultCEnv "binary_writer_finalize_and_cache" [(CVal.ptr o_self)] h).1 (CVal.int 0))).truthy = true → (((defaultCEnv "binary_writer_finalize_and_cache" [(CVal.ptr o_self)] h).2.fields o_self "writer")).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn [(CVal.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (CVal.int 0))) ∧
    (((h.fields o_self "writer")).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = true → ((evalBinOp .lt (defaultCEnv "binary_writer_finalize_and_cache" [(CVal.ptr o_self)] h).1 (CVal.int 0))).truthy = true → (((defaultCEnv "binary_writer_finalize_and_cache" [(CVal.ptr o_self)] h).2.fields o_self "writer")).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn [(CVal.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (CVal.int 0))) ∧
    (((h.fields o_self "writer")).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = true → ((evalBinOp .lt (defaultCEnv "binary_writer_finalize_and_cache" [(CVal.ptr o_self)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn [(CVal.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((h.fields o_self "writer")).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_self "writer") "state") (CVal.int 2))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn [(CVal.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((h.fields o_self "writer")).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn [(CVal.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (evalUnOp .addr (CVal.bool false))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/module.c:2076-2090` (`_remote_debugging_BinaryReader___init___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader___init___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2076
    lineEnd := 2090
    params := ["self", "filename"]
    body := (.seq (.ifElse (.field (.var "self") "reader") (.exprStmt (.call "binary_reader_close" [(.field (.var "self") "reader")])) .nop) (.seq (.assignField (.var "self") "reader" (.call "binary_reader_open" [(.var "filename")])) (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_filename : CVal),
    (((h.fields o_self "reader")).truthy = true → ((evalUnOp .not (((defaultCEnv "binary_reader_open" [a_filename] (defaultCEnv "binary_reader_close" [(h.fields o_self "reader")] h).2).2.setField o_self "reader" (defaultCEnv "binary_reader_open" [a_filename] (defaultCEnv "binary_reader_close" [(h.fields o_self "reader")] h).2).1).fields o_self "reader"))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((h.fields o_self "reader")).truthy = true → ((evalUnOp .not (((defaultCEnv "binary_reader_open" [a_filename] (defaultCEnv "binary_reader_close" [(h.fields o_self "reader")] h).2).2.setField o_self "reader" (defaultCEnv "binary_reader_open" [a_filename] (defaultCEnv "binary_reader_close" [(h.fields o_self "reader")] h).2).1).fields o_self "reader"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h = (CVal.int 0))) ∧
    (((h.fields o_self "reader")).truthy = false → ((evalUnOp .not (((defaultCEnv "binary_reader_open" [a_filename] h).2.setField o_self "reader" (defaultCEnv "binary_reader_open" [a_filename] h).1).fields o_self "reader"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h).fields o_self "reader" = (defaultCEnv "binary_reader_open" [a_filename] h).1 ∧ (∀ f' : String, f' ≠ "reader" → (callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((h.fields o_self "reader")).truthy = false → ((evalUnOp .not (((defaultCEnv "binary_reader_open" [a_filename] h).2.setField o_self "reader" (defaultCEnv "binary_reader_open" [a_filename] h).1).fields o_self "reader"))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h).fields o_self "reader" = (defaultCEnv "binary_reader_open" [a_filename] h).1 ∧ (∀ f' : String, f' ≠ "reader" → (callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn [(CVal.ptr o_self), a_filename] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_fn; c_wp_ext

/-- Mirror of `Modules/main.c:832-853` (`Py_RunMain`). -/
def c_Modules_main_c_Py_RunMain_L832_fn : CFunc :=
  { name := "Py_RunMain"
    pyFile := "Modules/main.c"
    lineStart := 832
    lineEnd := 853
    params := []
    body := (.seq (.assignLocal "exitcode" (.int 0)) (.seq (.assignField (.field (.var "_PyRuntime") "signals") "unhandled_keyboard_interrupt" (.int 0)) (.seq (.exprStmt (.call "pymain_run_python" [(.unop .addr (.var "exitcode"))])) (.seq (.ifElse (.binop .lt (.call "Py_FinalizeEx" []) (.int 0)) (.assignLocal "exitcode" (.int 120)) .nop) (.seq (.exprStmt (.call "pymain_free" [])) (.seq (.ifElse (.field (.field (.var "_PyRuntime") "signals") "unhandled_keyboard_interrupt") (.callAssign "exitcode" "exit_sigint" []) .nop) (.ret (.var "exitcode")))))))) }

def c_Modules_main_c_Py_RunMain_L832_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .lt (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).1 (CVal.int 0))).truthy = true → ((fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 (fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 CVal.null "signals") "unhandled_keyboard_interrupt")).truthy = true → (callCFuncRet c_Modules_main_c_Py_RunMain_L832_fn [] h = (defaultCEnv "exit_sigint" [] (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).1 (CVal.int 0))).truthy = true → ((fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 (fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 CVal.null "signals") "unhandled_keyboard_interrupt")).truthy = false → (callCFuncRet c_Modules_main_c_Py_RunMain_L832_fn [] h = (CVal.int 120))) ∧
    (((evalBinOp .lt (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).1 (CVal.int 0))).truthy = false → ((fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 (fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 CVal.null "signals") "unhandled_keyboard_interrupt")).truthy = true → (callCFuncRet c_Modules_main_c_Py_RunMain_L832_fn [] h = (defaultCEnv "exit_sigint" [] (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).1 (CVal.int 0))).truthy = false → ((fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 (fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "Py_FinalizeEx" [] (defaultCEnv "pymain_run_python" [(evalUnOp .addr (CVal.int 0))] (setFieldVal h (fieldVal h CVal.null "signals") "unhandled_keyboard_interrupt" (CVal.int 0))).2).2).2 CVal.null "signals") "unhandled_keyboard_interrupt")).truthy = false → (callCFuncRet c_Modules_main_c_Py_RunMain_L832_fn [] h = (CVal.int 0)))

theorem c_Modules_main_c_Py_RunMain_L832_thm : c_Modules_main_c_Py_RunMain_L832_spec := by unfold c_Modules_main_c_Py_RunMain_L832_spec c_Modules_main_c_Py_RunMain_L832_fn; c_wp_ext

/-- Mirror of `Modules/main.c:857-869` (`pymain_main`). -/
def c_Modules_main_c_pymain_main_L857_fn : CFunc :=
  { name := "pymain_main"
    pyFile := "Modules/main.c"
    lineStart := 857
    lineEnd := 869
    params := ["args"]
    body := (.seq (.callAssign "status" "pymain_init" [(.var "args")]) (.seq (.ifElse (.binop .eq (.field (.var "status") "_type") (.int 2)) (.seq (.exprStmt (.call "pymain_free" [])) (.ret (.field (.var "status") "exitcode"))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.exprStmt (.call "pymain_exit_error" [(.var "status")])) .nop) (.ret (.call "Py_RunMain" []))))) }

def c_Modules_main_c_pymain_main_L857_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "pymain_init" [a_args] h).2 (defaultCEnv "pymain_init" [a_args] h).1 "_type") (CVal.int 2))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_main_L857_fn [a_args] h = (fieldVal (defaultCEnv "pymain_free" [] (defaultCEnv "pymain_init" [a_args] h).2).2 (defaultCEnv "pymain_init" [a_args] h).1 "exitcode"))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "pymain_init" [a_args] h).2 (defaultCEnv "pymain_init" [a_args] h).1 "_type") (CVal.int 2))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "pymain_init" [a_args] h).2 (defaultCEnv "pymain_init" [a_args] h).1 "_type") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_main_c_pymain_main_L857_fn [a_args] h = (defaultCEnv "Py_RunMain" [] (defaultCEnv "pymain_exit_error" [(defaultCEnv "pymain_init" [a_args] h).1] (defaultCEnv "pymain_init" [a_args] h).2).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "pymain_init" [a_args] h).2 (defaultCEnv "pymain_init" [a_args] h).1 "_type") (CVal.int 2))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "pymain_init" [a_args] h).2 (defaultCEnv "pymain_init" [a_args] h).1 "_type") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_main_c_pymain_main_L857_fn [a_args] h = (defaultCEnv "Py_RunMain" [] (defaultCEnv "pymain_init" [a_args] h).2).1))

theorem c_Modules_main_c_pymain_main_L857_thm : c_Modules_main_c_pymain_main_L857_spec := by unfold c_Modules_main_c_pymain_main_L857_spec c_Modules_main_c_pymain_main_L857_fn; c_wp_ext

/-- Mirror of `Objects/call.c:25-71` (`_Py_CheckFunctionResult`). -/
def c_Objects_call_c__Py_CheckFunctionResult_L25_fn : CFunc :=
  { name := "_Py_CheckFunctionResult"
    pyFile := "Objects/call.c"
    lineStart := 25
    lineEnd := 71
    params := ["tstate", "callable", "result", "where"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.seq (.ifElse (.var "callable") (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "%R returned NULL without setting an exception"), (.var "callable")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "%s returned NULL without setting an exception"), (.var "where")]))) (.ret (.int 0))) .nop) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.ifElse (.var "callable") (.exprStmt (.call "_PyErr_FormatFromCauseTstate" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "%R returned a result with an exception set"), (.var "callable")])) (.exprStmt (.call "_PyErr_FormatFromCauseTstate" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "%s returned a result with an exception set"), (.var "where")]))) (.ret (.int 0)))) .nop)) (.ret (.var "result")))) }

def c_Objects_call_c__Py_CheckFunctionResult_L25_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_result : CVal) (a_where : CVal),
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [a_tstate] h).1)).truthy = true → (a_callable).truthy = true → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [a_tstate] h).1)).truthy = true → (a_callable).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [a_tstate] h).1)).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = a_result)) ∧
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = false → ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = true → (a_callable).truthy = true → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = false → ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = true → (a_callable).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_result (CVal.int 0))).truthy = false → ((defaultCEnv "_PyErr_Occurred" [a_tstate] h).1).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckFunctionResult_L25_fn [a_tstate, a_callable, a_result, a_where] h = a_result))

theorem c_Objects_call_c__Py_CheckFunctionResult_L25_thm : c_Objects_call_c__Py_CheckFunctionResult_L25_spec := by unfold c_Objects_call_c__Py_CheckFunctionResult_L25_spec c_Objects_call_c__Py_CheckFunctionResult_L25_fn; c_wp_ext

/-- Mirror of `Objects/call.c:333-367` (`_PyObject_Call`). -/
def c_Objects_call_c__PyObject_Call_L333_fn : CFunc :=
  { name := "_PyObject_Call"
    pyFile := "Objects/call.c"
    lineStart := 333
    lineEnd := 367
    params := ["tstate", "callable", "args", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "vector_func" "PyVectorcall_Function" [(.var "callable")]) (.ifElse (.binop .ne (.var "vector_func") (.int 0)) (.ret (.call "_PyVectorcall_Call" [(.var "tstate"), (.var "vector_func"), (.var "callable"), (.var "args"), (.var "kwargs")])) (.seq (.assignLocal "call" (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_call")) (.seq (.ifElse (.binop .eq (.var "call") (.int 0)) (.seq (.exprStmt (.call "object_is_not_callable" [(.var "tstate"), (.var "callable")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "_Py_EnterRecursiveCallTstate" [(.var "tstate"), (.str " while calling a Python object")]) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "indirect_call" [(.var "callable"), (.var "args"), (.var "kwargs")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.call "_Py_CheckFunctionResult" [(.var "tstate"), (.var "callable"), (.var "result"), (.int 0)])))))))))))) }

def c_Objects_call_c__PyObject_Call_L333_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalBinOp .ne (defaultCEnv "PyVectorcall_Function" [a_callable] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_Call_L333_fn [a_tstate, a_callable, a_args, a_kwargs] h = (defaultCEnv "_PyVectorcall_Call" [a_tstate, (defaultCEnv "PyVectorcall_Function" [a_callable] h).1, a_callable, a_args, a_kwargs] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "PyVectorcall_Function" [a_callable] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).1 "tp_call") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_Call_L333_fn [a_tstate, a_callable, a_args, a_kwargs] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "PyVectorcall_Function" [a_callable] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).1 "tp_call") (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2).1).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_Call_L333_fn [a_tstate, a_callable, a_args, a_kwargs] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "PyVectorcall_Function" [a_callable] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).1 "tp_call") (CVal.int 0))).truthy = false → ((defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2).1).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_Call_L333_fn [a_tstate, a_callable, a_args, a_kwargs] h = (defaultCEnv "_Py_CheckFunctionResult" [a_tstate, a_callable, (defaultCEnv "indirect_call" [a_callable, a_args, a_kwargs] (defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2).2).1, (CVal.int 0)] (defaultCEnv "_Py_LeaveRecursiveCallTstate" [a_tstate] (defaultCEnv "indirect_call" [a_callable, a_args, a_kwargs] (defaultCEnv "_Py_EnterRecursiveCallTstate" [a_tstate, (CVal.str " while calling a Python object")] (defaultCEnv "_Py_TYPE_impl" [a_callable] (defaultCEnv "PyVectorcall_Function" [a_callable] h).2).2).2).2).2).1))

theorem c_Objects_call_c__PyObject_Call_L333_thm : c_Objects_call_c__PyObject_Call_L333_spec := by unfold c_Objects_call_c__PyObject_Call_L333_spec c_Objects_call_c__PyObject_Call_L333_fn; c_wp_ext

/-- Mirror of `Objects/call.c:402-418` (`_PyFunction_Vectorcall`). -/
def c_Objects_call_c__PyFunction_Vectorcall_L402_fn : CFunc :=
  { name := "_PyFunction_Vectorcall"
    pyFile := "Objects/call.c"
    lineStart := 402
    lineEnd := 418
    params := ["func", "stack", "nargsf", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "f" (.var "func")) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .band (.field (.field (.var "f") "func_code") "co_flags") (.int 1)) (.ret (.call "_PyEval_Vector" [(.var "tstate"), (.var "f"), (.int 0), (.var "stack"), (.var "nargs"), (.var "kwnames")])) (.ret (.call "_PyEval_Vector" [(.var "tstate"), (.var "f"), (.field (.var "f") "func_globals"), (.var "stack"), (.var "nargs"), (.var "kwnames")]))))))))) }

def c_Objects_call_c__PyFunction_Vectorcall_L402_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (a_stack : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (((evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2 ((defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2.fields o_func "func_code") "co_flags") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_call_c__PyFunction_Vectorcall_L402_fn [(CVal.ptr o_func), a_stack, a_nargsf, a_kwnames] h = (defaultCEnv "_PyEval_Vector" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).1, (CVal.ptr o_func), (CVal.int 0), a_stack, (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1, a_kwnames] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2).1)) ∧
    (((evalBinOp .band (fieldVal (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2 ((defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2.fields o_func "func_code") "co_flags") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_call_c__PyFunction_Vectorcall_L402_fn [(CVal.ptr o_func), a_stack, a_nargsf, a_kwnames] h = (defaultCEnv "_PyEval_Vector" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).1, (CVal.ptr o_func), ((defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2.fields o_func "func_globals"), a_stack, (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1, a_kwnames] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2).1))

theorem c_Objects_call_c__PyFunction_Vectorcall_L402_thm : c_Objects_call_c__PyFunction_Vectorcall_L402_spec := by unfold c_Objects_call_c__PyFunction_Vectorcall_L402_spec c_Objects_call_c__PyFunction_Vectorcall_L402_fn; c_wp_ext

/-- Mirror of `Objects/call.c:987-995` (`_PyStack_AsDict`). -/
def c_Objects_call_c__PyStack_AsDict_L987_fn : CFunc :=
  { name := "_PyStack_AsDict"
    pyFile := "Objects/call.c"
    lineStart := 987
    lineEnd := 995
    params := ["values", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "nkwargs" "PyTuple_GET_SIZE" [(.var "kwnames")]) (.ret (.call "_PyDict_FromItems" [(.unop .addr (.index (.field (.var "kwnames") "ob_item") (.int 0))), (.int 1), (.var "values"), (.int 1), (.var "nkwargs")])))) }

def c_Objects_call_c__PyStack_AsDict_L987_spec : Prop :=
  ∀ (h : CHeap) (a_values : CVal) (o_kwnames : Nat),
    callCFuncRet c_Objects_call_c__PyStack_AsDict_L987_fn [a_values, (CVal.ptr o_kwnames)] h = (defaultCEnv "_PyDict_FromItems" [(evalUnOp .addr (indexVal (defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] h).2 ((defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] h).2.fields o_kwnames "ob_item") (CVal.int 0))), (CVal.int 1), a_values, (CVal.int 1), (defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] h).1] (defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] h).2).1

theorem c_Objects_call_c__PyStack_AsDict_L987_thm : c_Objects_call_c__PyStack_AsDict_L987_spec := by unfold c_Objects_call_c__PyStack_AsDict_L987_spec c_Objects_call_c__PyStack_AsDict_L987_fn; c_wp_ext

/-- Mirror of `Objects/odictobject.c:598-615` (`_odict_get_index`). -/
def c_Objects_odictobject_c__odict_get_index_L598_fn : CFunc :=
  { name := "_odict_get_index"
    pyFile := "Objects/odictobject.c"
    lineStart := 598
    lineEnd := 615
    params := ["od", "key", "hash"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "keys" (.field (.var "od") "ma_keys")) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "od") "od_resize_sentinel") (.var "keys")) (.binop .ne (.field (.var "od") "od_fast_nodes_size") (.binop .shl (.int 1) (.field (.var "keys") "dk_log2_size")))) (.seq (.callAssign "resize_res" "_odict_resize" [(.var "od")]) (.ifElse (.binop .lt (.var "resize_res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ret (.call "_odict_get_index_raw" [(.var "od"), (.var "key"), (.var "hash")]))))) }

def c_Objects_odictobject_c__odict_get_index_L598_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (a_key : CVal) (a_hash : CVal),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_od "od_resize_sentinel") (h.fields o_od "ma_keys")) (evalBinOp .ne (h.fields o_od "od_fast_nodes_size") (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size"))))).truthy = true → ((evalBinOp .lt (defaultCEnv "_odict_resize" [(CVal.ptr o_od)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__odict_get_index_L598_fn [(CVal.ptr o_od), a_key, a_hash] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_od "od_resize_sentinel") (h.fields o_od "ma_keys")) (evalBinOp .ne (h.fields o_od "od_fast_nodes_size") (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size"))))).truthy = true → ((evalBinOp .lt (defaultCEnv "_odict_resize" [(CVal.ptr o_od)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c__odict_get_index_L598_fn [(CVal.ptr o_od), a_key, a_hash] h = (defaultCEnv "_odict_get_index_raw" [(CVal.ptr o_od), a_key, a_hash] (defaultCEnv "_odict_resize" [(CVal.ptr o_od)] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_od "od_resize_sentinel") (h.fields o_od "ma_keys")) (evalBinOp .ne (h.fields o_od "od_fast_nodes_size") (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size"))))).truthy = false → (callCFuncRet c_Objects_odictobject_c__odict_get_index_L598_fn [(CVal.ptr o_od), a_key, a_hash] h = (defaultCEnv "_odict_get_index_raw" [(CVal.ptr o_od), a_key, a_hash] h).1))

theorem c_Objects_odictobject_c__odict_get_index_L598_thm : c_Objects_odictobject_c__odict_get_index_L598_spec := by unfold c_Objects_odictobject_c__odict_get_index_L598_spec c_Objects_odictobject_c__odict_get_index_L598_fn; c_wp_ext

/-- Mirror of `Modules/_lzmamodule.c:609-623` (`_lzma_LZMACompressor_compress_impl`). -/
def c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn : CFunc :=
  { name := "_lzma_LZMACompressor_compress_impl"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 609
    lineEnd := 623
    params := ["self", "data"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "flushed") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Compressor has been flushed")])) (.callAssign "result" "compress" [(.var "self"), (.field (.var "data") "buf"), (.field (.var "data") "len"), (.int 0)])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (defaultCEnv "compress" [(CVal.ptr o_self), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "buf"), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "len"), (CVal.int 0)] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1))

theorem c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_thm : c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_spec := by unfold c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_spec c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_fn; c_wp_ext

/-- Mirror of `Modules/_lzmamodule.c:636-650` (`_lzma_LZMACompressor_flush_impl`). -/
def c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn : CFunc :=
  { name := "_lzma_LZMACompressor_flush_impl"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 636
    lineEnd := 650
    params := ["self"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "flushed") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Repeated call to flush()")])) (.seq (.assignField (.var "self") "flushed" (.int 1)) (.callAssign "result" "compress" [(.var "self"), (.int 0), (.int 0), (.int 3)]))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "flushed")).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn [(CVal.ptr o_self)] h = (defaultCEnv "compress" [(CVal.ptr o_self), (CVal.int 0), (CVal.int 0), (CVal.int 3)] ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.setField o_self "flushed" (CVal.int 1))).1))

theorem c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_thm : c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_spec := by unfold c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_spec c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_fn; c_wp_ext

/-- Mirror of `Modules/_lzmamodule.c:653-674` (`Compressor_init_xz`). -/
def c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn : CFunc :=
  { name := "Compressor_init_xz"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 653
    lineEnd := 674
    params := ["state", "lzs", "check", "preset", "filterspecs"]
    body := (.seq (.ifElse (.binop .eq (.var "filterspecs") (.unop .addr (.opaque "Py_None" []))) (.callAssign "lzret" "lzma_easy_encoder" [(.var "lzs"), (.var "preset"), (.var "check")]) (.seq (.ifElse (.binop .eq (.call "parse_filter_chain_spec" [(.var "state"), (.var "filters"), (.var "filterspecs")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "lzret" "lzma_stream_encoder" [(.var "lzs"), (.var "filters"), (.var "check")]) (.exprStmt (.call "free_filter_chain" [(.var "filters")]))))) (.ifElse (.call "catch_lzma_error" [(.var "state"), (.var "lzret")]) (.ret (.unop .neg (.int 1))) (.ret (.int 0)))) }

def c_Modules__lzmamodule_c_Compressor_init_xz_L653_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_lzs : CVal) (a_check : CVal) (a_preset : CVal) (a_filterspecs : CVal),
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_easy_encoder" [a_lzs, a_preset, a_check] h).1] (defaultCEnv "lzma_easy_encoder" [a_lzs, a_preset, a_check] h).2).1).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn [a_state, a_lzs, a_check, a_preset, a_filterspecs] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_easy_encoder" [a_lzs, a_preset, a_check] h).1] (defaultCEnv "lzma_easy_encoder" [a_lzs, a_preset, a_check] h).2).1).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn [a_state, a_lzs, a_check, a_preset, a_filterspecs] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn [a_state, a_lzs, a_check, a_preset, a_filterspecs] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_stream_encoder" [a_lzs, CVal.null, a_check] (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [CVal.null] (defaultCEnv "lzma_stream_encoder" [a_lzs, CVal.null, a_check] (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn [a_state, a_lzs, a_check, a_preset, a_filterspecs] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_stream_encoder" [a_lzs, CVal.null, a_check] (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [CVal.null] (defaultCEnv "lzma_stream_encoder" [a_lzs, CVal.null, a_check] (defaultCEnv "parse_filter_chain_spec" [a_state, CVal.null, a_filterspecs] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn [a_state, a_lzs, a_check, a_preset, a_filterspecs] h = (CVal.int 0)))

theorem c_Modules__lzmamodule_c_Compressor_init_xz_L653_thm : c_Modules__lzmamodule_c_Compressor_init_xz_L653_spec := by unfold c_Modules__lzmamodule_c_Compressor_init_xz_L653_spec c_Modules__lzmamodule_c_Compressor_init_xz_L653_fn; c_wp_ext

/-- Mirror of `Modules/_lzmamodule.c:1132-1145` (`_lzma_LZMADecompressor_decompress_impl`). -/
def c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn : CFunc :=
  { name := "_lzma_LZMADecompressor_decompress_impl"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1132
    lineEnd := 1145
    params := ["self", "data", "max_length"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.field (.var "self") "eof") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_EOFError"), (.str "Already at end of stream")])) (.callAssign "result" "decompress" [(.var "self"), (.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "max_length")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))) }

def c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat) (a_max_length : CVal),
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "eof")).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h = (CVal.int 0))) ∧
    ((((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "eof")).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn [(CVal.ptr o_self), (CVal.ptr o_data), a_max_length] h = (defaultCEnv "decompress" [(CVal.ptr o_self), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "buf"), ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_data "len"), a_max_length] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1))

theorem c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_thm : c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_spec := by unfold c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_spec c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_fn; c_wp_ext

/-- Mirror of `Modules/faulthandler.c:224-240` (`faulthandler_dump_c_stack`). -/
def c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn : CFunc :=
  { name := "faulthandler_dump_c_stack"
    pyFile := "Modules/faulthandler.c"
    lineStart := 224
    lineEnd := 240
    params := ["fd"]
    body := (.seq (.assignLocal "reentrant" (.int 0)) (.seq (.ifElse (.var "reentrant") (.ret .void) .nop) (.seq (.assignLocal "reentrant" (.int 1)) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "faulthandler") "fatal_error") "c_stack") (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\n"), (.call "strlen" [(.str "\\n")])])) (.exprStmt (.call "_Py_DumpStack" [(.var "fd")]))) .nop) (.assignLocal "reentrant" (.int 0)))))) }

def c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal),
    (((CVal.int 0)).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn [a_fd] h = CVal.void)) ∧
    (((CVal.int 0)).truthy = false → ((fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "fatal_error") "c_stack")).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn [a_fd] h).fields = ((defaultCEnv "_Py_DumpStack" [a_fd] (defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "\\n"), (defaultCEnv "strlen" [(CVal.str "\\n")] h).1] (defaultCEnv "strlen" [(CVal.str "\\n")] h).2).2).2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn [a_fd] h).exc = ((defaultCEnv "_Py_DumpStack" [a_fd] (defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "\\n"), (defaultCEnv "strlen" [(CVal.str "\\n")] h).1] (defaultCEnv "strlen" [(CVal.str "\\n")] h).2).2).2).exc)) ∧
    (((CVal.int 0)).truthy = false → ((fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "fatal_error") "c_stack")).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn [a_fd] h) = h))

theorem c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_thm : c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_spec := by unfold c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_spec c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_fn; c_wp_ext

/-- Mirror of `Modules/faulthandler.c:330-340` (`faulthandler_disable_fatal_handler`). -/
def c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_fn : CFunc :=
  { name := "faulthandler_disable_fatal_handler"
    pyFile := "Modules/faulthandler.c"
    lineStart := 330
    lineEnd := 340
    params := ["handler"]
    body := (.seq (.ifElse (.unop .not (.field (.var "handler") "enabled")) (.ret .void) .nop) (.seq (.assignField (.var "handler") "enabled" (.int 0)) (.exprStmt (.call "sigaction" [(.field (.var "handler") "signum"), (.unop .addr (.field (.var "handler") "previous")), (.int 0)])))) }

def c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_spec : Prop :=
  ∀ (h : CHeap) (o_handler : Nat),
    (((evalUnOp .not (h.fields o_handler "enabled"))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_fn [(CVal.ptr o_handler)] h = CVal.void)) ∧
    (((evalUnOp .not (h.fields o_handler "enabled"))).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_fn [(CVal.ptr o_handler)] h).fields = ((defaultCEnv "sigaction" [((h.setField o_handler "enabled" (CVal.int 0)).fields o_handler "signum"), (evalUnOp .addr ((h.setField o_handler "enabled" (CVal.int 0)).fields o_handler "previous")), (CVal.int 0)] (h.setField o_handler "enabled" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_fn [(CVal.ptr o_handler)] h).exc = ((defaultCEnv "sigaction" [((h.setField o_handler "enabled" (CVal.int 0)).fields o_handler "signum"), (evalUnOp .addr ((h.setField o_handler "enabled" (CVal.int 0)).fields o_handler "previous")), (CVal.int 0)] (h.setField o_handler "enabled" (CVal.int 0))).2).exc))

theorem c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_thm : c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_spec := by unfold c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_spec c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_fn; c_wp_ext

/-- Mirror of `Modules/faulthandler.c:668-676` (`faulthandler_disable_py_impl`). -/
def c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_fn : CFunc :=
  { name := "faulthandler_disable_py_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 668
    lineEnd := 676
    params := ["module"]
    body := (.seq (.ifElse (.unop .not (.field (.field (.field (.var "_PyRuntime") "faulthandler") "fatal_error") "enabled")) (.ret (.unop .addr (.bool false))) .nop) (.seq (.exprStmt (.call "faulthandler_disable" [])) (.ret (.unop .addr (.bool true))))) }

def c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "fatal_error") "enabled"))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_fn [a_module] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "fatal_error") "enabled"))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_fn [a_module] h = (evalUnOp .addr (CVal.bool true))))

theorem c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_thm : c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_spec := by unfold c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_spec c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:400-411` (`_codecs_utf_32_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_fn : CFunc :=
  { name := "_codecs_utf_32_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 400
    lineEnd := 411
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.int 0)) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF32Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 0)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 0)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_thm : c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_spec c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:422-433` (`_codecs_utf_32_le_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_fn : CFunc :=
  { name := "_codecs_utf_32_le_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 422
    lineEnd := 433
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.unop .neg (.int 1))) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF32Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_thm : c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_spec c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:444-455` (`_codecs_utf_32_be_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_fn : CFunc :=
  { name := "_codecs_utf_32_be_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 444
    lineEnd := 455
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.int 1)) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF32Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 1)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 1)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_thm : c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_spec c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:474-485` (`_codecs_utf_32_ex_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_fn : CFunc :=
  { name := "_codecs_utf_32_ex_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 474
    lineEnd := 485
    params := ["module", "data", "errors", "byteorder", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF32Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.seq (.ifElse (.binop .eq (.var "decoded") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "Nni"), (.var "decoded"), (.var "consumed"), (.var "byteorder")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_byteorder : CVal) (a_final : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_fn [a_module, (CVal.ptr o_data), a_errors, a_byteorder, a_final] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_fn [a_module, (CVal.ptr o_data), a_errors, a_byteorder, a_final] h = (defaultCEnv "Py_BuildValue" [(CVal.str "Nni"), (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len"), a_byteorder] (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1))

theorem c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_thm : c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_spec c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:496-505` (`_codecs_unicode_escape_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_fn : CFunc :=
  { name := "_codecs_unicode_escape_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 496
    lineEnd := 505
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "_PyUnicode_DecodeUnicodeEscapeStateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")])))) }

def c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_DecodeUnicodeEscapeStateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "_PyUnicode_DecodeUnicodeEscapeStateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_thm : c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_spec := by unfold c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_spec c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-perf-trampoline-c-PyUnstable-PerfTrampoline-SetPersistAfterFork-L607"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["PyUnstable_PerfTrampoline_SetPersistAfterFork"]
    statement := "PyUnstable_PerfTrampoline_SetPersistAfterFork satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/perf_trampoline.c:607-613"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_spec
    thm := some ``c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_SetPersistAfterFork_L607_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyPerfTrampoline-AfterFork-Child-L616"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyPerfTrampoline_AfterFork_Child"]
    statement := "_PyPerfTrampoline_AfterFork_Child satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/perf_trampoline.c:616-647"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_spec
    thm := some ``c_Python_perf_trampoline_c__PyPerfTrampoline_AfterFork_Child_L616_thm },
  { id := "c-wp-Python-pytime-c-PyTimeFraction-Mul-L180"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTimeFraction_Mul"]
    statement := "_PyTimeFraction_Mul satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:180-201"
    status := .proven
    prop := ``c_Python_pytime_c__PyTimeFraction_Mul_L180_spec
    thm := some ``c_Python_pytime_c__PyTimeFraction_Mul_L180_thm },
  { id := "c-wp-Python-pytime-c-pytime-round-L381"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_round"]
    statement := "pytime_round satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pytime.c:381-401"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_round_L381_spec
    thm := some ``c_Python_pytime_c_pytime_round_L381_thm },
  { id := "c-wp-Python-pytime-c-pytime-object-to-denominator-L453"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_object_to_denominator"]
    statement := "pytime_object_to_denominator satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/pytime.c:453-480"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_object_to_denominator_L453_spec
    thm := some ``c_Python_pytime_c_pytime_object_to_denominator_L453_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-cached-code-metadata-destroy-L163"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["cached_code_metadata_destroy"]
    statement := "cached_code_metadata_destroy satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_remote_debugging/module.c:163-171"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_spec
    thm := some ``c_Modules__remote_debugging_module_c_cached_code_metadata_destroy_L163_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-RemoteDebugging-GetStateFromObject-L190"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["RemoteDebugging_GetStateFromObject"]
    statement := "RemoteDebugging_GetStateFromObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:190-197"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_spec
    thm := some ``c_Modules__remote_debugging_module_c_RemoteDebugging_GetStateFromObject_L190_thm },
  { id := "c-wp-Objects-weakrefobject-c-insert-head-L319"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["insert_head"]
    statement := "insert_head satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:319-328"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_insert_head_L319_spec
    thm := some ``c_Objects_weakrefobject_c_insert_head_L319_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-unwrap-L543"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_unwrap"]
    statement := "proxy_unwrap satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:543-553"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_unwrap_L543_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_unwrap_L543_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-IsDead-L965"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyWeakref_IsDead"]
    statement := "PyWeakref_IsDead satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:965-976"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_spec
    thm := some ``c_Objects_weakrefobject_c_PyWeakref_IsDead_L965_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-GetRef-L979"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyWeakref_GetRef"]
    statement := "PyWeakref_GetRef satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:979-993"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_spec
    thm := some ``c_Objects_weakrefobject_c_PyWeakref_GetRef_L979_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-GetObject-L997"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyWeakref_GetObject"]
    statement := "PyWeakref_GetObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:997-1010"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_spec
    thm := some ``c_Objects_weakrefobject_c_PyWeakref_GetObject_L997_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-cleanup-runtime-offsets-L1367"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["cleanup_runtime_offsets"]
    statement := "cleanup_runtime_offsets satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1367-1373"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_spec
    thm := some ``c_Modules__remote_debugging_module_c_cleanup_runtime_offsets_L1367_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-GCMonitor-get-513f99-L1475"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_GCMonitor_get_gc_stats_impl"]
    statement := "_remote_debugging_GCMonitor_get_gc_stats_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:1475-1481"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor_get_gc_stats_impl_L1475_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-e-fdb4d2-L1941"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter___exit___impl"]
    statement := "_remote_debugging_BinaryWriter___exit___impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1941-1963"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___exit___impl_L1941_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-i-96fab0-L2076"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader___init___impl"]
    statement := "_remote_debugging_BinaryReader___init___impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2076-2090"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___init___impl_L2076_thm },
  { id := "c-wp-Modules-main-c-Py-RunMain-L832"
    pyFile := "Modules/main.c"
    pyFns := ["Py_RunMain"]
    statement := "Py_RunMain satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/main.c:832-853"
    status := .proven
    prop := ``c_Modules_main_c_Py_RunMain_L832_spec
    thm := some ``c_Modules_main_c_Py_RunMain_L832_thm },
  { id := "c-wp-Modules-main-c-pymain-main-L857"
    pyFile := "Modules/main.c"
    pyFns := ["pymain_main"]
    statement := "pymain_main satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/main.c:857-869"
    status := .proven
    prop := ``c_Modules_main_c_pymain_main_L857_spec
    thm := some ``c_Modules_main_c_pymain_main_L857_thm },
  { id := "c-wp-Objects-call-c-Py-CheckFunctionResult-L25"
    pyFile := "Objects/call.c"
    pyFns := ["_Py_CheckFunctionResult"]
    statement := "_Py_CheckFunctionResult satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/call.c:25-71"
    status := .proven
    prop := ``c_Objects_call_c__Py_CheckFunctionResult_L25_spec
    thm := some ``c_Objects_call_c__Py_CheckFunctionResult_L25_thm },
  { id := "c-wp-Objects-call-c-PyObject-Call-L333"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_Call"]
    statement := "_PyObject_Call satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/call.c:333-367"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_Call_L333_spec
    thm := some ``c_Objects_call_c__PyObject_Call_L333_thm },
  { id := "c-wp-Objects-call-c-PyFunction-Vectorcall-L402"
    pyFile := "Objects/call.c"
    pyFns := ["_PyFunction_Vectorcall"]
    statement := "_PyFunction_Vectorcall satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/call.c:402-418"
    status := .proven
    prop := ``c_Objects_call_c__PyFunction_Vectorcall_L402_spec
    thm := some ``c_Objects_call_c__PyFunction_Vectorcall_L402_thm },
  { id := "c-wp-Objects-call-c-PyStack-AsDict-L987"
    pyFile := "Objects/call.c"
    pyFns := ["_PyStack_AsDict"]
    statement := "_PyStack_AsDict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:987-995"
    status := .proven
    prop := ``c_Objects_call_c__PyStack_AsDict_L987_spec
    thm := some ``c_Objects_call_c__PyStack_AsDict_L987_thm },
  { id := "c-wp-Objects-odictobject-c-odict-get-index-L598"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_get_index"]
    statement := "_odict_get_index satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/odictobject.c:598-615"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_get_index_L598_spec
    thm := some ``c_Objects_odictobject_c__odict_get_index_L598_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-LZMACompressor-compress-impl-L609"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma_LZMACompressor_compress_impl"]
    statement := "_lzma_LZMACompressor_compress_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:609-623"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_spec
    thm := some ``c_Modules__lzmamodule_c__lzma_LZMACompressor_compress_impl_L609_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-LZMACompressor-flush-impl-L636"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma_LZMACompressor_flush_impl"]
    statement := "_lzma_LZMACompressor_flush_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:636-650"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_spec
    thm := some ``c_Modules__lzmamodule_c__lzma_LZMACompressor_flush_impl_L636_thm },
  { id := "c-wp-Modules-lzmamodule-c-Compressor-init-xz-L653"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["Compressor_init_xz"]
    statement := "Compressor_init_xz satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_lzmamodule.c:653-674"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_Compressor_init_xz_L653_spec
    thm := some ``c_Modules__lzmamodule_c_Compressor_init_xz_L653_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-LZMADecompressor-decompress-impl-L1132"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma_LZMADecompressor_decompress_impl"]
    statement := "_lzma_LZMADecompressor_decompress_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:1132-1145"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_spec
    thm := some ``c_Modules__lzmamodule_c__lzma_LZMADecompressor_decompress_impl_L1132_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-dump-c-stack-L224"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_dump_c_stack"]
    statement := "faulthandler_dump_c_stack satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:224-240"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_dump_c_stack_L224_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-disable-fatal-handler-L330"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_disable_fatal_handler"]
    statement := "faulthandler_disable_fatal_handler satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:330-340"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_disable_fatal_handler_L330_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-disable-py-impl-L668"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_disable_py_impl"]
    statement := "faulthandler_disable_py_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:668-676"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_disable_py_impl_L668_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-decode-impl-L400"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_decode_impl"]
    statement := "_codecs_utf_32_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:400-411"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_decode_impl_L400_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-le-decode-impl-L422"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_le_decode_impl"]
    statement := "_codecs_utf_32_le_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:422-433"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_le_decode_impl_L422_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-be-decode-impl-L444"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_be_decode_impl"]
    statement := "_codecs_utf_32_be_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:444-455"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_be_decode_impl_L444_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-ex-decode-impl-L474"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_ex_decode_impl"]
    statement := "_codecs_utf_32_ex_decode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:474-485"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_ex_decode_impl_L474_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-unicode-escape-decode-impl-L496"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_unicode_escape_decode_impl"]
    statement := "_codecs_unicode_escape_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:496-505"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_unicode_escape_decode_impl_L496_thm }
]

end PyLean.CWP.CWave22a
