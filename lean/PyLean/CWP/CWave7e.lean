import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/odictobject.c:1318-1322` (`odict_reversed`). -/
def c_Objects_odictobject_c_odict_reversed_L1318_fn : CFunc :=
  { name := "odict_reversed"
    pyFile := "Objects/odictobject.c"
    lineStart := 1318
    lineEnd := 1322
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "od" (.var "op")) (.ret (.call "odictiter_new" [(.var "od"), (.binop .bor (.int 2) (.int 1))]))) }

def c_Objects_odictobject_c_odict_reversed_L1318_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_odictobject_c_odict_reversed_L1318_fn [a_op, a__unused_ignored] h = (defaultCEnv "odictiter_new" [a_op, (evalBinOp .bor (.int 2) (.int 1))] h).1

theorem c_Objects_odictobject_c_odict_reversed_L1318_thm : c_Objects_odictobject_c_odict_reversed_L1318_spec := by unfold c_Objects_odictobject_c_odict_reversed_L1318_spec c_Objects_odictobject_c_odict_reversed_L1318_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1538-1545` (`odict_richcompare`). -/
def c_Objects_odictobject_c_odict_richcompare_L1538_fn : CFunc :=
  { name := "odict_richcompare"
    pyFile := "Objects/odictobject.c"
    lineStart := 1538
    lineEnd := 1545
    params := ["v", "w", "op"]
    body := (.seq (.callAssign "res" "odict_richcompare_lock_held" [(.var "v"), (.var "w"), (.var "op")]) (.ret (.var "res"))) }

def c_Objects_odictobject_c_odict_richcompare_L1538_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (a_op : CVal),
    callCFuncRet c_Objects_odictobject_c_odict_richcompare_L1538_fn [a_v, a_w, a_op] h = (defaultCEnv "odict_richcompare_lock_held" [a_v, a_w, a_op] h).1

theorem c_Objects_odictobject_c_odict_richcompare_L1538_thm : c_Objects_odictobject_c_odict_richcompare_L1538_spec := by unfold c_Objects_odictobject_c_odict_richcompare_L1538_spec c_Objects_odictobject_c_odict_richcompare_L1538_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1550-1553` (`odict_iter`). -/
def c_Objects_odictobject_c_odict_iter_L1550_fn : CFunc :=
  { name := "odict_iter"
    pyFile := "Objects/odictobject.c"
    lineStart := 1550
    lineEnd := 1553
    params := ["op"]
    body := (.ret (.call "odictiter_new" [(.var "op"), (.int 2)])) }

def c_Objects_odictobject_c_odict_iter_L1550_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_odictobject_c_odict_iter_L1550_fn [a_op] h = (defaultCEnv "odictiter_new" [a_op, (.int 2)] h).1

theorem c_Objects_odictobject_c_odict_iter_L1550_thm : c_Objects_odictobject_c_odict_iter_L1550_spec := by unfold c_Objects_odictobject_c_odict_iter_L1550_spec c_Objects_odictobject_c_odict_iter_L1550_fn; c_wp

/-- Mirror of `Objects/odictobject.c:1558-1579` (`odict_init`). -/
def c_Objects_odictobject_c_odict_init_L1558_fn : CFunc :=
  { name := "odict_init"
    pyFile := "Objects/odictobject.c"
    lineStart := 1558
    lineEnd := 1579
    params := ["self", "args", "kwds"]
    body := (.seq (.callAssign "len" "PyObject_Size" [(.var "args")]) (.seq (.ifElse (.binop .eq (.var "len") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "len") (.int 1)) (.seq (.assignLocal "msg" (.str "expected at most 1 argument, got %zd")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "msg"), (.var "len")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "res" "mutablemapping_update" [(.var "self"), (.var "args"), (.var "kwds")]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))))))) }

def c_Objects_odictobject_c_odict_init_L1558_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Size" [a_args] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_init_L1558_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Size" [a_args] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_Size" [a_args] h).1 (.int 1))).truthy = true → ((callCFuncHeap c_Objects_odictobject_c_odict_init_L1558_fn [a_self, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_odictobject_c_odict_init_L1558_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Size" [a_args] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_Size" [a_args] h).1 (.int 1))).truthy = false → ((evalBinOp .eq (defaultCEnv "mutablemapping_update" [a_self, a_args, a_kwds] (defaultCEnv "PyObject_Size" [a_args] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_init_L1558_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Size" [a_args] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_Size" [a_args] h).1 (.int 1))).truthy = false → ((evalBinOp .eq (defaultCEnv "mutablemapping_update" [a_self, a_args, a_kwds] (defaultCEnv "PyObject_Size" [a_args] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odict_init_L1558_fn [a_self, a_args, a_kwds] h = (.int 0)))

theorem c_Objects_odictobject_c_odict_init_L1558_thm : c_Objects_odictobject_c_odict_init_L1558_spec := by unfold c_Objects_odictobject_c_odict_init_L1558_spec c_Objects_odictobject_c_odict_init_L1558_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2157-2165` (`_remote_debugging_BinaryReader_get_stats_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader_get_stats_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2157
    lineEnd := 2165
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Reader is closed")])) (.ret (.int 0))) .nop) (.ret (.call "binary_reader_get_stats" [(.field (.var "self") "reader")]))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn [(.ptr o_self)] h = (defaultCEnv "binary_reader_get_stats" [(h.fields o_self "reader")] h).1))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2174-2182` (`_remote_debugging_BinaryReader_close_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader_close_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2174
    lineEnd := 2182
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "reader") (.seq (.exprStmt (.call "binary_reader_close" [(.field (.var "self") "reader")])) (.assignField (.var "self") "reader" (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "reader")).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((h.fields o_self "reader")).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2191-2196` (`_remote_debugging_BinaryReader___enter___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader___enter___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2191
    lineEnd := 2196
    params := ["self"]
    body := (.seq (.exprStmt (.call "Py_INCREF" [(.var "self")])) (.ret (.var "self"))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_fn [a_self] h = a_self

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2208-2219` (`_remote_debugging_BinaryReader___exit___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader___exit___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2208
    lineEnd := 2219
    params := ["self", "exc_type", "exc_val", "exc_tb"]
    body := (.seq (.ifElse (.field (.var "self") "reader") (.seq (.exprStmt (.call "binary_reader_close" [(.field (.var "self") "reader")])) (.assignField (.var "self") "reader" (.int 0))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_exc_type : CVal) (a_exc_val : CVal) (a_exc_tb : CVal),
    (((h.fields o_self "reader")).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_fn [(.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (evalUnOp .addr (.bool false)))) ∧
    (((h.fields o_self "reader")).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_fn [(.ptr o_self), a_exc_type, a_exc_val, a_exc_tb] h = (evalUnOp .addr (.bool false))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2299-2303` (`_remote_debugging_zstd_available_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_fn : CFunc :=
  { name := "_remote_debugging_zstd_available_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2299
    lineEnd := 2303
    params := ["module"]
    body := (.ret (.call "PyBool_FromLong" [(.call "binary_io_zstd_available" [])])) }

def c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_fn [a_module] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "binary_io_zstd_available" [] h).1] (defaultCEnv "binary_io_zstd_available" [] h).2).1

theorem c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_thm : c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_spec c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2334-2339` (`_remote_debugging_get_child_pids_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_fn : CFunc :=
  { name := "_remote_debugging_get_child_pids_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2334
    lineEnd := 2339
    params := ["module", "pid", "recursive"]
    body := (.ret (.call "enumerate_child_pids" [(.var "pid"), (.var "recursive")])) }

def c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_pid : CVal) (a_recursive : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_fn [a_module, a_pid, a_recursive] h = (defaultCEnv "enumerate_child_pids" [a_pid, a_recursive] h).1

theorem c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_thm : c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_spec c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2350-2369` (`_remote_debugging_is_python_process_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn : CFunc :=
  { name := "_remote_debugging_is_python_process_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2350
    lineEnd := 2369
    params := ["module", "pid"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_RemoteDebug_InitProcHandle" [(.unop .addr (.var "handle")), (.var "pid")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.bool false)))) .nop) (.seq (.callAssign "runtime_start_address" "_Py_RemoteDebug_GetPyRuntimeAddress" [(.unop .addr (.var "handle"))]) (.seq (.exprStmt (.call "_Py_RemoteDebug_CleanupProcHandle" [(.unop .addr (.var "handle"))])) (.seq (.ifElse (.binop .eq (.var "runtime_start_address") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.unop .addr (.bool false)))) .nop) (.ret (.unop .addr (.bool true))))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_pid : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [(evalUnOp .addr .null), a_pid] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn [a_module, a_pid] h).exc = none ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn [a_module, a_pid] h = (evalUnOp .addr (.bool false)))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [(evalUnOp .addr .null), a_pid] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_RemoteDebug_GetPyRuntimeAddress" [(evalUnOp .addr .null)] (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [(evalUnOp .addr .null), a_pid] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn [a_module, a_pid] h).exc = none ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn [a_module, a_pid] h = (evalUnOp .addr (.bool false)))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [(evalUnOp .addr .null), a_pid] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_RemoteDebug_GetPyRuntimeAddress" [(evalUnOp .addr .null)] (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [(evalUnOp .addr .null), a_pid] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn [a_module, a_pid] h = (evalUnOp .addr (.bool true))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_thm : c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_spec c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2400-2415` (`_remote_debugging_get_gc_stats_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_fn : CFunc :=
  { name := "_remote_debugging_get_gc_stats_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2400
    lineEnd := 2415
    params := ["module", "pid", "all_interpreters"]
    body := (.seq (.ifElse (.binop .lt (.call "init_runtime_offsets" [(.unop .addr (.var "offsets")), (.var "pid"), (.int 1)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "st" "RemoteDebugging_GetState" [(.var "module")]) (.seq (.callAssign "result" "get_gc_stats" [(.unop .addr (.var "offsets")), (.var "all_interpreters"), (.field (.var "st") "GCStatsInfo_Type")]) (.seq (.exprStmt (.call "cleanup_runtime_offsets" [(.unop .addr (.var "offsets"))])) (.ret (.var "result")))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_pid : CVal) (a_all_interpreters : CVal),
    (((evalBinOp .lt (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr .null), a_pid, (.int 1)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_fn [a_module, a_pid, a_all_interpreters] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr .null), a_pid, (.int 1)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_fn [a_module, a_pid, a_all_interpreters] h = (defaultCEnv "get_gc_stats" [(evalUnOp .addr .null), a_all_interpreters, (match (defaultCEnv "RemoteDebugging_GetState" [a_module] (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr .null), a_pid, (.int 1)] h).2).1 with | CVal.ptr o => (defaultCEnv "RemoteDebugging_GetState" [a_module] (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr .null), a_pid, (.int 1)] h).2).2.fields o "GCStatsInfo_Type" | v => CVal.opaque "field:GCStatsInfo_Type" [v])] (defaultCEnv "RemoteDebugging_GetState" [a_module] (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr .null), a_pid, (.int 1)] h).2).2).1))

theorem c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_thm : c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_spec c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:37-42` (`_get_current_interp`). -/
def c_Modules__interpretersmodule_c__get_current_interp_L37_fn : CFunc :=
  { name := "_get_current_interp"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 37
    lineEnd := 42
    params := []
    body := (.ret (.call "PyInterpreterState_Get" [])) }

def c_Modules__interpretersmodule_c__get_current_interp_L37_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__interpretersmodule_c__get_current_interp_L37_fn [] h = (defaultCEnv "PyInterpreterState_Get" [] h).1

theorem c_Modules__interpretersmodule_c__get_current_interp_L37_thm : c_Modules__interpretersmodule_c__get_current_interp_L37_spec := by unfold c_Modules__interpretersmodule_c__get_current_interp_L37_spec c_Modules__interpretersmodule_c__get_current_interp_L37_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:48-61` (`_get_current_module`). -/
def c_Modules__interpretersmodule_c__get_current_module_L48_fn : CFunc :=
  { name := "_get_current_module"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 48
    lineEnd := 61
    params := []
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.str "_interpreters")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyImport_GetModule" [(.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))])) (.ret (.var "mod")))))))) }

def c_Modules__interpretersmodule_c__get_current_module_L48_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_L48_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_L48_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_L48_fn [] h = (defaultCEnv "PyImport_GetModule" [(defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).1] (defaultCEnv "PyUnicode_FromString" [(.str "_interpreters")] h).2).1))

theorem c_Modules__interpretersmodule_c__get_current_module_L48_thm : c_Modules__interpretersmodule_c__get_current_module_L48_spec := by unfold c_Modules__interpretersmodule_c__get_current_module_L48_spec c_Modules__interpretersmodule_c__get_current_module_L48_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1274-1290` (`_remote_debugging_RemoteUnwinder_resume_threads_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_fn : CFunc :=
  { name := "_remote_debugging_RemoteUnwinder_resume_threads_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1274
    lineEnd := 1290
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "threads_stopped")) (.ret (.unop .addr (.bool false))) .nop) (.seq (.exprStmt (.call "_Py_RemoteDebug_ResumeAllThreads" [(.var "self"), (.unop .addr (.field (.var "self") "threads_state"))])) (.seq (.assignField (.var "self") "threads_stopped" (.int 0)) (.ret (.unop .addr (.bool true)))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "threads_stopped"))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool false)))) ∧
    (((evalUnOp .not (h.fields o_self "threads_stopped"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool true))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_thm : c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_spec c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1437-1442` (`_remote_debugging_GCMonitor___init___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_fn : CFunc :=
  { name := "_remote_debugging_GCMonitor___init___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1437
    lineEnd := 1442
    params := ["self", "pid", "debug"]
    body := (.ret (.call "init_runtime_offsets" [(.unop .addr (.field (.var "self") "offsets")), (.var "pid"), (.var "debug")])) }

def c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_pid : CVal) (a_debug : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_fn [(.ptr o_self), a_pid, a_debug] h = (defaultCEnv "init_runtime_offsets" [(evalUnOp .addr (h.fields o_self "offsets")), a_pid, a_debug] h).1

theorem c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_thm : c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_spec c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1694-1697` (`remote_debugging_free`). -/
def c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_fn : CFunc :=
  { name := "remote_debugging_free"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1694
    lineEnd := 1697
    params := ["mod"]
    body := (.exprStmt (.call "remote_debugging_clear" [(.var "mod")])) }

def c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_fn [a_mod] h).fields = ((defaultCEnv "remote_debugging_clear" [a_mod] h).2).fields ∧
    (callCFuncHeap c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_fn [a_mod] h).exc = ((defaultCEnv "remote_debugging_clear" [a_mod] h).2).exc

theorem c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_thm : c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_spec := by unfold c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_spec c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1885-1898` (`_remote_debugging_BinaryWriter_finalize_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter_finalize_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1885
    lineEnd := 1898
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "writer")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Writer is already closed")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "binary_writer_finalize_and_cache" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .lt (defaultCEnv "binary_writer_finalize_and_cache" [(.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → ((evalBinOp .lt (defaultCEnv "binary_writer_finalize_and_cache" [(.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1907-1915` (`_remote_debugging_BinaryWriter_close_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter_close_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1907
    lineEnd := 1915
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "writer") (.seq (.exprStmt (.call "binary_writer_destroy" [(.field (.var "self") "writer")])) (.assignField (.var "self") "writer" (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "writer")).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((h.fields o_self "writer")).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1924-1929` (`_remote_debugging_BinaryWriter___enter___impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter___enter___impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1924
    lineEnd := 1929
    params := ["self"]
    body := (.seq (.exprStmt (.call "Py_INCREF" [(.var "self")])) (.ret (.var "self"))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_fn [a_self] h = a_self

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:1976-1984` (`_remote_debugging_BinaryWriter_get_stats_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn : CFunc :=
  { name := "_remote_debugging_BinaryWriter_get_stats_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 1976
    lineEnd := 1984
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "writer")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Writer is closed")])) (.ret (.int 0))) .nop) (.ret (.call "binary_writer_get_stats" [(.field (.var "self") "writer")]))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "writer"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn [(.ptr o_self)] h = (defaultCEnv "binary_writer_get_stats" [(h.fields o_self "writer")] h).1))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2108-2124` (`_remote_debugging_BinaryReader_replay_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader_replay_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2108
    lineEnd := 2124
    params := ["self", "collector", "progress_callback"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Reader is closed")])) (.ret (.int 0))) .nop) (.seq (.callAssign "replayed" "binary_reader_replay" [(.field (.var "self") "reader"), (.var "collector"), (.var "progress_callback")]) (.seq (.ifElse (.binop .lt (.var "replayed") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "replayed")]))))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_collector : CVal) (a_progress_callback : CVal),
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn [(.ptr o_self), a_collector, a_progress_callback] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn [(.ptr o_self), a_collector, a_progress_callback] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → ((evalBinOp .lt (defaultCEnv "binary_reader_replay" [(h.fields o_self "reader"), a_collector, a_progress_callback] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn [(.ptr o_self), a_collector, a_progress_callback] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → ((evalBinOp .lt (defaultCEnv "binary_reader_replay" [(h.fields o_self "reader"), a_collector, a_progress_callback] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn [(.ptr o_self), a_collector, a_progress_callback] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "binary_reader_replay" [(h.fields o_self "reader"), a_collector, a_progress_callback] h).1] (defaultCEnv "binary_reader_replay" [(h.fields o_self "reader"), a_collector, a_progress_callback] h).2).1))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/module.c:2136-2145` (`_remote_debugging_BinaryReader_get_info_impl`). -/
def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn : CFunc :=
  { name := "_remote_debugging_BinaryReader_get_info_impl"
    pyFile := "Modules/_remote_debugging/module.c"
    lineStart := 2136
    lineEnd := 2145
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "reader")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Reader is closed")])) (.ret (.int 0))) .nop) (.ret (.call "binary_reader_get_info" [(.field (.var "self") "reader")]))) }

def c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "reader"))).truthy = false → (callCFuncRet c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn [(.ptr o_self)] h = (defaultCEnv "binary_reader_get_info" [(h.fields o_self "reader")] h).1))

theorem c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_thm : c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_spec := by unfold c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_spec c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:740-743` (`get_whence`). -/
def c_Modules__interpretersmodule_c_get_whence_L740_fn : CFunc :=
  { name := "get_whence"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 740
    lineEnd := 743
    params := ["interp"]
    body := (.ret (.call "_PyInterpreterState_GetWhence" [(.var "interp")])) }

def c_Modules__interpretersmodule_c_get_whence_L740_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Modules__interpretersmodule_c_get_whence_L740_fn [a_interp] h = (defaultCEnv "_PyInterpreterState_GetWhence" [a_interp] h).1

theorem c_Modules__interpretersmodule_c_get_whence_L740_thm : c_Modules__interpretersmodule_c_get_whence_L740_spec := by unfold c_Modules__interpretersmodule_c_get_whence_L740_spec c_Modules__interpretersmodule_c_get_whence_L740_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:789-802` (`get_summary`). -/
def c_Modules__interpretersmodule_c_get_summary_L789_fn : CFunc :=
  { name := "get_summary"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 789
    lineEnd := 802
    params := ["interp"]
    body := (.seq (.callAssign "idobj" "_PyInterpreterState_GetIDObject" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "idobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "whenceobj" "PyLong_FromLong" [(.call "get_whence" [(.var "interp")])]) (.seq (.ifElse (.binop .eq (.var "whenceobj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "idobj")])) (.ret (.int 0))) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "idobj"), (.var "whenceobj")])))))) }

def c_Modules__interpretersmodule_c_get_summary_L789_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_get_summary_L789_fn [a_interp] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [(defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).1] (defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_get_summary_L789_fn [a_interp] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [(defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).1] (defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_get_summary_L789_fn [a_interp] h = (defaultCEnv "_PyTuple_FromPairSteal" [(defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).1, (defaultCEnv "PyLong_FromLong" [(defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).1] (defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).2).1] (defaultCEnv "PyLong_FromLong" [(defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).1] (defaultCEnv "get_whence" [a_interp] (defaultCEnv "_PyInterpreterState_GetIDObject" [a_interp] h).2).2).2).1))

theorem c_Modules__interpretersmodule_c_get_summary_L789_thm : c_Modules__interpretersmodule_c_get_summary_L789_spec := by unfold c_Modules__interpretersmodule_c_get_summary_L789_spec c_Modules__interpretersmodule_c_get_summary_L789_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1003-1012` (`_interpreters_get_current_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_fn : CFunc :=
  { name := "_interpreters_get_current_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1003
    lineEnd := 1012
    params := ["module"]
    body := (.seq (.callAssign "interp" "_get_current_interp" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyInterpreterState_IsReady" [(.var "interp")])])) (.ret (.call "get_summary" [(.var "interp")]))))) }

def c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "_get_current_interp" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_fn [a_module] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_interp" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_fn [a_module] h = (defaultCEnv "get_summary" [(defaultCEnv "_get_current_interp" [] h).1] (defaultCEnv "_get_current_interp" [] h).2).1))

theorem c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_thm : c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_spec := by unfold c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_spec c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1022-1028` (`_interpreters_get_main_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_fn : CFunc :=
  { name := "_interpreters_get_main_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1022
    lineEnd := 1028
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_Main" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyInterpreterState_IsReady" [(.var "interp")])])) (.ret (.call "get_summary" [(.var "interp")])))) }

def c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_fn [a_module] h = (defaultCEnv "get_summary" [(defaultCEnv "_PyInterpreterState_Main" [] h).1] (defaultCEnv "_PyInterpreterState_Main" [] h).2).1

theorem c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_thm : c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_spec := by unfold c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_spec c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1094-1103` (`_handle_script_error`). -/
def c_Modules__interpretersmodule_c__handle_script_error_L1094_fn : CFunc :=
  { name := "_handle_script_error"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1094
    lineEnd := 1103
    params := ["runres"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "runres") "result") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "runres") "excinfo") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.field (.var "runres") "excinfo"))))) }

def c_Modules__interpretersmodule_c__handle_script_error_L1094_spec : Prop :=
  ∀ (h : CHeap) (o_runres : Nat),
    (((evalBinOp .eq (h.fields o_runres "excinfo") (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__handle_script_error_L1094_fn [(.ptr o_runres)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_runres "excinfo") (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__handle_script_error_L1094_fn [(.ptr o_runres)] h = (h.fields o_runres "excinfo")))

theorem c_Modules__interpretersmodule_c__handle_script_error_L1094_thm : c_Modules__interpretersmodule_c__handle_script_error_L1094_spec := by unfold c_Modules__interpretersmodule_c__handle_script_error_L1094_spec c_Modules__interpretersmodule_c__handle_script_error_L1094_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1339-1348` (`_interpreters_is_shareable_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn : CFunc :=
  { name := "_interpreters_is_shareable_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1339
    lineEnd := 1348
    params := ["module", "obj"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.call "_PyObject_CheckXIData" [(.var "tstate"), (.var "obj")]) (.int 0)) (.ret (.call "__cwp_Py_True" [])) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.call "__cwp_Py_False" []))))) }

def c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_CheckXIData" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_obj] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn [a_module, a_obj] h = (.bool true))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_CheckXIData" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_obj] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn [a_module, a_obj] h).exc = none ∧ callCFuncRet c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn [a_module, a_obj] h = (.bool false)))

theorem c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_thm : c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_spec := by unfold c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_spec c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1361-1375` (`_interpreters_is_running_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_fn : CFunc :=
  { name := "_interpreters_is_running_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1361
    lineEnd := 1375
    params := ["module", "id", "restricted"]
    body := (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "check if running for")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "is_running_main" [(.var "interp")]) (.ret (.call "__cwp_Py_True" [])) .nop) (.ret (.call "__cwp_Py_False" [])))))) }

def c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_restricted : CVal),
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_fn [a_module, a_id, a_restricted] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).1 (.int 0))).truthy = false → ((defaultCEnv "is_running_main" [(defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).1] (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).2).1).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_fn [a_module, a_id, a_restricted] h = (.bool true))) ∧
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).1 (.int 0))).truthy = false → ((defaultCEnv "is_running_main" [(defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).1] (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "check if running for")] h).2).1).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_fn [a_module, a_id, a_restricted] h = (.bool false)))

theorem c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_thm : c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_spec := by unfold c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_spec c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1426-1436` (`_interpreters_whence_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_fn : CFunc :=
  { name := "_interpreters_whence_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1426
    lineEnd := 1436
    params := ["module", "id"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_LookUpIDObject" [(.var "id")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "whence" "get_whence" [(.var "interp")]) (.ret (.call "PyLong_FromLong" [(.var "whence")]))))) }

def c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_fn [a_module, a_id] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_fn [a_module, a_id] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "get_whence" [(defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).1] (defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).2).1] (defaultCEnv "get_whence" [(defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).1] (defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_id] h).2).2).1))

theorem c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_thm : c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_spec := by unfold c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_spec c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1449-1467` (`_interpreters_incref_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_fn : CFunc :=
  { name := "_interpreters_incref_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1449
    lineEnd := 1467
    params := ["module", "id", "implieslink", "restricted"]
    body := (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "incref")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "implieslink") (.exprStmt (.call "_PyInterpreterState_RequireIDRef" [(.var "interp"), (.int 1)])) .nop) (.seq (.exprStmt (.call "_PyInterpreterState_IDIncref" [(.var "interp")])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_implieslink : CVal) (a_restricted : CVal),
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "incref")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_fn [a_module, a_id, a_implieslink, a_restricted] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "incref")] h).1 (.int 0))).truthy = false → (a_implieslink).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_fn [a_module, a_id, a_implieslink, a_restricted] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "incref")] h).1 (.int 0))).truthy = false → (a_implieslink).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_fn [a_module, a_id, a_implieslink, a_restricted] h = (.opaque "Py_None" [])))

theorem c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_thm : c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_spec := by unfold c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_spec c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1479-1492` (`_interpreters_decref_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_fn : CFunc :=
  { name := "_interpreters_decref_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1479
    lineEnd := 1492
    params := ["module", "id", "restricted"]
    body := (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "decref")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyInterpreterState_IDDecref" [(.var "interp")])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_restricted : CVal),
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "decref")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_fn [a_module, a_id, a_restricted] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "resolve_interp" [a_id, a_restricted, (.int 1), (.str "decref")] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_fn [a_module, a_id, a_restricted] h = (.opaque "Py_None" [])))

theorem c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_thm : c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_spec := by unfold c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_spec c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1648-1653` (`module_traverse`). -/
def c_Modules__interpretersmodule_c_module_traverse_L1648_fn : CFunc :=
  { name := "module_traverse"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1648
    lineEnd := 1653
    params := ["mod", "visit", "arg"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.call "traverse_module_state" [(.var "state"), (.var "visit"), (.var "arg")])))) }

def c_Modules__interpretersmodule_c_module_traverse_L1648_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_visit : CVal) (a_arg : CVal),
    callCFuncRet c_Modules__interpretersmodule_c_module_traverse_L1648_fn [a_mod, a_visit, a_arg] h = (defaultCEnv "traverse_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1, a_visit, a_arg] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpretersmodule_c_module_traverse_L1648_thm : c_Modules__interpretersmodule_c_module_traverse_L1648_spec := by unfold c_Modules__interpretersmodule_c_module_traverse_L1648_spec c_Modules__interpretersmodule_c_module_traverse_L1648_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1656-1661` (`module_clear`). -/
def c_Modules__interpretersmodule_c_module_clear_L1656_fn : CFunc :=
  { name := "module_clear"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1656
    lineEnd := 1661
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.call "clear_module_state" [(.var "state")])))) }

def c_Modules__interpretersmodule_c_module_clear_L1656_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpretersmodule_c_module_clear_L1656_fn [a_mod] h = (defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).1

theorem c_Modules__interpretersmodule_c_module_clear_L1656_thm : c_Modules__interpretersmodule_c_module_clear_L1656_spec := by unfold c_Modules__interpretersmodule_c_module_clear_L1656_spec c_Modules__interpretersmodule_c_module_clear_L1656_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-odictobject-c-odict-reversed-L1318"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_reversed"]
    statement := "odict_reversed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1318-1322"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_reversed_L1318_spec
    thm := some ``c_Objects_odictobject_c_odict_reversed_L1318_thm },
  { id := "c-wp-Objects-odictobject-c-odict-richcompare-L1538"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_richcompare"]
    statement := "odict_richcompare satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1538-1545"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_richcompare_L1538_spec
    thm := some ``c_Objects_odictobject_c_odict_richcompare_L1538_thm },
  { id := "c-wp-Objects-odictobject-c-odict-iter-L1550"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_iter"]
    statement := "odict_iter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/odictobject.c:1550-1553"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_iter_L1550_spec
    thm := some ``c_Objects_odictobject_c_odict_iter_L1550_thm },
  { id := "c-wp-Objects-odictobject-c-odict-init-L1558"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_init"]
    statement := "odict_init satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/odictobject.c:1558-1579"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_init_L1558_spec
    thm := some ``c_Objects_odictobject_c_odict_init_L1558_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-g-c6b63e-L2157"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader_get_stats_impl"]
    statement := "_remote_debugging_BinaryReader_get_stats_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2157-2165"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_stats_impl_L2157_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-c-d9376a-L2174"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader_close_impl"]
    statement := "_remote_debugging_BinaryReader_close_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2174-2182"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_close_impl_L2174_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-e-97d441-L2191"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader___enter___impl"]
    statement := "_remote_debugging_BinaryReader___enter___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:2191-2196"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___enter___impl_L2191_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-e-a87650-L2208"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader___exit___impl"]
    statement := "_remote_debugging_BinaryReader___exit___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2208-2219"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader___exit___impl_L2208_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-zstd-available-impl-L2299"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_zstd_available_impl"]
    statement := "_remote_debugging_zstd_available_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:2299-2303"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_zstd_available_impl_L2299_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-get-child-pids-impl-L2334"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_get_child_pids_impl"]
    statement := "_remote_debugging_get_child_pids_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:2334-2339"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_get_child_pids_impl_L2334_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-is-python-proc-995f4a-L2350"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_is_python_process_impl"]
    statement := "_remote_debugging_is_python_process_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2350-2369"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_is_python_process_impl_L2350_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-get-gc-stats-impl-L2400"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_get_gc_stats_impl"]
    statement := "_remote_debugging_get_gc_stats_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2400-2415"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_get_gc_stats_impl_L2400_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-current-interp-L37"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_get_current_interp"]
    statement := "_get_current_interp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:37-42"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__get_current_interp_L37_spec
    thm := some ``c_Modules__interpretersmodule_c__get_current_interp_L37_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-current-module-L48"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_get_current_module"]
    statement := "_get_current_module satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:48-61"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__get_current_module_L48_spec
    thm := some ``c_Modules__interpretersmodule_c__get_current_module_L48_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-RemoteUnwinder-afb50a-L1274"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_RemoteUnwinder_resume_threads_impl"]
    statement := "_remote_debugging_RemoteUnwinder_resume_threads_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1274-1290"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_RemoteUnwinder_resume_threads_impl_L1274_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-GCMonitor-init-impl-L1437"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_GCMonitor___init___impl"]
    statement := "_remote_debugging_GCMonitor___init___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:1437-1442"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_GCMonitor___init___impl_L1437_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-free-L1694"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["remote_debugging_free"]
    statement := "remote_debugging_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_remote_debugging/module.c:1694-1697"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_spec
    thm := some ``c_Modules__remote_debugging_module_c_remote_debugging_free_L1694_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-f-9286a9-L1885"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter_finalize_impl"]
    statement := "_remote_debugging_BinaryWriter_finalize_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1885-1898"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_finalize_impl_L1885_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-c-12286e-L1907"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter_close_impl"]
    statement := "_remote_debugging_BinaryWriter_close_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1907-1915"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_close_impl_L1907_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-e-447908-L1924"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter___enter___impl"]
    statement := "_remote_debugging_BinaryWriter___enter___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/module.c:1924-1929"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter___enter___impl_L1924_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryWriter-g-a3fc18-L1976"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryWriter_get_stats_impl"]
    statement := "_remote_debugging_BinaryWriter_get_stats_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:1976-1984"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryWriter_get_stats_impl_L1976_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-r-966796-L2108"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader_replay_impl"]
    statement := "_remote_debugging_BinaryReader_replay_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2108-2124"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_replay_impl_L2108_thm },
  { id := "c-wp-Modules-remote-debugging-module-c-remote-debugging-BinaryReader-g-5e659e-L2136"
    pyFile := "Modules/_remote_debugging/module.c"
    pyFns := ["_remote_debugging_BinaryReader_get_info_impl"]
    statement := "_remote_debugging_BinaryReader_get_info_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/module.c:2136-2145"
    status := .proven
    prop := ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_spec
    thm := some ``c_Modules__remote_debugging_module_c__remote_debugging_BinaryReader_get_info_impl_L2136_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-whence-L740"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["get_whence"]
    statement := "get_whence satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:740-743"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_get_whence_L740_spec
    thm := some ``c_Modules__interpretersmodule_c_get_whence_L740_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-summary-L789"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["get_summary"]
    statement := "get_summary satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:789-802"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_get_summary_L789_spec
    thm := some ``c_Modules__interpretersmodule_c_get_summary_L789_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-get-current-impl-L1003"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_get_current_impl"]
    statement := "_interpreters_get_current_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1003-1012"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_get_current_impl_L1003_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-get-main-impl-L1022"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_get_main_impl"]
    statement := "_interpreters_get_main_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:1022-1028"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_get_main_impl_L1022_thm },
  { id := "c-wp-Modules-interpretersmodule-c-handle-script-error-L1094"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_handle_script_error"]
    statement := "_handle_script_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1094-1103"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__handle_script_error_L1094_spec
    thm := some ``c_Modules__interpretersmodule_c__handle_script_error_L1094_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-is-shareable-impl-L1339"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_is_shareable_impl"]
    statement := "_interpreters_is_shareable_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1339-1348"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_is_shareable_impl_L1339_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-is-running-impl-L1361"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_is_running_impl"]
    statement := "_interpreters_is_running_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:1361-1375"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_is_running_impl_L1361_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-whence-impl-L1426"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_whence_impl"]
    statement := "_interpreters_whence_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1426-1436"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_whence_impl_L1426_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-incref-impl-L1449"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_incref_impl"]
    statement := "_interpreters_incref_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:1449-1467"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_incref_impl_L1449_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-decref-impl-L1479"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_decref_impl"]
    statement := "_interpreters_decref_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1479-1492"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_decref_impl_L1479_thm },
  { id := "c-wp-Modules-interpretersmodule-c-module-traverse-L1648"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["module_traverse"]
    statement := "module_traverse satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:1648-1653"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_module_traverse_L1648_spec
    thm := some ``c_Modules__interpretersmodule_c_module_traverse_L1648_thm },
  { id := "c-wp-Modules-interpretersmodule-c-module-clear-L1656"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["module_clear"]
    statement := "module_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:1656-1661"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_module_clear_L1656_spec
    thm := some ``c_Modules__interpretersmodule_c_module_clear_L1656_thm }
]

end PyLean.CWP.CWave7e
