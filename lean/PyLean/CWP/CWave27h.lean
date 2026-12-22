import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27h

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_remote_debugging/subprocess.c:83-91` (`pid_array_contains`). -/
def c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn (fuel : Nat) : CFunc :=
  { name := "pid_array_contains"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    lineStart := 83
    lineEnd := 91
    params := ["arr", "pid"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "arr") "count")) (.seq (.ifElse (.binop .eq (.index (.field (.var "arr") "pids") (.var "i")) (.var "pid")) (.ret (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_arr : Nat) (a_pid : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_arr "count"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn (fuel + 2)) [(CVal.ptr o_arr), a_pid] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_arr "count"))).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_arr "pids") (CVal.int 0)) a_pid)).truthy = true → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn (fuel + 2)) [(CVal.ptr o_arr), a_pid] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_arr "count"))).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_arr "pids") (CVal.int 0)) a_pid)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_arr "count"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn (fuel + 2)) [(CVal.ptr o_arr), a_pid] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_thm : c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_spec := by unfold c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_spec c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/subprocess.c:468-500` (`enumerate_child_pids`). -/
def c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel : Nat) : CFunc :=
  { name := "enumerate_child_pids"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    lineStart := 468
    lineEnd := 500
    params := ["target_pid", "recursive"]
    body := (.seq (.ifElse (.binop .lt (.call "pid_array_init" [(.unop .addr (.var "result"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "get_child_pids_platform" [(.var "target_pid"), (.var "recursive"), (.unop .addr (.var "result"))]) (.int 0)) (.seq (.exprStmt (.call "pid_array_cleanup" [(.unop .addr (.var "result"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "list" "PyList_New" [(.field (.var "result") "count")]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.seq (.exprStmt (.call "pid_array_cleanup" [(.unop .addr (.var "result"))])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "result") "count")) (.seq (.seq (.callAssign "pid_obj" "PyLong_FromLong" [(.index (.field (.var "result") "pids") (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "pid_obj") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.seq (.exprStmt (.call "pid_array_cleanup" [(.unop .addr (.var "result"))])) (.ret (.int 0)))) .nop) (.exprStmt (.call "PyList_SET_ITEM" [(.var "list"), (.var "i"), (.var "pid_obj")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "pid_array_cleanup" [(.unop .addr (.var "result"))])) (.ret (.var "list")))))))) }

def c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_target_pid : CVal) (a_recursive : CVal),
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "get_child_pids_platform" [a_target_pid, a_recursive, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "get_child_pids_platform" [a_target_pid, a_recursive, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(fieldVal s_2.2 CVal.null "count")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "get_child_pids_platform" [a_target_pid, a_recursive, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(fieldVal s_2.2 CVal.null "count")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_3.2 CVal.null "count"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "get_child_pids_platform" [a_target_pid, a_recursive, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(fieldVal s_2.2 CVal.null "count")] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(indexVal s_3.2 (fieldVal s_3.2 CVal.null "pids") (CVal.int 0))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_3.2 CVal.null "count"))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pid_array_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "get_child_pids_platform" [a_target_pid, a_recursive, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(fieldVal s_2.2 CVal.null "count")] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(indexVal s_3.2 (fieldVal s_3.2 CVal.null "pids") (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "PyList_SET_ITEM" [s_3.1, (CVal.int 0), s_4.1] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (fieldVal s_3.2 CVal.null "count"))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_5.2 CVal.null "count"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn (fuel + 2)) [a_target_pid, a_recursive] h = s_3.1)))

theorem c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_thm : c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_spec := by unfold c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_spec c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-remote-debugging-subprocess-c-pid-array-contains-L83"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    pyFns := ["pid_array_contains"]
    statement := "pid_array_contains satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_remote_debugging/subprocess.c:83-91"
    status := .proven
    prop := ``c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_spec
    thm := some ``c_Modules__remote_debugging_subprocess_c_pid_array_contains_L83_thm },
  { id := "c-wp-Modules-remote-debugging-subprocess-c-enumerate-child-pids-L468"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    pyFns := ["enumerate_child_pids"]
    statement := "enumerate_child_pids satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Modules/_remote_debugging/subprocess.c:468-500"
    status := .proven
    prop := ``c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_spec
    thm := some ``c_Modules__remote_debugging_subprocess_c_enumerate_child_pids_L468_thm }
]

end PyLean.CWP.CWave27h
