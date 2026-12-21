import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave3c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_zoneinfo.c:841-856` (`zoneinfo_ZoneInfo__unpickle_impl`). -/
def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_fn : CFunc :=
  { name := "zoneinfo_ZoneInfo__unpickle_impl"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 841
    lineEnd := 856
    params := ["type", "cls", "key", "from_cache"]
    body := (.ifElse (.var "from_cache") (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "type")])) (.seq (.callAssign "rv" "zoneinfo_ZoneInfo_impl" [(.var "type"), (.var "key")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "rv"))))) (.seq (.callAssign "state" "zoneinfo_get_state_by_cls" [(.var "cls")]) (.ret (.call "zoneinfo_new_instance" [(.var "state"), (.var "type"), (.var "key")])))) }

def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_key : CVal) (a_from_cache : CVal),
    ((a_from_cache).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_fn [a_type, a_cls, a_key, a_from_cache] h = (defaultCEnv "zoneinfo_ZoneInfo_impl" [a_type, a_key] h).1)) ∧
    ((a_from_cache).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_fn [a_type, a_cls, a_key, a_from_cache] h = (defaultCEnv "zoneinfo_new_instance" [(defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).1, a_type, a_key] (defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).2).1))

theorem c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_thm : c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_spec c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_fn; c_wp

/-- Mirror of `Objects/picklebufobject.c:103-108` (`picklebuf_clear`). -/
def c_Objects_picklebufobject_c_picklebuf_clear_L103_fn : CFunc :=
  { name := "picklebuf_clear"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 103
    lineEnd := 108
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.field (.var "self") "view"))])) (.ret (.int 0)))) }

def c_Objects_picklebufobject_c_picklebuf_clear_L103_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Objects_picklebufobject_c_picklebuf_clear_L103_fn [(.ptr o_op)] h = (.int 0)

theorem c_Objects_picklebufobject_c_picklebuf_clear_L103_thm : c_Objects_picklebufobject_c_picklebuf_clear_L103_spec := by unfold c_Objects_picklebufobject_c_picklebuf_clear_L103_spec c_Objects_picklebufobject_c_picklebuf_clear_L103_fn; c_wp

/-- Mirror of `Objects/picklebufobject.c:193-198` (`picklebuf_release`). -/
def c_Objects_picklebufobject_c_picklebuf_release_L193_fn : CFunc :=
  { name := "picklebuf_release"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 193
    lineEnd := 198
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.field (.var "self") "view"))])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Objects_picklebufobject_c_picklebuf_release_L193_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_picklebufobject_c_picklebuf_release_L193_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Objects_picklebufobject_c_picklebuf_release_L193_thm : c_Objects_picklebufobject_c_picklebuf_release_L193_spec := by unfold c_Objects_picklebufobject_c_picklebuf_release_L193_spec c_Objects_picklebufobject_c_picklebuf_release_L193_fn; c_wp

/-- Mirror of `Python/frame.c:147-151` (`PyUnstable_InterpreterFrame_GetLine`). -/
def c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_fn : CFunc :=
  { name := "PyUnstable_InterpreterFrame_GetLine"
    pyFile := "Python/frame.c"
    lineStart := 147
    lineEnd := 151
    params := ["frame"]
    body := (.seq (.assignLocal "addr" (.binop .mul (.binop .sub (.field (.var "frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.var "frame")])) (.opaque "sizeof__Py_CODEUNIT" []))) (.ret (.call "PyCode_Addr2Line" [(.call "_PyFrame_GetCode" [(.var "frame")]), (.var "addr")]))) }

def c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_fn [(.ptr o_frame)] h = (defaultCEnv "PyCode_Addr2Line" [(defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "_PyFrame_GetBytecode" [(.ptr o_frame)] h).2).1, (evalBinOp .mul (evalBinOp .sub (h.fields o_frame "instr_ptr") (defaultCEnv "_PyFrame_GetBytecode" [(.ptr o_frame)] h).1) (.opaque "sizeof__Py_CODEUNIT" []))] (defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "_PyFrame_GetBytecode" [(.ptr o_frame)] h).2).2).1

theorem c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_thm : c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_spec := by unfold c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_spec c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_fn; c_wp

/-- Mirror of `Python/remote_debugging.c:12-14` (`init_proc_handle`). -/
def c_Python_remote_debugging_c_init_proc_handle_L12_fn : CFunc :=
  { name := "init_proc_handle"
    pyFile := "Python/remote_debugging.c"
    lineStart := 12
    lineEnd := 14
    params := ["handle", "pid"]
    body := (.ret (.call "_Py_RemoteDebug_InitProcHandle" [(.var "handle"), (.var "pid")])) }

def c_Python_remote_debugging_c_init_proc_handle_L12_spec : Prop :=
  ∀ (h : CHeap) (a_handle : CVal) (a_pid : CVal),
    callCFuncRet c_Python_remote_debugging_c_init_proc_handle_L12_fn [a_handle, a_pid] h = (defaultCEnv "_Py_RemoteDebug_InitProcHandle" [a_handle, a_pid] h).1

theorem c_Python_remote_debugging_c_init_proc_handle_L12_thm : c_Python_remote_debugging_c_init_proc_handle_L12_spec := by unfold c_Python_remote_debugging_c_init_proc_handle_L12_spec c_Python_remote_debugging_c_init_proc_handle_L12_fn; c_wp

/-- Mirror of `Python/remote_debugging.c:17-19` (`cleanup_proc_handle`). -/
def c_Python_remote_debugging_c_cleanup_proc_handle_L17_fn : CFunc :=
  { name := "cleanup_proc_handle"
    pyFile := "Python/remote_debugging.c"
    lineStart := 17
    lineEnd := 19
    params := ["handle"]
    body := (.exprStmt (.call "_Py_RemoteDebug_CleanupProcHandle" [(.var "handle")])) }

def c_Python_remote_debugging_c_cleanup_proc_handle_L17_spec : Prop :=
  ∀ (h : CHeap) (a_handle : CVal),
    (callCFuncHeap c_Python_remote_debugging_c_cleanup_proc_handle_L17_fn [a_handle] h).fields = ((defaultCEnv "_Py_RemoteDebug_CleanupProcHandle" [a_handle] h).2).fields ∧
    (callCFuncHeap c_Python_remote_debugging_c_cleanup_proc_handle_L17_fn [a_handle] h).exc = ((defaultCEnv "_Py_RemoteDebug_CleanupProcHandle" [a_handle] h).2).exc

theorem c_Python_remote_debugging_c_cleanup_proc_handle_L17_thm : c_Python_remote_debugging_c_cleanup_proc_handle_L17_spec := by unfold c_Python_remote_debugging_c_cleanup_proc_handle_L17_spec c_Python_remote_debugging_c_cleanup_proc_handle_L17_fn; c_wp

/-- Mirror of `Python/remote_debugging.c:22-25` (`read_memory`). -/
def c_Python_remote_debugging_c_read_memory_L22_fn : CFunc :=
  { name := "read_memory"
    pyFile := "Python/remote_debugging.c"
    lineStart := 22
    lineEnd := 25
    params := ["handle", "remote_address", "len", "dst"]
    body := (.ret (.call "_Py_RemoteDebug_ReadRemoteMemory" [(.var "handle"), (.var "remote_address"), (.var "len"), (.var "dst")])) }

def c_Python_remote_debugging_c_read_memory_L22_spec : Prop :=
  ∀ (h : CHeap) (a_handle : CVal) (a_remote_address : CVal) (a_len : CVal) (a_dst : CVal),
    callCFuncRet c_Python_remote_debugging_c_read_memory_L22_fn [a_handle, a_remote_address, a_len, a_dst] h = (defaultCEnv "_Py_RemoteDebug_ReadRemoteMemory" [a_handle, a_remote_address, a_len, a_dst] h).1

theorem c_Python_remote_debugging_c_read_memory_L22_thm : c_Python_remote_debugging_c_read_memory_L22_spec := by unfold c_Python_remote_debugging_c_read_memory_L22_spec c_Python_remote_debugging_c_read_memory_L22_fn; c_wp

/-- Mirror of `Python/remote_debugging.c:29-32` (`write_memory`). -/
def c_Python_remote_debugging_c_write_memory_L29_fn : CFunc :=
  { name := "write_memory"
    pyFile := "Python/remote_debugging.c"
    lineStart := 29
    lineEnd := 32
    params := ["handle", "remote_address", "len", "src"]
    body := (.ret (.call "_Py_RemoteDebug_WriteRemoteMemory" [(.var "handle"), (.var "remote_address"), (.var "len"), (.var "src")])) }

def c_Python_remote_debugging_c_write_memory_L29_spec : Prop :=
  ∀ (h : CHeap) (a_handle : CVal) (a_remote_address : CVal) (a_len : CVal) (a_src : CVal),
    callCFuncRet c_Python_remote_debugging_c_write_memory_L29_fn [a_handle, a_remote_address, a_len, a_src] h = (defaultCEnv "_Py_RemoteDebug_WriteRemoteMemory" [a_handle, a_remote_address, a_len, a_src] h).1

theorem c_Python_remote_debugging_c_write_memory_L29_thm : c_Python_remote_debugging_c_write_memory_L29_spec := by unfold c_Python_remote_debugging_c_write_memory_L29_spec c_Python_remote_debugging_c_write_memory_L29_fn; c_wp

/-- Mirror of `Python/remote_debugging.c:35-38` (`is_prerelease_version`). -/
def c_Python_remote_debugging_c_is_prerelease_version_L35_fn : CFunc :=
  { name := "is_prerelease_version"
    pyFile := "Python/remote_debugging.c"
    lineStart := 35
    lineEnd := 38
    params := ["version"]
    body := (.ret (.binop .ne (.binop .band (.var "version") (.int 240)) (.int 240))) }

def c_Python_remote_debugging_c_is_prerelease_version_L35_spec : Prop :=
  ∀ (h : CHeap) (a_version : CVal),
    callCFuncRet c_Python_remote_debugging_c_is_prerelease_version_L35_fn [a_version] h = (evalBinOp .ne (evalBinOp .band a_version (.int 240)) (.int 240))

theorem c_Python_remote_debugging_c_is_prerelease_version_L35_thm : c_Python_remote_debugging_c_is_prerelease_version_L35_spec := by unfold c_Python_remote_debugging_c_is_prerelease_version_L35_spec c_Python_remote_debugging_c_is_prerelease_version_L35_fn; c_wp

/-- Mirror of `Modules/_bisectmodule.c:25-30` (`get_bisect_state`). -/
def c_Modules__bisectmodule_c_get_bisect_state_L25_fn : CFunc :=
  { name := "get_bisect_state"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 25
    lineEnd := 30
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules__bisectmodule_c_get_bisect_state_L25_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__bisectmodule_c_get_bisect_state_L25_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules__bisectmodule_c_get_bisect_state_L25_thm : c_Modules__bisectmodule_c_get_bisect_state_L25_spec := by unfold c_Modules__bisectmodule_c_get_bisect_state_L25_spec c_Modules__bisectmodule_c_get_bisect_state_L25_fn; c_wp

/-- Mirror of `Modules/_bisectmodule.c:170-175` (`_bisect_bisect_right_impl`). -/
def c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_fn : CFunc :=
  { name := "_bisect_bisect_right_impl"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 170
    lineEnd := 175
    params := ["module", "a", "x", "lo", "hi", "key"]
    body := (.ret (.call "internal_bisect_right" [(.var "a"), (.var "x"), (.var "lo"), (.var "hi"), (.var "key")])) }

def c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_a : CVal) (a_x : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    callCFuncRet c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_fn [a_module, a_a, a_x, a_lo, a_hi, a_key] h = (defaultCEnv "internal_bisect_right" [a_a, a_x, a_lo, a_hi, a_key] h).1

theorem c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_thm : c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_spec := by unfold c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_spec c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_fn; c_wp

/-- Mirror of `Modules/_bisectmodule.c:351-356` (`_bisect_bisect_left_impl`). -/
def c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_fn : CFunc :=
  { name := "_bisect_bisect_left_impl"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 351
    lineEnd := 356
    params := ["module", "a", "x", "lo", "hi", "key"]
    body := (.ret (.call "internal_bisect_left" [(.var "a"), (.var "x"), (.var "lo"), (.var "hi"), (.var "key")])) }

def c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_a : CVal) (a_x : CVal) (a_lo : CVal) (a_hi : CVal) (a_key : CVal),
    callCFuncRet c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_fn [a_module, a_a, a_x, a_lo, a_hi, a_key] h = (defaultCEnv "internal_bisect_left" [a_a, a_x, a_lo, a_hi, a_key] h).1

theorem c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_thm : c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_spec := by unfold c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_spec c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_fn; c_wp

/-- Mirror of `Modules/_bisectmodule.c:438-441` (`bisect_free`). -/
def c_Modules__bisectmodule_c_bisect_free_L438_fn : CFunc :=
  { name := "bisect_free"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 438
    lineEnd := 441
    params := ["module"]
    body := (.exprStmt (.call "bisect_clear" [(.var "module")])) }

def c_Modules__bisectmodule_c_bisect_free_L438_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__bisectmodule_c_bisect_free_L438_fn [a_module] h).fields = ((defaultCEnv "bisect_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__bisectmodule_c_bisect_free_L438_fn [a_module] h).exc = ((defaultCEnv "bisect_clear" [a_module] h).2).exc

theorem c_Modules__bisectmodule_c_bisect_free_L438_thm : c_Modules__bisectmodule_c_bisect_free_L438_spec := by unfold c_Modules__bisectmodule_c_bisect_free_L438_spec c_Modules__bisectmodule_c_bisect_free_L438_fn; c_wp

/-- Mirror of `Objects/picklebufobject.c:55-67` (`PyPickleBuffer_Release`). -/
def c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_fn : CFunc :=
  { name := "PyPickleBuffer_Release"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 55
    lineEnd := 67
    params := ["obj"]
    body := (.seq (.assignLocal "self" (.var "obj")) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyPickleBuffer_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected PickleBuffer, %.200s found"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.field (.var "self") "view"))])) (.ret (.int 0))))) }

def c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_obj), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_fn [(.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_fn [(.ptr o_obj)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_obj), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_fn [(.ptr o_obj)] h = (.int 0)))

theorem c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_thm : c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_spec := by unfold c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_spec c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-ZoneInfo-unpickle-impl-L841"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_ZoneInfo__unpickle_impl"]
    statement := "zoneinfo_ZoneInfo__unpickle_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zoneinfo.c:841-856"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo__unpickle_impl_L841_thm },
  { id := "c-wp-Objects-picklebufobject-c-picklebuf-clear-L103"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["picklebuf_clear"]
    statement := "picklebuf_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/picklebufobject.c:103-108"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_picklebuf_clear_L103_spec
    thm := some ``c_Objects_picklebufobject_c_picklebuf_clear_L103_thm },
  { id := "c-wp-Objects-picklebufobject-c-picklebuf-release-L193"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["picklebuf_release"]
    statement := "picklebuf_release satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/picklebufobject.c:193-198"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_picklebuf_release_L193_spec
    thm := some ``c_Objects_picklebufobject_c_picklebuf_release_L193_thm },
  { id := "c-wp-Python-frame-c-PyUnstable-InterpreterFrame-GetLine-L147"
    pyFile := "Python/frame.c"
    pyFns := ["PyUnstable_InterpreterFrame_GetLine"]
    statement := "PyUnstable_InterpreterFrame_GetLine satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/frame.c:147-151"
    status := .proven
    prop := ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_spec
    thm := some ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetLine_L147_thm },
  { id := "c-wp-Python-remote-debugging-c-init-proc-handle-L12"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["init_proc_handle"]
    statement := "init_proc_handle satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/remote_debugging.c:12-14"
    status := .proven
    prop := ``c_Python_remote_debugging_c_init_proc_handle_L12_spec
    thm := some ``c_Python_remote_debugging_c_init_proc_handle_L12_thm },
  { id := "c-wp-Python-remote-debugging-c-cleanup-proc-handle-L17"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["cleanup_proc_handle"]
    statement := "cleanup_proc_handle satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/remote_debugging.c:17-19"
    status := .proven
    prop := ``c_Python_remote_debugging_c_cleanup_proc_handle_L17_spec
    thm := some ``c_Python_remote_debugging_c_cleanup_proc_handle_L17_thm },
  { id := "c-wp-Python-remote-debugging-c-read-memory-L22"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["read_memory"]
    statement := "read_memory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/remote_debugging.c:22-25"
    status := .proven
    prop := ``c_Python_remote_debugging_c_read_memory_L22_spec
    thm := some ``c_Python_remote_debugging_c_read_memory_L22_thm },
  { id := "c-wp-Python-remote-debugging-c-write-memory-L29"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["write_memory"]
    statement := "write_memory satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/remote_debugging.c:29-32"
    status := .proven
    prop := ``c_Python_remote_debugging_c_write_memory_L29_spec
    thm := some ``c_Python_remote_debugging_c_write_memory_L29_thm },
  { id := "c-wp-Python-remote-debugging-c-is-prerelease-version-L35"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["is_prerelease_version"]
    statement := "is_prerelease_version satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/remote_debugging.c:35-38"
    status := .proven
    prop := ``c_Python_remote_debugging_c_is_prerelease_version_L35_spec
    thm := some ``c_Python_remote_debugging_c_is_prerelease_version_L35_thm },
  { id := "c-wp-Modules-bisectmodule-c-get-bisect-state-L25"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["get_bisect_state"]
    statement := "get_bisect_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bisectmodule.c:25-30"
    status := .proven
    prop := ``c_Modules__bisectmodule_c_get_bisect_state_L25_spec
    thm := some ``c_Modules__bisectmodule_c_get_bisect_state_L25_thm },
  { id := "c-wp-Modules-bisectmodule-c-bisect-bisect-right-impl-L170"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["_bisect_bisect_right_impl"]
    statement := "_bisect_bisect_right_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bisectmodule.c:170-175"
    status := .proven
    prop := ``c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_spec
    thm := some ``c_Modules__bisectmodule_c__bisect_bisect_right_impl_L170_thm },
  { id := "c-wp-Modules-bisectmodule-c-bisect-bisect-left-impl-L351"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["_bisect_bisect_left_impl"]
    statement := "_bisect_bisect_left_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bisectmodule.c:351-356"
    status := .proven
    prop := ``c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_spec
    thm := some ``c_Modules__bisectmodule_c__bisect_bisect_left_impl_L351_thm },
  { id := "c-wp-Modules-bisectmodule-c-bisect-free-L438"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["bisect_free"]
    statement := "bisect_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_bisectmodule.c:438-441"
    status := .proven
    prop := ``c_Modules__bisectmodule_c_bisect_free_L438_spec
    thm := some ``c_Modules__bisectmodule_c_bisect_free_L438_thm },
  { id := "c-wp-Objects-picklebufobject-c-PyPickleBuffer-Release-L55"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["PyPickleBuffer_Release"]
    statement := "PyPickleBuffer_Release satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/picklebufobject.c:55-67"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_spec
    thm := some ``c_Objects_picklebufobject_c_PyPickleBuffer_Release_L55_thm }
]

end PyLean.CWP.CWave3c
