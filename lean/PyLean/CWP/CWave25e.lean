import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/tracemalloc.c:1340-1360` (`PyTraceMalloc_Track`). -/
def c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_fn : CFunc :=
  { name := "PyTraceMalloc_Track"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1340
    lineEnd := 1360
    params := ["domain", "ptr", "size"]
    body := (.seq (.ifElse (.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing"))]) (.int 0)) (.ret (.unop .neg (.int 2))) .nop) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.callAssign "result" "tracemalloc_add_trace_unlocked" [(.var "domain"), (.var "ptr"), (.var "size")]) (.assignLocal "result" (.unop .neg (.int 2)))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.var "result")))))) }

def c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_fn [a_domain, a_ptr, a_size] h = (evalUnOp .neg (CVal.int 2))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "tracemalloc_add_trace_unlocked" [a_domain, a_ptr, a_size] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_fn [a_domain, a_ptr, a_size] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_fn [a_domain, a_ptr, a_size] h = (evalUnOp .neg (CVal.int 2)))))

theorem c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_thm : c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_spec := by unfold c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_spec c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1364-1385` (`PyTraceMalloc_Untrack`). -/
def c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_fn : CFunc :=
  { name := "PyTraceMalloc_Untrack"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1364
    lineEnd := 1385
    params := ["domain", "ptr"]
    body := (.seq (.ifElse (.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing"))]) (.int 0)) (.ret (.unop .neg (.int 2))) .nop) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.seq (.exprStmt (.call "tracemalloc_remove_trace_unlocked" [(.var "domain"), (.var "ptr")])) (.assignLocal "result" (.int 0))) (.assignLocal "result" (.unop .neg (.int 2)))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.var "result")))))) }

def c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_fn [a_domain, a_ptr] h = (evalUnOp .neg (CVal.int 2))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_fn [a_domain, a_ptr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → (callCFuncRet c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_fn [a_domain, a_ptr] h = (evalUnOp .neg (CVal.int 2)))))

theorem c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_thm : c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_spec := by unfold c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_spec c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1440-1457` (`_PyTraceMalloc_GetTraceback`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_fn : CFunc :=
  { name := "_PyTraceMalloc_GetTraceback"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1440
    lineEnd := 1457
    params := ["domain", "ptr"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.callAssign "traceback" "tracemalloc_get_traceback_unlocked" [(.var "domain"), (.var "ptr")]) (.seq (.ifElse (.var "traceback") (.seq (.exprStmt (.call "set_reentrant" [(.int 1)])) (.seq (.callAssign "result" "traceback_to_pyobject" [(.var "traceback"), (.int 0), (.int 0)]) (.exprStmt (.call "set_reentrant" [(.int 0)])))) (.callAssign "result" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.var "result")))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "tracemalloc_get_traceback_unlocked" [a_domain, a_ptr] s_1.2; let s_3 := defaultCEnv "set_reentrant" [(CVal.int 1)] s_2.2; let s_4 := defaultCEnv "traceback_to_pyobject" [s_2.1, (CVal.int 0), (CVal.int 0)] s_3.2; ((s_2.1).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_fn [a_domain, a_ptr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "tracemalloc_get_traceback_unlocked" [a_domain, a_ptr] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_fn [a_domain, a_ptr] h = s_3.1)))

theorem c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_thm : c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_spec c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1587-1604` (`_PyTraceMalloc_GetMemory`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_fn : CFunc :=
  { name := "_PyTraceMalloc_GetMemory"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1587
    lineEnd := 1604
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.seq (.callAssign "size" "_Py_hashtable_size" [(.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks")]) (.seq (.assignLocal "size" (.binop .add (.var "size") (.call "_Py_hashtable_size" [(.field (.field (.var "_PyRuntime") "tracemalloc") "filenames")]))) (.seq (.assignLocal "size" (.binop .add (.var "size") (.call "_Py_hashtable_size" [(.field (.field (.var "_PyRuntime") "tracemalloc") "traces")]))) (.exprStmt (.call "_Py_hashtable_foreach" [(.field (.field (.var "_PyRuntime") "tracemalloc") "domains"), (.var "tracemalloc_get_tracemalloc_memory_cb"), (.unop .addr (.var "size"))]))))) (.assignLocal "size" (.int 0))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.var "size"))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_hashtable_size" [(fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tracebacks")] s_1.2; let s_3 := defaultCEnv "_Py_hashtable_size" [(fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "filenames")] s_2.2; let s_4 := defaultCEnv "_Py_hashtable_size" [(fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "traces")] s_3.2; (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_fn [] h = (evalBinOp .add (evalBinOp .add s_2.1 s_3.1) s_4.1)))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_fn [] h = (CVal.int 0))))

theorem c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_thm : c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_spec c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1608-1623` (`_PyTraceMalloc_GetTracedMemory`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_fn : CFunc :=
  { name := "_PyTraceMalloc_GetTracedMemory"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1608
    lineEnd := 1623
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.seq (.assignLocal "traced" (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory")) (.assignLocal "peak" (.field (.field (.var "_PyRuntime") "tracemalloc") "peak_traced_memory"))) (.seq (.assignLocal "traced" (.int 0)) (.assignLocal "peak" (.int 0)))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.call "Py_BuildValue" [(.str "nn"), (.var "traced"), (.var "peak")]))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock"))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "nn"), (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "traced_memory"), (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "peak_traced_memory")] s_2.2; (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_fn [] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock"))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "nn"), (CVal.int 0), (CVal.int 0)] s_2.2; (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_fn [] h = s_3.1)))

theorem c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_thm : c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_spec c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:288-313` (`hashtable_compare_traceback`). -/
def c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel : Nat) : CFunc :=
  { name := "hashtable_compare_traceback"
    pyFile := "Python/tracemalloc.c"
    lineStart := 288
    lineEnd := 313
    params := ["key1", "key2"]
    body := (.seq (.assignLocal "traceback1" (.var "key1")) (.seq (.assignLocal "traceback2" (.var "key2")) (.seq (.ifElse (.binop .ne (.field (.var "traceback1") "nframe") (.field (.var "traceback2") "nframe")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "traceback1") "total_nframe") (.field (.var "traceback2") "total_nframe")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "traceback1") "nframe")) (.seq (.seq (.assignLocal "frame1" (.unop .addr (.index (.field (.var "traceback1") "frames") (.var "i")))) (.seq (.assignLocal "frame2" (.unop .addr (.index (.field (.var "traceback2") "frames") (.var "i")))) (.seq (.ifElse (.binop .ne (.field (.var "frame1") "lineno") (.field (.var "frame2") "lineno")) (.ret (.int 0)) .nop) (.ifElse (.binop .ne (.field (.var "frame1") "filename") (.field (.var "frame2") "filename")) (.ret (.int 0)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))))))) }

def c_Python_tracemalloc_c_hashtable_compare_traceback_L288_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_key1 : Nat) (o_key2 : Nat),
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = false → ((evalBinOp .ne (h.fields o_key1 "total_nframe") (h.fields o_key2 "total_nframe"))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = false → ((evalBinOp .ne (h.fields o_key1 "total_nframe") (h.fields o_key2 "total_nframe"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_key1 "nframe"))).truthy = false → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = false → ((evalBinOp .ne (h.fields o_key1 "total_nframe") (h.fields o_key2 "total_nframe"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_key1 "nframe"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key1 "frames") (CVal.int 0))) "lineno") (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key2 "frames") (CVal.int 0))) "lineno"))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = false → ((evalBinOp .ne (h.fields o_key1 "total_nframe") (h.fields o_key2 "total_nframe"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_key1 "nframe"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key1 "frames") (CVal.int 0))) "lineno") (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key2 "frames") (CVal.int 0))) "lineno"))).truthy = false → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key1 "frames") (CVal.int 0))) "filename") (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key2 "frames") (CVal.int 0))) "filename"))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_key1 "nframe") (h.fields o_key2 "nframe"))).truthy = false → ((evalBinOp .ne (h.fields o_key1 "total_nframe") (h.fields o_key2 "total_nframe"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_key1 "nframe"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key1 "frames") (CVal.int 0))) "lineno") (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key2 "frames") (CVal.int 0))) "lineno"))).truthy = false → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key1 "frames") (CVal.int 0))) "filename") (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_key2 "frames") (CVal.int 0))) "filename"))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_key1 "nframe"))).truthy = false → (callCFuncRet (c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn (fuel + 2)) [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (CVal.int 1)))

theorem c_Python_tracemalloc_c_hashtable_compare_traceback_L288_thm : c_Python_tracemalloc_c_hashtable_compare_traceback_L288_spec := by unfold c_Python_tracemalloc_c_hashtable_compare_traceback_L288_spec c_Python_tracemalloc_c_hashtable_compare_traceback_L288_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:364-387` (`traceback_hash`). -/
def c_Python_tracemalloc_c_traceback_hash_L364_fn (fuel : Nat) : CFunc :=
  { name := "traceback_hash"
    pyFile := "Python/tracemalloc.c"
    lineStart := 364
    lineEnd := 387
    params := ["traceback"]
    body := (.seq (.assignLocal "len" (.field (.var "traceback") "nframe")) (.seq (.assignLocal "mult" (.int 1000003)) (.seq (.assignLocal "x" (.int 3430008)) (.seq (.assignLocal "frame" (.field (.var "traceback") "frames")) (.seq (.whileLoop fuel (.binop .ge (.binop .sub (.var "len") (.int 1)) (.int 0)) (.seq (.callAssign "y" "Py_HashPointer" [(.field (.var "frame") "filename")]) (.seq (.assignLocal "y" (.binop .bxor (.var "y") (.field (.var "frame") "lineno"))) (.seq (.assignLocal "frame" (.binop .add (.var "frame") (.int 1))) (.seq (.assignLocal "x" (.binop .mul (.binop .bxor (.var "x") (.var "y")) (.var "mult"))) (.assignLocal "mult" (.binop .add (.var "mult") (.binop .add (.binop .add (.int 82520) (.var "len")) (.var "len"))))))))) (.seq (.assignLocal "x" (.binop .bxor (.var "x") (.field (.var "traceback") "total_nframe"))) (.seq (.assignLocal "x" (.binop .add (.var "x") (.int 97531))) (.ret (.var "x"))))))))) }

def c_Python_tracemalloc_c_traceback_hash_L364_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_traceback : Nat),
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_traceback "nframe") (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_tracemalloc_c_traceback_hash_L364_fn (fuel + 2)) [(CVal.ptr o_traceback)] h = (evalBinOp .add (evalBinOp .bxor (CVal.int 3430008) (h.fields o_traceback "total_nframe")) (CVal.int 97531))))

theorem c_Python_tracemalloc_c_traceback_hash_L364_thm : c_Python_tracemalloc_c_traceback_hash_L364_spec := by unfold c_Python_tracemalloc_c_traceback_hash_L364_spec c_Python_tracemalloc_c_traceback_hash_L364_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:522-538` (`tracemalloc_remove_trace_unlocked`). -/
def c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn : CFunc :=
  { name := "tracemalloc_remove_trace_unlocked"
    pyFile := "Python/tracemalloc.c"
    lineStart := 522
    lineEnd := 538
    params := ["domain", "ptr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")])) (.seq (.callAssign "traces" "tracemalloc_get_traces_table" [(.var "domain")]) (.seq (.ifElse (.unop .not (.var "traces")) (.ret .void) .nop) (.seq (.callAssign "trace" "_Py_hashtable_steal" [(.var "traces"), (.var "ptr")]) (.seq (.ifElse (.unop .not (.var "trace")) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.field (.var "trace") "size"))])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traced_memory" (.binop .sub (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.field (.var "trace") "size"))) (.exprStmt (.call "raw_free" [(.var "trace")]))))))))) }

def c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal),
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn [a_domain, a_ptr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; let s_2 := defaultCEnv "_Py_hashtable_steal" [s_1.1, a_ptr] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn [a_domain, a_ptr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; let s_2 := defaultCEnv "_Py_hashtable_steal" [s_1.1, a_ptr] s_1.2; let s_3 := defaultCEnv "raw_free" [s_2.1] (setFieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "traced_memory" (evalBinOp .sub (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "traced_memory") (fieldVal s_2.2 s_2.1 "size"))); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn [a_domain, a_ptr] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn [a_domain, a_ptr] h).exc = (s_3.2).exc)))

theorem c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_thm : c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_spec := by unfold c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_spec c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:730-751` (`tracemalloc_free`). -/
def c_Python_tracemalloc_c_tracemalloc_free_L730_fn : CFunc :=
  { name := "tracemalloc_free"
    pyFile := "Python/tracemalloc.c"
    lineStart := 730
    lineEnd := 751
    params := ["ctx", "ptr"]
    body := (.seq (.ifElse (.binop .eq (.var "ptr") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "alloc" (.var "ctx")) (.seq (.exprStmt (.call "free" [(.field (.var "alloc") "ctx"), (.var "ptr")])) (.seq (.ifElse (.call "get_reentrant" []) (.ret .void) .nop) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.exprStmt (.call "tracemalloc_remove_trace_unlocked" [(.int 0), (.var "ptr")])) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])))))))) }

def c_Python_tracemalloc_c_tracemalloc_free_L730_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_ptr : CVal),
    (((evalBinOp .eq a_ptr (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "get_reentrant" [] h; (((evalBinOp .eq a_ptr (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "get_reentrant" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "tracemalloc_remove_trace_unlocked" [(CVal.int 0), a_ptr] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "tables_lock"))] s_3.2; (((evalBinOp .eq a_ptr (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → ((callCFuncHeap c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "get_reentrant" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "tables_lock"))] s_2.2; (((evalBinOp .eq a_ptr (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_free_L730_fn [(CVal.ptr o_ctx), a_ptr] h).exc = (s_3.2).exc)))

theorem c_Python_tracemalloc_c_tracemalloc_free_L730_thm : c_Python_tracemalloc_c_tracemalloc_free_L730_spec := by unfold c_Python_tracemalloc_c_tracemalloc_free_L730_spec c_Python_tracemalloc_c_tracemalloc_free_L730_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:769-782` (`tracemalloc_clear_traces_unlocked`). -/
def c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_fn : CFunc :=
  { name := "tracemalloc_clear_traces_unlocked"
    pyFile := "Python/tracemalloc.c"
    lineStart := 769
    lineEnd := 782
    params := []
    body := (.seq (.exprStmt (.call "set_reentrant" [(.int 1)])) (.seq (.exprStmt (.call "_Py_hashtable_clear" [(.field (.field (.var "_PyRuntime") "tracemalloc") "traces")])) (.seq (.exprStmt (.call "_Py_hashtable_clear" [(.field (.field (.var "_PyRuntime") "tracemalloc") "domains")])) (.seq (.exprStmt (.call "_Py_hashtable_clear" [(.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks")])) (.seq (.exprStmt (.call "_Py_hashtable_clear" [(.field (.field (.var "_PyRuntime") "tracemalloc") "filenames")])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traced_memory" (.int 0)) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "peak_traced_memory" (.int 0)) (.exprStmt (.call "set_reentrant" [(.int 0)]))))))))) }

def c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "set_reentrant" [(CVal.int 1)] h; let s_2 := defaultCEnv "_Py_hashtable_clear" [(fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "traces")] s_1.2; let s_3 := defaultCEnv "_Py_hashtable_clear" [(fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "domains")] s_2.2; let s_4 := defaultCEnv "_Py_hashtable_clear" [(fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "tracebacks")] s_3.2; let s_5 := defaultCEnv "_Py_hashtable_clear" [(fieldVal s_4.2 (fieldVal s_4.2 CVal.null "tracemalloc") "filenames")] s_4.2; let s_6 := defaultCEnv "set_reentrant" [(CVal.int 0)] (setFieldVal (setFieldVal s_5.2 (fieldVal s_5.2 CVal.null "tracemalloc") "traced_memory" (CVal.int 0)) (fieldVal (setFieldVal s_5.2 (fieldVal s_5.2 CVal.null "tracemalloc") "traced_memory" (CVal.int 0)) CVal.null "tracemalloc") "peak_traced_memory" (CVal.int 0)); ((callCFuncHeap c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_fn [] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_fn [] h).exc = (s_6.2).exc))

theorem c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_thm : c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_spec := by unfold c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_spec c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:831-849` (`tracemalloc_deinit`). -/
def c_Python_tracemalloc_c_tracemalloc_deinit_L831_fn : CFunc :=
  { name := "tracemalloc_deinit"
    pyFile := "Python/tracemalloc.c"
    lineStart := 831
    lineEnd := 849
    params := []
    body := (.seq (.ifElse (.binop .ne (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "initialized") (.int 1)) (.ret .void) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "initialized" (.int 2)) (.seq (.exprStmt (.call "_PyTraceMalloc_Stop" [])) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.field (.var "_PyRuntime") "tracemalloc") "domains")])) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.field (.var "_PyRuntime") "tracemalloc") "traces")])) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks")])) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.field (.var "_PyRuntime") "tracemalloc") "filenames")])) (.seq (.exprStmt (.call "PyThread_tss_delete" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key"))])) (.seq (.exprStmt (.call "raw_free" [(.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback")])) (.assignField (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback" (.int 0))))))))))) }

def c_Python_tracemalloc_c_tracemalloc_deinit_L831_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "initialized") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_deinit_L831_fn [] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyTraceMalloc_Stop" [] (setFieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "initialized" (CVal.int 2)); let s_2 := defaultCEnv "_Py_hashtable_destroy" [(fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "domains")] s_1.2; let s_3 := defaultCEnv "_Py_hashtable_destroy" [(fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "traces")] s_2.2; let s_4 := defaultCEnv "_Py_hashtable_destroy" [(fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "tracebacks")] s_3.2; let s_5 := defaultCEnv "_Py_hashtable_destroy" [(fieldVal s_4.2 (fieldVal s_4.2 CVal.null "tracemalloc") "filenames")] s_4.2; let s_6 := defaultCEnv "PyThread_tss_delete" [(evalUnOp .addr (fieldVal s_5.2 (fieldVal s_5.2 CVal.null "tracemalloc") "reentrant_key"))] s_5.2; let s_7 := defaultCEnv "raw_free" [(fieldVal s_6.2 (fieldVal s_6.2 CVal.null "tracemalloc") "empty_traceback")] s_6.2; (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "initialized") (CVal.int 1))).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c_tracemalloc_deinit_L831_fn [] h).fields = ((setFieldVal s_7.2 (fieldVal s_7.2 CVal.null "tracemalloc") "empty_traceback" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_tracemalloc_deinit_L831_fn [] h).exc = ((setFieldVal s_7.2 (fieldVal s_7.2 CVal.null "tracemalloc") "empty_traceback" (CVal.int 0))).exc)))

theorem c_Python_tracemalloc_c_tracemalloc_deinit_L831_thm : c_Python_tracemalloc_c_tracemalloc_deinit_L831_spec := by unfold c_Python_tracemalloc_c_tracemalloc_deinit_L831_spec c_Python_tracemalloc_c_tracemalloc_deinit_L831_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:910-939` (`_PyTraceMalloc_Stop`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_fn : CFunc :=
  { name := "_PyTraceMalloc_Stop"
    pyFile := "Python/tracemalloc.c"
    lineStart := 910
    lineEnd := 939
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.unop .not (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret .void)) .nop) (.seq (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")), (.int 0)])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 0), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw"))])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 1), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "mem"))])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 2), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "obj"))])) (.seq (.exprStmt (.call "tracemalloc_clear_traces_unlocked" [])) (.seq (.exprStmt (.call "raw_free" [(.field (.field (.var "_PyRuntime") "tracemalloc") "traceback")])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traceback" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.exprStmt (.call "PyRefTracer_SetTracer" [(.int 0), (.int 0)])))))))))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; (((evalUnOp .not (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing"))).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_atomic_store_int_relaxed" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyMem_SetAllocator" [(CVal.int 0), (evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "tracemalloc") "allocators") "raw"))] s_2.2; let s_4 := defaultCEnv "PyMem_SetAllocator" [(CVal.int 1), (evalUnOp .addr (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "allocators") "mem"))] s_3.2; let s_5 := defaultCEnv "PyMem_SetAllocator" [(CVal.int 2), (evalUnOp .addr (fieldVal s_4.2 (fieldVal s_4.2 (fieldVal s_4.2 CVal.null "tracemalloc") "allocators") "obj"))] s_4.2; let s_6 := defaultCEnv "tracemalloc_clear_traces_unlocked" [] s_5.2; let s_7 := defaultCEnv "raw_free" [(fieldVal s_6.2 (fieldVal s_6.2 CVal.null "tracemalloc") "traceback")] s_6.2; let s_8 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_7.2 (fieldVal s_7.2 CVal.null "tracemalloc") "traceback" (CVal.int 0)) (fieldVal (setFieldVal s_7.2 (fieldVal s_7.2 CVal.null "tracemalloc") "traceback" (CVal.int 0)) CVal.null "tracemalloc") "tables_lock"))] (setFieldVal s_7.2 (fieldVal s_7.2 CVal.null "tracemalloc") "traceback" (CVal.int 0)); let s_9 := defaultCEnv "PyRefTracer_SetTracer" [(CVal.int 0), (CVal.int 0)] s_8.2; (((evalUnOp .not (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing"))).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_fn [] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_fn [] h).exc = (s_9.2).exc)))

theorem c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_thm : c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_spec c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1626-1633` (`_PyTraceMalloc_ResetPeak`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn : CFunc :=
  { name := "_PyTraceMalloc_ResetPeak"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1626
    lineEnd := 1633
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.assignField (.field (.var "_PyRuntime") "tracemalloc") "peak_traced_memory" (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory")) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])))) }

def c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "peak_traced_memory" (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "traced_memory")) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "peak_traced_memory" (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "traced_memory")) CVal.null "tracemalloc") "tables_lock"))] (setFieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "peak_traced_memory" (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "traced_memory")); (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn [] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn [] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "tables_lock"))] s_1.2; (((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn [] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn [] h).exc = (s_2.2).exc)))

theorem c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_thm : c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_spec c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:188-217` (`framelocalsproxy_getitem`). -/
def c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn : CFunc :=
  { name := "framelocalsproxy_getitem"
    pyFile := "Objects/frameobject.c"
    lineStart := 188
    lineEnd := 217
    params := ["self", "key"]
    body := (.seq (.assignLocal "frame" (.field (.var "self") "frame")) (.seq (.assignLocal "value" (.int 0)) (.seq (.callAssign "i" "framelocalsproxy_getkeyindex" [(.var "frame"), (.var "key"), (.int 1), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .eq (.var "i") (.unop .neg (.int 2))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ge (.var "i") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "value"))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "extra" (.field (.var "frame") "f_extra_locals")) (.seq (.ifElse (.binop .ne (.var "extra") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "extra"), (.var "key"), (.unop .addr (.var "value"))]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .ne (.var "value") (.int 0)) (.ret (.var "value")) .nop)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_KeyError"), (.str "local variable '%R' is not defined"), (.var "key")])) (.ret (.int 0))))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_getitem_L188_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals"), a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals"), a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_framelocalsproxy_getitem_L188_thm : c_Objects_frameobject_c_framelocalsproxy_getitem_L188_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_getitem_L188_spec c_Objects_frameobject_c_framelocalsproxy_getitem_L188_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:220-244` (`add_overwritten_fast_local`). -/
def c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel : Nat) : CFunc :=
  { name := "add_overwritten_fast_local"
    pyFile := "Objects/frameobject.c"
    lineStart := 220
    lineEnd := 244
    params := ["frame", "obj"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "frame") "f_overwritten_fast_locals") (.int 0)) (.assignLocal "new_size" (.int 1)) (.seq (.callAssign "size" "PyTuple_Size" [(.field (.var "frame") "f_overwritten_fast_locals")]) (.seq (.ifElse (.binop .eq (.var "size") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "new_size" (.binop .add (.var "size") (.int 1)))))) (.seq (.callAssign "new_tuple" "PyTuple_New" [(.var "new_size")]) (.seq (.ifElse (.binop .eq (.var "new_tuple") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.var "new_size") (.int 1))) (.seq (.seq (.assignLocal "o" (.index (.field (.field (.var "frame") "f_overwritten_fast_locals") "ob_item") (.var "i"))) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "new_tuple"), (.var "i"), (.call "_Py_NewRef" [(.var "o")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "new_tuple"), (.binop .sub (.var "new_size") (.int 1)), (.call "_Py_NewRef" [(.var "obj")])])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "frame") "f_overwritten_fast_locals"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "new_tuple")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0)))))))) }

def c_Objects_frameobject_c_add_overwritten_fast_local_L220_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_frame : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 1)] h; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 1)] h; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (CVal.int 1) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [(h.fields o_frame "f_overwritten_fast_locals")] h; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [(h.fields o_frame "f_overwritten_fast_locals")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [(h.fields o_frame "f_overwritten_fast_locals")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [(h.fields o_frame "f_overwritten_fast_locals")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq (h.fields o_frame "f_overwritten_fast_locals") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .sub (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn (fuel + 2)) [(CVal.ptr o_frame), a_obj] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_add_overwritten_fast_local_L220_thm : c_Objects_frameobject_c_add_overwritten_fast_local_L220_spec := by unfold c_Objects_frameobject_c_add_overwritten_fast_local_L220_spec c_Objects_frameobject_c_add_overwritten_fast_local_L220_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:421-451` (`framelocalsproxy_new`). -/
def c_Objects_frameobject_c_framelocalsproxy_new_L421_fn : CFunc :=
  { name := "framelocalsproxy_new"
    pyFile := "Objects/frameobject.c"
    lineStart := 421
    lineEnd := 451
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.binop .ne (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "FrameLocalsProxy expected 1 argument, got %zd"), (.call "PyTuple_GET_SIZE" [(.var "args")])])) (.ret (.int 0))) .nop) (.seq (.assignLocal "item" (.index (.field (.var "args") "ob_item") (.int 0))) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "PyFrame_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect frame, not %T"), (.var "item")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "frame" (.var "item")) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.binop .ne (.call "PyDict_Size" [(.var "kwds")]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "FrameLocalsProxy takes no keyword arguments")])) (.ret (.int 0))) .nop) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "frame" (.call "_Py_NewRef" [(.var "frame")])) (.ret (.var "self")))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_new_L421_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; (((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Size" [a_kwds] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Size" [a_kwds] s_2.2; let s_4 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(indexVal s_1.2 (s_1.2.fields o_args "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_Size" [a_kwds] s_2.2; let s_4 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .ne s_3.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_new_L421_fn [a_type, (CVal.ptr o_args), a_kwds] h = s_4.1)))

theorem c_Objects_frameobject_c_framelocalsproxy_new_L421_thm : c_Objects_frameobject_c_framelocalsproxy_new_L421_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_new_L421_spec c_Objects_frameobject_c_framelocalsproxy_new_L421_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:462-467` (`framelocalsproxy_visit`). -/
def c_Objects_frameobject_c_framelocalsproxy_visit_L462_fn : CFunc :=
  { name := "framelocalsproxy_visit"
    pyFile := "Objects/frameobject.c"
    lineStart := 462
    lineEnd := 467
    params := ["self", "visit", "arg"]
    body := (.seq (.assignLocal "proxy" (.var "self")) (.seq (.ifElse (.field (.var "proxy") "frame") (.seq (.callAssign "vret" "visit" [(.field (.var "proxy") "frame"), (.var "arg")]) (.ifElse (.var "vret") (.ret (.var "vret")) .nop)) .nop) (.ret (.int 0)))) }

def c_Objects_frameobject_c_framelocalsproxy_visit_L462_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_visit : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "visit" [(h.fields o_self "frame"), a_arg] h; (((h.fields o_self "frame")).truthy = true → (s_1.1).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_visit_L462_fn [(CVal.ptr o_self), a_visit, a_arg] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "visit" [(h.fields o_self "frame"), a_arg] h; (((h.fields o_self "frame")).truthy = true → (s_1.1).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_visit_L462_fn [(CVal.ptr o_self), a_visit, a_arg] h = (CVal.int 0)))) ∧
    (((h.fields o_self "frame")).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_visit_L462_fn [(CVal.ptr o_self), a_visit, a_arg] h = (CVal.int 0)))

theorem c_Objects_frameobject_c_framelocalsproxy_visit_L462_thm : c_Objects_frameobject_c_framelocalsproxy_visit_L462_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_visit_L462_spec c_Objects_frameobject_c_framelocalsproxy_visit_L462_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:674-691` (`framelocalsproxy_length`). -/
def c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel : Nat) : CFunc :=
  { name := "framelocalsproxy_length"
    pyFile := "Objects/frameobject.c"
    lineStart := 674
    lineEnd := 691
    params := ["self"]
    body := (.seq (.assignLocal "frame" (.field (.var "self") "frame")) (.seq (.callAssign "co" "_PyFrame_GetCode" [(.field (.var "frame") "f_frame")]) (.seq (.assignLocal "size" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "frame") "f_extra_locals") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "size" (.binop .add (.var "size") (.call "PyDict_Size" [(.field (.var "frame") "f_extra_locals")])))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nlocalsplus")) (.seq (.ifElse (.call "framelocalsproxy_hasval" [(.field (.var "frame") "f_frame"), (.var "co"), (.var "i")]) (.assignLocal "size" (.binop .add (.var "size") (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "size"))))))) }

def c_Objects_frameobject_c_framelocalsproxy_length_L674_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "PyDict_Size" [(fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals")] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalBinOp .add (CVal.int 0) s_2.1)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "PyDict_Size" [(fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals")] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_hasval" [(fieldVal s_2.2 (h.fields o_self "frame") "f_frame"), s_1.1, (CVal.int 0)] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = true → (s_3.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_3.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalBinOp .add (evalBinOp .add (CVal.int 0) s_2.1) (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "PyDict_Size" [(fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals")] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_hasval" [(fieldVal s_2.2 (h.fields o_self "frame") "f_frame"), s_1.1, (CVal.int 0)] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_3.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalBinOp .add (CVal.int 0) s_2.1)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "framelocalsproxy_hasval" [(fieldVal s_1.2 (h.fields o_self "frame") "f_frame"), s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalBinOp .add (CVal.int 0) (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_self "frame") "f_frame")] h; let s_2 := defaultCEnv "framelocalsproxy_hasval" [(fieldVal s_1.2 (h.fields o_self "frame") "f_frame"), s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c_framelocalsproxy_length_L674_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Objects_frameobject_c_framelocalsproxy_length_L674_thm : c_Objects_frameobject_c_framelocalsproxy_length_L674_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_length_L674_spec c_Objects_frameobject_c_framelocalsproxy_length_L674_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:1555-1578` (`explain_incompatible_stack`). -/
def c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn : CFunc :=
  { name := "explain_incompatible_stack"
    pyFile := "Objects/frameobject.c"
    lineStart := 1555
    lineEnd := 1578
    params := ["to_stack"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "to_stack") (.unop .neg (.int 1))) (.ret (.str "stack is too deep to analyze")) .nop) (.seq (.ifElse (.binop .eq (.var "to_stack") (.unop .neg (.int 2))) (.ret (.str "can't jump into an exception handler, or code may be unreachable")) .nop) (.seq (.callAssign "target_kind" "top_of_stack" [(.var "to_stack")]) (.switch (.var "target_kind") [(2, (.ret (.str "can't jump into an 'except' block as there's no exception"))), (5, (.ret (.str "can't jump into a re-raising block as there's no location"))), (3, .nop), (1, (.ret (.str "can't jump into the body of a for loop")))] (.exprStmt (.call "__builtin_unreachable" []))))))) }

def c_Objects_frameobject_c_explain_incompatible_stack_L1555_spec : Prop :=
  ∀ (h : CHeap) (a_to_stack : CVal),
    (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h = (CVal.str "stack is too deep to analyze"))) ∧
    (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h = (CVal.str "can't jump into an exception handler, or code may be unreachable"))) ∧
    (let s_1 := defaultCEnv "top_of_stack" [a_to_stack] h; (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = false → s_1.1 = CVal.int 2 → (callCFuncRet c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h = (CVal.str "can't jump into an 'except' block as there's no exception")))) ∧
    (let s_1 := defaultCEnv "top_of_stack" [a_to_stack] h; (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = false → s_1.1 = CVal.int 5 → (callCFuncRet c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h = (CVal.str "can't jump into a re-raising block as there's no location")))) ∧
    (let s_1 := defaultCEnv "top_of_stack" [a_to_stack] h; (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = false → s_1.1 = CVal.int 3 → ((callCFuncHeap c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "top_of_stack" [a_to_stack] h; (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = false → s_1.1 = CVal.int 1 → (callCFuncRet c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h = (CVal.str "can't jump into the body of a for loop")))) ∧
    (let s_1 := defaultCEnv "top_of_stack" [a_to_stack] h; let s_2 := defaultCEnv "__builtin_unreachable" [] s_1.2; (((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq a_to_stack (evalUnOp .neg (CVal.int 2)))).truthy = false → (∀ k ∈ [2, 5, 3, 1], s_1.1 ≠ CVal.int k) → ((callCFuncHeap c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn [a_to_stack] h).exc = (s_2.2).exc)))

theorem c_Objects_frameobject_c_explain_incompatible_stack_L1555_thm : c_Objects_frameobject_c_explain_incompatible_stack_L1555_spec := by unfold c_Objects_frameobject_c_explain_incompatible_stack_L1555_spec c_Objects_frameobject_c_explain_incompatible_stack_L1555_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:1874-1887` (`frame_trace_set_impl`). -/
def c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn : CFunc :=
  { name := "frame_trace_set_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1874
    lineEnd := 1887
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "value" (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "value") (.field (.var "self") "f_trace")) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "f_trace"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.field (.var "self") "f_trace_opcodes")) (.ret (.call "_PyEval_SetOpcodeTrace" [(.var "self"), (.int 1)])) .nop)) .nop) (.ret (.int 0)))) }

def c_Objects_frameobject_c_frame_trace_set_impl_L1874_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_self "f_trace")))] s_1.2; let s_3 := defaultCEnv "_PyEval_SetOpcodeTrace" [(CVal.ptr o_self), (CVal.int 1)] s_2.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .ne (CVal.int 0) (h.fields o_self "f_trace"))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (s_2.2.fields o_self "f_trace_opcodes"))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_self "f_trace")))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .ne (CVal.int 0) (h.fields o_self "f_trace"))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (s_2.2.fields o_self "f_trace_opcodes"))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .ne (CVal.int 0) (h.fields o_self "f_trace"))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_XNewRef" [a_value] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_self "f_trace")))] s_1.2; let s_3 := defaultCEnv "_PyEval_SetOpcodeTrace" [(CVal.ptr o_self), (CVal.int 1)] s_2.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .ne a_value (h.fields o_self "f_trace"))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (s_2.2.fields o_self "f_trace_opcodes"))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_XNewRef" [a_value] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_self "f_trace")))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .ne a_value (h.fields o_self "f_trace"))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (s_2.2.fields o_self "f_trace_opcodes"))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .ne a_value (h.fields o_self "f_trace"))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))

theorem c_Objects_frameobject_c_frame_trace_set_impl_L1874_thm : c_Objects_frameobject_c_frame_trace_set_impl_L1874_spec := by unfold c_Objects_frameobject_c_frame_trace_set_impl_L1874_spec c_Objects_frameobject_c_frame_trace_set_impl_L1874_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2046-2058` (`frame_repr`). -/
def c_Objects_frameobject_c_frame_repr_L2046_fn : CFunc :=
  { name := "frame_repr"
    pyFile := "Objects/frameobject.c"
    lineStart := 2046
    lineEnd := 2058
    params := ["op"]
    body := (.seq (.assignLocal "f" (.var "op")) (.seq (.seq (.callAssign "lineno" "PyFrame_GetLineNumber" [(.var "f")]) (.seq (.callAssign "code" "_PyFrame_GetCode" [(.field (.var "f") "f_frame")]) (.callAssign "result" "PyUnicode_FromFormat" [(.str "<frame at %p, file %R, line %d, code %S>"), (.var "f"), (.field (.var "code") "co_filename"), (.var "lineno"), (.field (.var "code") "co_name")]))) (.ret (.var "result")))) }

def c_Objects_frameobject_c_frame_repr_L2046_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyFrame_GetLineNumber" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [(s_1.2.fields o_op "f_frame")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<frame at %p, file %R, line %d, code %S>"), (CVal.ptr o_op), (fieldVal s_2.2 s_2.1 "co_filename"), s_1.1, (fieldVal s_2.2 s_2.1 "co_name")] s_2.2; (callCFuncRet c_Objects_frameobject_c_frame_repr_L2046_fn [(CVal.ptr o_op)] h = s_3.1))

theorem c_Objects_frameobject_c_frame_repr_L2046_thm : c_Objects_frameobject_c_frame_repr_L2046_spec := by unfold c_Objects_frameobject_c_frame_repr_L2046_spec c_Objects_frameobject_c_frame_repr_L2046_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2112-2129` (`_PyFrame_New_NoTrack`). -/
def c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_fn : CFunc :=
  { name := "_PyFrame_New_NoTrack"
    pyFile := "Objects/frameobject.c"
    lineStart := 2112
    lineEnd := 2129
    params := ["code"]
    body := (.seq (.assignLocal "slots" (.binop .add (.field (.var "code") "co_nlocalsplus") (.field (.var "code") "co_stacksize"))) (.seq (.callAssign "f" "_PyObject_GC_NewVar" [(.unop .addr (.var "PyFrame_Type")), (.var "slots")]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "f") "f_back" (.int 0)) (.seq (.assignField (.var "f") "f_trace" (.int 0)) (.seq (.assignField (.var "f") "f_trace_lines" (.int 1)) (.seq (.assignField (.var "f") "f_trace_opcodes" (.int 0)) (.seq (.assignField (.var "f") "f_lineno" (.int 0)) (.seq (.assignField (.var "f") "f_extra_locals" (.int 0)) (.seq (.assignField (.var "f") "f_locals_cache" (.int 0)) (.seq (.assignField (.var "f") "f_overwritten_fast_locals" (.int 0)) (.ret (.var "f"))))))))))))) }

def c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), (evalBinOp .add (h.fields o_code "co_nlocalsplus") (h.fields o_code "co_stacksize"))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_fn [(CVal.ptr o_code)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), (evalBinOp .add (h.fields o_code "co_nlocalsplus") (h.fields o_code "co_stacksize"))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_fn [(CVal.ptr o_code)] h = s_1.1)))

theorem c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_thm : c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_spec := by unfold c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_spec c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2173-2197` (`frame_init_get_vars`). -/
def c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel : Nat) : CFunc :=
  { name := "frame_init_get_vars"
    pyFile := "Objects/frameobject.c"
    lineStart := 2173
    lineEnd := 2197
    params := ["frame"]
    body := (.seq (.callAssign "co" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.assignLocal "lasti" (.binop .sub (.field (.var "frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.var "frame")]))) (.seq (.ifElse (.unop .not (.binop .and (.binop .and (.binop .lt (.var "lasti") (.int 0)) (.binop .eq (.field (.field (.call "_PyFrame_GetBytecode" [(.var "frame")]) "op") "code") (.int 58))) (.call "PyStackRef_FunctionCheck" [(.field (.var "frame") "f_funcobj")]))) (.ret .void) .nop) (.seq (.callAssign "func" "_PyFrame_GetFunction" [(.var "frame")]) (.seq (.assignLocal "closure" (.field (.var "func") "func_closure")) (.seq (.callAssign "offset" "PyUnstable_Code_GetFirstFree" [(.var "co")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nfreevars")) (.seq (.seq (.assignLocal "o" (.index (.field (.var "closure") "ob_item") (.var "i"))) (.assignIndex (.field (.var "frame") "localsplus") (.binop .add (.var "offset") (.var "i")) (.call "_PyStackRef_FromPyObjectNew" [(.var "o")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignField (.var "frame") "instr_ptr" (.call "_PyFrame_GetBytecode" [(.var "frame")]))))))))) }

def c_Objects_frameobject_c_frame_init_get_vars_L2173_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_frame : Nat),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FunctionCheck" [(s_3.2.fields o_frame "f_funcobj")] s_3.2; (((evalUnOp .not (evalBinOp .and (evalBinOp .and (evalBinOp .lt (evalBinOp .sub (s_1.2.fields o_frame "instr_ptr") s_2.1) (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "op") "code") (CVal.int 58))) s_4.1))).truthy = true → (callCFuncRet (c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel + 2)) [(CVal.ptr o_frame)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FunctionCheck" [(s_3.2.fields o_frame "f_funcobj")] s_3.2; let s_5 := defaultCEnv "_PyFrame_GetFunction" [(CVal.ptr o_frame)] s_4.2; let s_6 := defaultCEnv "PyUnstable_Code_GetFirstFree" [s_1.1] s_5.2; let s_7 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_6.2; (((evalUnOp .not (evalBinOp .and (evalBinOp .and (evalBinOp .lt (evalBinOp .sub (s_1.2.fields o_frame "instr_ptr") s_2.1) (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "op") "code") (CVal.int 58))) s_4.1))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_6.2 s_1.1 "co_nfreevars"))).truthy = false → ((callCFuncHeap (c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel + 2)) [(CVal.ptr o_frame)] h).fields = ((s_7.2.setField o_frame "instr_ptr" s_7.1)).fields ∧ (callCFuncHeap (c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel + 2)) [(CVal.ptr o_frame)] h).exc = ((s_7.2.setField o_frame "instr_ptr" s_7.1)).exc))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FunctionCheck" [(s_3.2.fields o_frame "f_funcobj")] s_3.2; let s_5 := defaultCEnv "_PyFrame_GetFunction" [(CVal.ptr o_frame)] s_4.2; let s_6 := defaultCEnv "PyUnstable_Code_GetFirstFree" [s_1.1] s_5.2; let s_7 := defaultCEnv "_PyStackRef_FromPyObjectNew" [(indexVal s_6.2 (fieldVal s_6.2 (fieldVal s_5.2 s_5.1 "func_closure") "ob_item") (CVal.int 0))] s_6.2; let s_8 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] (setIndexVal s_7.2 (s_6.2.fields o_frame "localsplus") (evalBinOp .add s_6.1 (CVal.int 0)) s_7.1); (((evalUnOp .not (evalBinOp .and (evalBinOp .and (evalBinOp .lt (evalBinOp .sub (s_1.2.fields o_frame "instr_ptr") s_2.1) (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "op") "code") (CVal.int 58))) s_4.1))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_6.2 s_1.1 "co_nfreevars"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal (setIndexVal s_7.2 (s_6.2.fields o_frame "localsplus") (evalBinOp .add s_6.1 (CVal.int 0)) s_7.1) s_1.1 "co_nfreevars"))).truthy = false → ((callCFuncHeap (c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel + 2)) [(CVal.ptr o_frame)] h).fields = ((s_8.2.setField o_frame "instr_ptr" s_8.1)).fields ∧ (callCFuncHeap (c_Objects_frameobject_c_frame_init_get_vars_L2173_fn (fuel + 2)) [(CVal.ptr o_frame)] h).exc = ((s_8.2.setField o_frame "instr_ptr" s_8.1)).exc)))

theorem c_Objects_frameobject_c_frame_init_get_vars_L2173_thm : c_Objects_frameobject_c_frame_init_get_vars_L2173_spec := by unfold c_Objects_frameobject_c_frame_init_get_vars_L2173_spec c_Objects_frameobject_c_frame_init_get_vars_L2173_fn; c_wp_loop

/-- Mirror of `Objects/frameobject.c:2250-2269` (`_PyFrame_HasHiddenLocals`). -/
def c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn (fuel : Nat) : CFunc :=
  { name := "_PyFrame_HasHiddenLocals"
    pyFile := "Objects/frameobject.c"
    lineStart := 2250
    lineEnd := 2269
    params := ["frame"]
    body := (.seq (.callAssign "co" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nlocalsplus")) (.seq (.seq (.callAssign "kind" "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.var "i")]) (.ifElse (.binop .band (.var "kind") (.int 16)) (.ifElse (.call "framelocalsproxy_hasval" [(.var "frame"), (.var "co"), (.var "i")]) (.ret (.int 1)) .nop) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_frame : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; (((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn (fuel + 2)) [a_frame] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(fieldVal s_1.2 s_1.1 "co_localspluskinds"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_hasval" [a_frame, s_1.1, (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = true → ((evalBinOp .band s_2.1 (CVal.int 16))).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn (fuel + 2)) [a_frame] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(fieldVal s_1.2 s_1.1 "co_localspluskinds"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "framelocalsproxy_hasval" [a_frame, s_1.1, (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = true → ((evalBinOp .band s_2.1 (CVal.int 16))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_3.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn (fuel + 2)) [a_frame] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; let s_2 := defaultCEnv "_PyLocals_GetKind" [(fieldVal s_1.2 s_1.1 "co_localspluskinds"), (CVal.int 0)] s_1.2; (((evalBinOp .lt (CVal.int 0) (fieldVal s_1.2 s_1.1 "co_nlocalsplus"))).truthy = true → ((evalBinOp .band s_2.1 (CVal.int 16))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_2.2 s_1.1 "co_nlocalsplus"))).truthy = false → (callCFuncRet (c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn (fuel + 2)) [a_frame] h = (CVal.int 0))))

theorem c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_thm : c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_spec := by unfold c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_spec c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:807-830` (`_queuerefs_clear`). -/
def c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn (fuel : Nat) : CFunc :=
  { name := "_queuerefs_clear"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 807
    lineEnd := 830
    params := ["head"]
    body := (.seq (.assignLocal "next" (.var "head")) (.whileLoop fuel (.binop .ne (.var "next") (.int 0)) (.seq (.assignLocal "ref" (.var "next")) (.seq (.assignLocal "next" (.field (.var "ref") "next")) (.seq (.assignLocal "queue" (.field (.var "ref") "queue")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "ref")])) (.seq (.exprStmt (.call "_queue_kill_and_wait" [(.var "queue")])) (.exprStmt (.call "_queue_free" [(.var "queue")]))))))))) }

def c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_head : Nat),
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn (fuel + 2)) [(CVal.ptr o_head)] h) = h)) ∧
    (let s_1 := defaultCEnv "_queue_kill_and_wait" [(h.fields o_head "queue")] h; let s_2 := defaultCEnv "_queue_free" [(h.fields o_head "queue")] s_1.2; (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = true → ((evalBinOp .ne (h.fields o_head "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn (fuel + 2)) [(CVal.ptr o_head)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn (fuel + 2)) [(CVal.ptr o_head)] h).exc = (s_2.2).exc)))

theorem c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_thm : c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_spec := by unfold c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_spec c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:885-903` (`_queues_lookup`). -/
def c_Modules__interpqueuesmodule_c__queues_lookup_L885_fn : CFunc :=
  { name := "_queues_lookup"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 885
    lineEnd := 903
    params := ["queues", "qid", "res"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.callAssign "ref" "_queuerefs_find" [(.field (.var "queues") "head"), (.var "qid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.unop .neg (.int 14)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "ref") "queue") (.int 0))])) (.seq (.assignLocal "queue" (.field (.var "ref") "queue")) (.seq (.exprStmt (.call "_queue_mark_waiter" [(.var "queue"), (.int 0)])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.seq (.exprStmt (.var "queue")) (.ret (.int 0)))))))))) }

def c_Modules__interpqueuesmodule_c__queues_lookup_L885_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_res : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_lookup_L885_fn [(CVal.ptr o_queues), a_qid, a_res] h = (evalUnOp .neg (CVal.int 14))))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_lookup_L885_fn [(CVal.ptr o_queues), a_qid, a_res] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__queues_lookup_L885_thm : c_Modules__interpqueuesmodule_c__queues_lookup_L885_spec := by unfold c_Modules__interpqueuesmodule_c__queues_lookup_L885_spec c_Modules__interpqueuesmodule_c__queues_lookup_L885_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:906-936` (`_queues_add`). -/
def c_Modules__interpqueuesmodule_c__queues_add_L906_fn : CFunc :=
  { name := "_queues_add"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 906
    lineEnd := 936
    params := ["queues", "queue"]
    body := (.seq (.assignLocal "qid" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.callAssign "_qid" "_queues_next_id" [(.var "queues")]) (.seq (.ifElse (.binop .lt (.var "_qid") (.int 0)) .nop .nop) (.seq (.callAssign "ref" "PyMem_RawMalloc" [(.opaque "sizeof__queueref" [])]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "qid" (.unop .neg (.int 12))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.seq (.assignField (.var "ref") "next" (.field (.var "queues") "head")) (.seq (.assignField (.var "queues") "head" (.var "ref")) (.seq (.assignField (.var "queues") "count" (.binop .add (.field (.var "queues") "count") (.int 1))) (.seq (.assignLocal "qid" (.var "_qid")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.var "qid")))))))))))))) }

def c_Modules__interpqueuesmodule_c__queues_add_L906_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_queue : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queues_next_id" [(CVal.ptr o_queues)] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queueref" [])] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_add_L906_fn [(CVal.ptr o_queues), a_queue] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queues_next_id" [(CVal.ptr o_queues)] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queueref" [])] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_add_L906_fn [(CVal.ptr o_queues), a_queue] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queues_next_id" [(CVal.ptr o_queues)] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queueref" [])] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_add_L906_fn [(CVal.ptr o_queues), a_queue] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queues_next_id" [(CVal.ptr o_queues)] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queueref" [])] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_add_L906_fn [(CVal.ptr o_queues), a_queue] h = s_2.1)))

theorem c_Modules__interpqueuesmodule_c__queues_add_L906_thm : c_Modules__interpqueuesmodule_c__queues_add_L906_spec := by unfold c_Modules__interpqueuesmodule_c__queues_add_L906_spec c_Modules__interpqueuesmodule_c__queues_add_L906_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:977-995` (`_queues_incref`). -/
def c_Modules__interpqueuesmodule_c__queues_incref_L977_fn : CFunc :=
  { name := "_queues_incref"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 977
    lineEnd := 995
    params := ["queues", "qid"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.callAssign "ref" "_queuerefs_find" [(.field (.var "queues") "head"), (.var "qid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.assignLocal "res" (.unop .neg (.int 14)))) .nop) (.seq (.assignField (.var "ref") "refcount" (.binop .add (.field (.var "ref") "refcount") (.int 1))) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.var "res"))))))))) }

def c_Modules__interpqueuesmodule_c__queues_incref_L977_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_incref_L977_fn [(CVal.ptr o_queues), a_qid] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_incref_L977_fn [(CVal.ptr o_queues), a_qid] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__queues_incref_L977_thm : c_Modules__interpqueuesmodule_c__queues_incref_L977_spec := by unfold c_Modules__interpqueuesmodule_c__queues_incref_L977_spec c_Modules__interpqueuesmodule_c__queues_incref_L977_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1041-1062` (`_queues_list_all`). -/
def c_Modules__interpqueuesmodule_c__queues_list_all_L1041_fn (fuel : Nat) : CFunc :=
  { name := "_queues_list_all"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1041
    lineEnd := 1062
    params := ["queues", "p_count"]
    body := (.seq (.assignLocal "qids" (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.assignLocal "ids" (.ite (.binop .gt (.field (.var "queues") "count") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_struct_queue_id_and_info" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.field (.var "queues") "count") (.opaque "sizeof_struct_queue_id_and_info" []))]))) (.seq (.ifElse (.binop .eq (.var "ids") (.int 0)) .nop .nop) (.seq (.assignLocal "ref" (.field (.var "queues") "head")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.seq (.assignField (.index (.var "ids") (.var "i")) "id" (.field (.var "ref") "qid")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "ref") "queue") (.int 0))])) (.assignField (.index (.var "ids") (.var "i")) "defaults" (.field (.field (.var "ref") "queue") "defaults")))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.field (.var "queues") "count")) (.seq (.assignLocal "qids" (.var "ids")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.var "qids"))))))))))) }

def c_Modules__interpqueuesmodule_c__queues_list_all_L1041_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_queues : Nat) (a_p_count : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (s_1.2.fields o_queues "count") (CVal.opaque "sizeof_struct_queue_id_and_info" []))] s_1.2; (((evalBinOp .eq (if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne ((if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).2.fields o_queues "head") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__queues_list_all_L1041_fn (fuel + 2)) [(CVal.ptr o_queues), a_p_count] h = (if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (s_1.2.fields o_queues "count") (CVal.opaque "sizeof_struct_queue_id_and_info" []))] s_1.2; (((evalBinOp .eq (if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne ((if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).2.fields o_queues "head") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpqueuesmodule_c__queues_list_all_L1041_fn (fuel + 2)) [(CVal.ptr o_queues), a_p_count] h = (if ((evalBinOp .gt (s_1.2.fields o_queues "count") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_queue_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1)))

theorem c_Modules__interpqueuesmodule_c__queues_list_all_L1041_thm : c_Modules__interpqueuesmodule_c__queues_list_all_L1041_spec := by unfold c_Modules__interpqueuesmodule_c__queues_list_all_L1041_spec c_Modules__interpqueuesmodule_c__queues_list_all_L1041_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1065-1076` (`_queues_clear_interpreter`). -/
def c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn (fuel : Nat) : CFunc :=
  { name := "_queues_clear_interpreter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1065
    lineEnd := 1076
    params := ["queues", "interpid"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.assignLocal "ref" (.field (.var "queues") "head")) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "ref") "queue") (.int 0))])) (.exprStmt (.call "_queue_clear_interpreter" [(.field (.var "ref") "queue"), (.var "interpid")]))) (.assignLocal "ref" (.field (.var "ref") "next"))))) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")]))))) }

def c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_queues : Nat) (a_interpid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyThread_release_lock" [(s_1.2.fields o_queues "mutex")] s_1.2; (((evalBinOp .ne (s_1.2.fields o_queues "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn (fuel + 2)) [(CVal.ptr o_queues), a_interpid] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn (fuel + 2)) [(CVal.ptr o_queues), a_interpid] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queue_clear_interpreter" [(fieldVal s_1.2 (s_1.2.fields o_queues "head") "queue"), a_interpid] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [(s_2.2.fields o_queues "mutex")] s_2.2; (((evalBinOp .ne (s_1.2.fields o_queues "head") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (s_1.2.fields o_queues "head") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn (fuel + 2)) [(CVal.ptr o_queues), a_interpid] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn (fuel + 2)) [(CVal.ptr o_queues), a_interpid] h).exc = (s_3.2).exc)))

theorem c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_thm : c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_spec := by unfold c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_spec c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1090-1109` (`queue_create`). -/
def c_Modules__interpqueuesmodule_c_queue_create_L1090_fn : CFunc :=
  { name := "queue_create"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1090
    lineEnd := 1109
    params := ["queues", "maxsize", "defaults"]
    body := (.seq (.callAssign "queue" "PyMem_RawMalloc" [(.opaque "sizeof__queue" [])]) (.seq (.ifElse (.binop .eq (.var "queue") (.int 0)) (.ret (.unop .neg (.int 12))) .nop) (.seq (.callAssign "err" "_queue_init" [(.var "queue"), (.var "maxsize"), (.var "defaults")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "queue")])) (.ret (.var "err"))) .nop) (.seq (.callAssign "qid" "_queues_add" [(.var "queues"), (.var "queue")]) (.seq (.ifElse (.binop .lt (.var "qid") (.int 0)) (.seq (.assignField (.var "queue") "alive" (.int 0)) (.seq (.exprStmt (.call "_queue_clear" [(.var "queue")])) (.exprStmt (.call "PyMem_RawFree" [(.var "queue")])))) .nop) (.ret (.var "qid")))))))) }

def c_Modules__interpqueuesmodule_c_queue_create_L1090_spec : Prop :=
  ∀ (h : CHeap) (a_queues : CVal) (a_maxsize : CVal) (a_defaults : CVal),
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queue" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_create_L1090_fn [a_queues, a_maxsize, a_defaults] h = (evalUnOp .neg (CVal.int 12))))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queue" [])] h; let s_2 := defaultCEnv "_queue_init" [s_1.1, a_maxsize, a_defaults] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_create_L1090_fn [a_queues, a_maxsize, a_defaults] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queue" [])] h; let s_2 := defaultCEnv "_queue_init" [s_1.1, a_maxsize, a_defaults] s_1.2; let s_3 := defaultCEnv "_queues_add" [a_queues, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_create_L1090_fn [a_queues, a_maxsize, a_defaults] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__queue" [])] h; let s_2 := defaultCEnv "_queue_init" [s_1.1, a_maxsize, a_defaults] s_1.2; let s_3 := defaultCEnv "_queues_add" [a_queues, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_create_L1090_fn [a_queues, a_maxsize, a_defaults] h = s_3.1)))

theorem c_Modules__interpqueuesmodule_c_queue_create_L1090_thm : c_Modules__interpqueuesmodule_c_queue_create_L1090_spec := by unfold c_Modules__interpqueuesmodule_c_queue_create_L1090_spec c_Modules__interpqueuesmodule_c_queue_create_L1090_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1127-1166` (`queue_put`). -/
def c_Modules__interpqueuesmodule_c_queue_put_L1127_fn : CFunc :=
  { name := "queue_put"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1127
    lineEnd := 1166
    params := ["queues", "qid", "obj", "unboundop", "fallback"]
    body := (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "queue") (.int 0))])) (.seq (.callAssign "xidata" "_PyXIData_New" []) (.seq (.ifElse (.binop .eq (.var "xidata") (.int 0)) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.call "_PyObject_GetXIData" [(.var "tstate"), (.var "obj"), (.var "fallback"), (.var "xidata")]) (.int 0)) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "xidata")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "xidata") "interpid") (.call "PyInterpreterState_GetID" [(.field (.var "tstate") "interp")]))])) (.seq (.assignLocal "interpid" (.unop .neg (.int 1))) (.seq (.callAssign "res" "_queue_add" [(.var "queue"), (.var "interpid"), (.var "xidata"), (.var "unboundop")]) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "_release_xid_data" [(.var "xidata"), (.int 0)])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "xidata")])) (.ret (.var "res")))) .nop) (.ret (.int 0))))))))))))))) }

def c_Modules__interpqueuesmodule_c_queue_put_L1127_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_obj : CVal) (a_unboundop : CVal) (a_fallback : CVal),
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_put_L1127_fn [(CVal.ptr o_queues), a_qid, a_obj, a_unboundop, a_fallback] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyXIData_New" [] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_put_L1127_fn [(CVal.ptr o_queues), a_qid, a_obj, a_unboundop, a_fallback] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyXIData_New" [] s_2.2; let s_4 := defaultCEnv "_PyObject_GetXIData" [s_1.1, a_obj, a_fallback, s_3.1] s_3.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_put_L1127_fn [(CVal.ptr o_queues), a_qid, a_obj, a_unboundop, a_fallback] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyXIData_New" [] s_2.2; let s_4 := defaultCEnv "_PyObject_GetXIData" [s_1.1, a_obj, a_fallback, s_3.1] s_3.2; let s_5 := defaultCEnv "PyInterpreterState_GetID" [(fieldVal s_4.2 s_1.1 "interp")] s_4.2; let s_6 := defaultCEnv "_queue_add" [(CVal.int 0), (evalUnOp .neg (CVal.int 1)), s_3.1, a_unboundop] s_5.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_put_L1127_fn [(CVal.ptr o_queues), a_qid, a_obj, a_unboundop, a_fallback] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyXIData_New" [] s_2.2; let s_4 := defaultCEnv "_PyObject_GetXIData" [s_1.1, a_obj, a_fallback, s_3.1] s_3.2; let s_5 := defaultCEnv "PyInterpreterState_GetID" [(fieldVal s_4.2 s_1.1 "interp")] s_4.2; let s_6 := defaultCEnv "_queue_add" [(CVal.int 0), (evalUnOp .neg (CVal.int 1)), s_3.1, a_unboundop] s_5.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_put_L1127_fn [(CVal.ptr o_queues), a_qid, a_obj, a_unboundop, a_fallback] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c_queue_put_L1127_thm : c_Modules__interpqueuesmodule_c_queue_put_L1127_spec := by unfold c_Modules__interpqueuesmodule_c_queue_put_L1127_spec c_Modules__interpqueuesmodule_c_queue_put_L1127_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1171-1217` (`queue_get`). -/
def c_Modules__interpqueuesmodule_c_queue_get_L1171_fn : CFunc :=
  { name := "queue_get"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1171
    lineEnd := 1217
    params := ["queues", "qid", "res", "p_unboundop"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.assignLocal "queue" (.int 0)) (.seq (.callAssign "err" "_queues_lookup" [(.var "queues"), (.var "qid"), (.unop .addr (.var "queue"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "queue") (.int 0))])) (.seq (.assignLocal "data" (.int 0)) (.seq (.callAssign "err" "_queue_next" [(.var "queue"), (.unop .addr (.var "data")), (.var "p_unboundop")]) (.seq (.exprStmt (.call "_queue_unmark_waiter" [(.var "queue"), (.field (.var "queues") "mutex")])) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0))) .nop)) (.seq (.callAssign "obj" "_PyXIData_NewObject" [(.var "data")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "_release_xid_data" [(.var "data"), (.binop .bor (.int 1) (.int 2))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "release_res" "_release_xid_data" [(.var "data"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "release_res") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.var "obj")) (.ret (.int 0)))))))))))))))) }

def c_Modules__interpqueuesmodule_c_queue_get_L1171_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal) (a_res : CVal) (a_p_unboundop : CVal),
    (let s_1 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_L1171_fn [(CVal.ptr o_queues), a_qid, a_res, a_p_unboundop] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_queue_next" [(CVal.int 0), (evalUnOp .addr (CVal.int 0)), a_p_unboundop] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_L1171_fn [(CVal.ptr o_queues), a_qid, a_res, a_p_unboundop] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_queues_lookup" [(CVal.ptr o_queues), a_qid, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "_queue_next" [(CVal.int 0), (evalUnOp .addr (CVal.int 0)), a_p_unboundop] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c_queue_get_L1171_fn [(CVal.ptr o_queues), a_qid, a_res, a_p_unboundop] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c_queue_get_L1171_thm : c_Modules__interpqueuesmodule_c_queue_get_L1171_spec := by unfold c_Modules__interpqueuesmodule_c_queue_get_L1171_spec c_Modules__interpqueuesmodule_c_queue_get_L1171_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1355-1381` (`_queueobj_from_xid`). -/
def c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn : CFunc :=
  { name := "_queueobj_from_xid"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1355
    lineEnd := 1381
    params := ["data"]
    body := (.seq (.assignLocal "qid" (.unop .deref (.field (.var "data") "data"))) (.seq (.callAssign "qidobj" "PyLong_FromLongLong" [(.var "qid")]) (.seq (.ifElse (.binop .eq (.var "qidobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "_get_current_module" []) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "_interpqueues")]) (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "qidobj")])) (.ret (.int 0))) .nop)) .nop) (.seq (.callAssign "cls" "get_external_queue_type" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "qidobj")])) (.ret (.int 0))) .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.var "cls"), (.var "qidobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "qidobj")])) (.ret (.var "obj")))))))))))) }

def c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_spec : Prop :=
  ∀ (h : CHeap) (o_data : Nat),
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; let s_2 := defaultCEnv "_get_current_module" [] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_interpqueues")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; let s_2 := defaultCEnv "_get_current_module" [] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_interpqueues")] s_2.2; let s_4 := defaultCEnv "get_external_queue_type" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; let s_2 := defaultCEnv "_get_current_module" [] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_interpqueues")] s_2.2; let s_4 := defaultCEnv "get_external_queue_type" [s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyObject_CallOneArg" [s_4.1, s_1.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; let s_2 := defaultCEnv "_get_current_module" [] s_1.2; let s_3 := defaultCEnv "get_external_queue_type" [s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLongLong" [(evalUnOp .deref (h.fields o_data "data"))] h; let s_2 := defaultCEnv "_get_current_module" [] s_1.2; let s_3 := defaultCEnv "get_external_queue_type" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyObject_CallOneArg" [s_3.1, s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn [(CVal.ptr o_data)] h = s_5.1)))

theorem c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_thm : c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_spec := by unfold c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_spec c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1384-1407` (`_queueobj_shared`). -/
def c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn : CFunc :=
  { name := "_queueobj_shared"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1384
    lineEnd := 1407
    params := ["tstate", "queueobj", "data"]
    body := (.seq (.callAssign "qidobj" "PyObject_GetAttrString" [(.var "queueobj"), (.str "_id")]) (.seq (.ifElse (.binop .eq (.var "qidobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "converted" (.opaque "init_list" [(.str "queue ID"), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "res" "idarg_int64_converter" [(.var "qidobj"), (.unop .addr (.var "converted"))]) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "qidobj"))])) (.seq (.ifElse (.unop .not (.var "res")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "raw" "_queueid_xid_new" [(.field (.var "converted") "id")]) (.seq (.ifElse (.binop .eq (.var "raw") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyXIData_Init" [(.var "data"), (.field (.var "tstate") "interp"), (.var "raw"), (.int 0), (.var "_queueobj_from_xid")])) (.seq (.assignField (.var "data") "free" (.var "_queueid_xid_free")) (.ret (.int 0)))))))))))) }

def c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_queueobj : CVal) (o_data : Nat),
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_queueobj, (CVal.str "_id")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn [(CVal.ptr o_tstate), a_queueobj, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_queueobj, (CVal.str "_id")] h; let s_2 := defaultCEnv "idarg_int64_converter" [s_1.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.str "queue ID"), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn [(CVal.ptr o_tstate), a_queueobj, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_queueobj, (CVal.str "_id")] h; let s_2 := defaultCEnv "idarg_int64_converter" [s_1.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.str "queue ID"), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_1.2; let s_3 := defaultCEnv "_queueid_xid_new" [(fieldVal s_2.2 (CVal.opaque "init_list" [(CVal.str "queue ID"), (CVal.opaque "ImplicitValueInitExpr" [])]) "id")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn [(CVal.ptr o_tstate), a_queueobj, (CVal.ptr o_data)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttrString" [a_queueobj, (CVal.str "_id")] h; let s_2 := defaultCEnv "idarg_int64_converter" [s_1.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.str "queue ID"), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_1.2; let s_3 := defaultCEnv "_queueid_xid_new" [(fieldVal s_2.2 (CVal.opaque "init_list" [(CVal.str "queue ID"), (CVal.opaque "ImplicitValueInitExpr" [])]) "id")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn [(CVal.ptr o_tstate), a_queueobj, (CVal.ptr o_data)] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_thm : c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_spec := by unfold c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_spec c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Track-L1340"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["PyTraceMalloc_Track"]
    statement := "PyTraceMalloc_Track satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1340-1360"
    status := .proven
    prop := ``c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_spec
    thm := some ``c_Python_tracemalloc_c_PyTraceMalloc_Track_L1340_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Untrack-L1364"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["PyTraceMalloc_Untrack"]
    statement := "PyTraceMalloc_Untrack satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1364-1385"
    status := .proven
    prop := ``c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_spec
    thm := some ``c_Python_tracemalloc_c_PyTraceMalloc_Untrack_L1364_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-GetTraceback-L1440"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_GetTraceback"]
    statement := "_PyTraceMalloc_GetTraceback satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:1440-1457"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_GetTraceback_L1440_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-GetMemory-L1587"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_GetMemory"]
    statement := "_PyTraceMalloc_GetMemory satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:1587-1604"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_GetMemory_L1587_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-GetTracedMemory-L1608"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_GetTracedMemory"]
    statement := "_PyTraceMalloc_GetTracedMemory satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:1608-1623"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_GetTracedMemory_L1608_thm },
  { id := "c-wp-Python-tracemalloc-c-hashtable-compare-traceback-L288"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["hashtable_compare_traceback"]
    statement := "hashtable_compare_traceback satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Python/tracemalloc.c:288-313"
    status := .proven
    prop := ``c_Python_tracemalloc_c_hashtable_compare_traceback_L288_spec
    thm := some ``c_Python_tracemalloc_c_hashtable_compare_traceback_L288_thm },
  { id := "c-wp-Python-tracemalloc-c-traceback-hash-L364"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["traceback_hash"]
    statement := "traceback_hash satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/tracemalloc.c:364-387"
    status := .proven
    prop := ``c_Python_tracemalloc_c_traceback_hash_L364_spec
    thm := some ``c_Python_tracemalloc_c_traceback_hash_L364_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-remove-trace-unlocked-L522"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_remove_trace_unlocked"]
    statement := "tracemalloc_remove_trace_unlocked satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:522-538"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_remove_trace_unlocked_L522_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-free-L730"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_free"]
    statement := "tracemalloc_free satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/tracemalloc.c:730-751"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_free_L730_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_free_L730_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-clear-traces-unlocked-L769"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_clear_traces_unlocked"]
    statement := "tracemalloc_clear_traces_unlocked satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/tracemalloc.c:769-782"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_clear_traces_unlocked_L769_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-deinit-L831"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_deinit"]
    statement := "tracemalloc_deinit satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:831-849"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_deinit_L831_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_deinit_L831_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Stop-L910"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_Stop"]
    statement := "_PyTraceMalloc_Stop satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:910-939"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_Stop_L910_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-ResetPeak-L1626"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_ResetPeak"]
    statement := "_PyTraceMalloc_ResetPeak satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:1626-1633"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_ResetPeak_L1626_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-getitem-L188"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_getitem"]
    statement := "framelocalsproxy_getitem satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/frameobject.c:188-217"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_getitem_L188_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_getitem_L188_thm },
  { id := "c-wp-Objects-frameobject-c-add-overwritten-fast-local-L220"
    pyFile := "Objects/frameobject.c"
    pyFns := ["add_overwritten_fast_local"]
    statement := "add_overwritten_fast_local satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/frameobject.c:220-244"
    status := .proven
    prop := ``c_Objects_frameobject_c_add_overwritten_fast_local_L220_spec
    thm := some ``c_Objects_frameobject_c_add_overwritten_fast_local_L220_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-new-L421"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_new"]
    statement := "framelocalsproxy_new satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/frameobject.c:421-451"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_new_L421_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_new_L421_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-visit-L462"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_visit"]
    statement := "framelocalsproxy_visit satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/frameobject.c:462-467"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_visit_L462_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_visit_L462_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-length-L674"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_length"]
    statement := "framelocalsproxy_length satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/frameobject.c:674-691"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_length_L674_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_length_L674_thm },
  { id := "c-wp-Objects-frameobject-c-explain-incompatible-stack-L1555"
    pyFile := "Objects/frameobject.c"
    pyFns := ["explain_incompatible_stack"]
    statement := "explain_incompatible_stack satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/frameobject.c:1555-1578"
    status := .proven
    prop := ``c_Objects_frameobject_c_explain_incompatible_stack_L1555_spec
    thm := some ``c_Objects_frameobject_c_explain_incompatible_stack_L1555_thm },
  { id := "c-wp-Objects-frameobject-c-frame-trace-set-impl-L1874"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_trace_set_impl"]
    statement := "frame_trace_set_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/frameobject.c:1874-1887"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_trace_set_impl_L1874_spec
    thm := some ``c_Objects_frameobject_c_frame_trace_set_impl_L1874_thm },
  { id := "c-wp-Objects-frameobject-c-frame-repr-L2046"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_repr"]
    statement := "frame_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2046-2058"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_repr_L2046_spec
    thm := some ``c_Objects_frameobject_c_frame_repr_L2046_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-New-NoTrack-L2112"
    pyFile := "Objects/frameobject.c"
    pyFns := ["_PyFrame_New_NoTrack"]
    statement := "_PyFrame_New_NoTrack satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:2112-2129"
    status := .proven
    prop := ``c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_spec
    thm := some ``c_Objects_frameobject_c__PyFrame_New_NoTrack_L2112_thm },
  { id := "c-wp-Objects-frameobject-c-frame-init-get-vars-L2173"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_init_get_vars"]
    statement := "frame_init_get_vars satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/frameobject.c:2173-2197"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_init_get_vars_L2173_spec
    thm := some ``c_Objects_frameobject_c_frame_init_get_vars_L2173_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-HasHiddenLocals-L2250"
    pyFile := "Objects/frameobject.c"
    pyFns := ["_PyFrame_HasHiddenLocals"]
    statement := "_PyFrame_HasHiddenLocals satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/frameobject.c:2250-2269"
    status := .proven
    prop := ``c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_spec
    thm := some ``c_Objects_frameobject_c__PyFrame_HasHiddenLocals_L2250_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queuerefs-clear-L807"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queuerefs_clear"]
    statement := "_queuerefs_clear satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:807-830"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queuerefs_clear_L807_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-lookup-L885"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_lookup"]
    statement := "_queues_lookup satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:885-903"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_lookup_L885_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_lookup_L885_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-add-L906"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_add"]
    statement := "_queues_add satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:906-936"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_add_L906_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_add_L906_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-incref-L977"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_incref"]
    statement := "_queues_incref satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:977-995"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_incref_L977_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_incref_L977_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-list-all-L1041"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_list_all"]
    statement := "_queues_list_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:1041-1062"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_list_all_L1041_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_list_all_L1041_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-clear-interpreter-L1065"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_clear_interpreter"]
    statement := "_queues_clear_interpreter satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:1065-1076"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_clear_interpreter_L1065_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-create-L1090"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_create"]
    statement := "queue_create satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1090-1109"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_create_L1090_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_create_L1090_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-put-L1127"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_put"]
    statement := "queue_put satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1127-1166"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_put_L1127_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_put_L1127_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-get-L1171"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["queue_get"]
    statement := "queue_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1171-1217"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_queue_get_L1171_spec
    thm := some ``c_Modules__interpqueuesmodule_c_queue_get_L1171_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueobj-from-xid-L1355"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueobj_from_xid"]
    statement := "_queueobj_from_xid satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1355-1381"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueobj_from_xid_L1355_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queueobj-shared-L1384"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queueobj_shared"]
    statement := "_queueobj_shared satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1384-1407"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queueobj_shared_L1384_thm }
]

end PyLean.CWP.CWave25e
