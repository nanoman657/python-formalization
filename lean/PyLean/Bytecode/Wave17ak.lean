import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17ak): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17ak

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_code (k_3 : Val) : Code :=
{
  name := "_execute_module"
  qualname := "_execute_module"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nExecute a Python module.\n\nArgs:\n    module_name: Name of the module to execute\n    module_args: Arguments to pass to the module\n\nRaises:\n    TargetError: If module cannot be found\n", .str "__main__.py", .str "__main__", k_3, .str "Module '", .str "' not found: "]
  names := #["sys", "argv", "runpy", "run_module", "ImportError", "TargetError"]
  localsplusnames := #["module_name", "module_args", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .DELETE_FAST, arg := 2 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 25, 49, 0, 177, 11, 65, 19, 3, 188, 18, 65, 14, 3, 193, 14, 5, 65, 19, 3]
}

def w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.binaryOp ctx 0 (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (arg1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "__main__.py"] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt12 : Rt) (k_3 arg1 res1 g3 g6 a9 arg0 callkw11 : Val) (kw10 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.binaryOp ctx 0 (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (arg1) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str "__main__.py"] : List Val).toArray) }) = .ok res1 rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.setAttr ctx (g3) "argv" (res1) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "runpy" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "run_module" (rt7) = .ok a9 rt8) →
    (kwNames (k_3) (rt8) = .ok kw10 (rt8)) →
    (methodParts (a9) (rt8) = .ok none (rt8)) →
    (isFunction (a9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) [arg0, .str "__main__", .bool true]) kw10 (rt8) = .ok callkw11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_wp : w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_spec := by
  unfold w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___code (k_2 : Val) : Code :=
{
  name := "__init__"
  qualname := "BinaryCollector.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 4
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Create a new binary collector.\n\nArgs:\n    filename: Path to output binary file\n    sample_interval_usec: Sampling interval in microseconds\n    skip_idle: If True, skip idle threads (not used in binary format)\n    compression: 'auto', 'zstd', 'none', or int (0=none, 1=zstd)\n    mode: Profiling mode, or None if unknown\n    capture_config: Mapping of capture feature names to booleans, or\n        None if the capture configuration is unknown\n", .int (1000000), k_2]
  names := #["filename", "sample_interval_usec", "skip_idle", "running", "_resolve_compression", "int", "time", "monotonic", "_remote_debugging", "BinaryWriter", "encode_capture_config", "_writer"]
  localsplusnames := #["self", "filename", "sample_interval_usec", "skip_idle", "compression", "mode", "capture_config", "compression_type", "start_time_us"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 18 }, { op := .LOAD_FAST, arg := 8 }, { op := .LOAD_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt23 rt26 rt28 rt31 rt32 : Rt) (k_2 arg1 arg0 arg2 arg3 g5 arg4 call7 g9 g11 a14 call15 res17 call19 g21 a24 arg5 g25 arg6 call27 callkw30 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "skip_idle" (arg3) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "running" (.bool true) (rt3) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_resolve_compression" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "int" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "time" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "monotonic" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) []) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (call15) (.int (1000000)) (rt16) = .ok res17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_remote_debugging" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "BinaryWriter" (rt22) = .ok a24 rt23) →
    (arg5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "encode_capture_config" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [arg6]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (kwNames (k_2) (rt28) = .ok kw29 (rt28)) →
    (methodParts (a24) (rt28) = .ok none (rt28)) →
    (isFunction (a24) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1, arg2, call19, call7, .int (-1), call27]) kw29 (rt28) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_writer" (callkw30) (rt31) = .ok () rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt23 rt26 rt28 rt31 rt32 : Rt) (k_2 arg1 arg0 arg2 arg3 g5 arg4 call7 g9 g11 a14 call15 res17 call19 g21 a24 arg5 g25 arg6 call27 callkw30 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "skip_idle" (arg3) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "running" (.bool true) (rt3) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_resolve_compression" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "int" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "time" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "monotonic" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) []) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (call15) (.int (1000000)) (rt16) = .ok res17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_remote_debugging" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "BinaryWriter" (rt22) = .ok a24 rt23) →
    (arg5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "encode_capture_config" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [arg6]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (kwNames (k_2) (rt28) = .ok kw29 (rt28)) →
    (methodParts (a24) (rt28) = .ok none (rt28)) →
    (isFunction (a24) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1, arg2, call19, call7, arg5, call27]) kw29 (rt28) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_writer" (callkw30) (rt31) = .ok () rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___wp : w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___spec := by
  unfold w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_code (k_4 : Val) : Code :=
{
  name := "collect"
  qualname := "BinaryCollector.collect"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Collect profiling data from stack frames.\n\nThis passes stack_frames directly to the C writer which handles\nall encoding and buffering.\n\nArgs:\n    stack_frames: List of InterpreterInfo objects from _remote_debugging\n    timestamp_us: Optional timestamp in microseconds. If not provided,\n                  uses time.monotonic() to generate one.\n", .int (1000000), .str "Warning: ", .str "; stopping early and keeping the data collected so far.", k_4]
  names := #["running", "int", "time", "monotonic", "_writer", "write_sample", "OverflowError", "limit_reached", "print", "sys", "stderr"]
  localsplusnames := #["self", "stack_frames", "timestamp_us", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 79 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 0, 27, 65, 29, 0, 193, 29, 11, 66, 54, 3, 193, 40, 65, 3, 66, 49, 3, 194, 49, 5, 66, 54, 3]
}

def w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_4 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt17 rt19 rt23 : Rt) (k_4 arg0 a2 arg2 g5 g7 a10 call11 res13 call15 a18 m20 self21 arg1 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "int" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "time" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "monotonic" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) []) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (call11) (.int (1000000)) (rt12) = .ok res13 rt14) →
    (methodParts (g5) (rt14) = .ok none (rt14)) →
    (isFunction (g5) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_writer" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "write_sample" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg1, call15]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 : Rt) (k_4 arg0 a2 arg2 a6 m8 self9 arg1 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_writer" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "write_sample" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, arg2]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_wp : w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_spec := by
  unfold w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___code : Code :=
{
  name := "__call__"
  qualname := "DiffFlamegraphAction.__call__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "diff_flamegraph"]
  names := #["format", "diff_baseline"]
  localsplusnames := #["self", "parser", "namespace", "values", "option_string"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg2) "format" (.str "diff_flamegraph") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg2 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.setAttr ctx (arg2) "format" (.str "diff_flamegraph") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg2) "diff_baseline" (arg3) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___wp : w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__parse_mode_code : Code :=
{
  name := "_parse_mode"
  qualname := "_parse_mode"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Convert mode string to mode constant.", .str "wall", .str "cpu", .str "gil", .str "exception"]
  names := #["PROFILING_MODE_WALL", "PROFILING_MODE_CPU", "PROFILING_MODE_GIL", "PROFILING_MODE_EXCEPTION"]
  localsplusnames := #["mode_string", "mode_map"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_cli_py__parse_mode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__parse_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PROFILING_MODE_WALL" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 : Rt) (g1 g3 g5 g7 mp9 arg0 res12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__parse_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "PROFILING_MODE_WALL" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "PROFILING_MODE_CPU" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "PROFILING_MODE_GIL" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "PROFILING_MODE_EXCEPTION" r = .ok g7 { r with rt := rt8 }) →
    (mkDict (rt8) = .ok mp9 rt10) →
    (∀ e, (dictFromItems e ([(.str "wall"), (g1), (.str "cpu"), (g3), (.str "gil"), (g5), (.str "exception"), (g7)]) (mp9) : RM Unit) (rt10) = .ok () rt11) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (mp9) (arg0) (rt11) = .ok res12 rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (res12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__parse_mode_wp : w17ak_Lib_profiling_sampling_cli_py__parse_mode_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__parse_mode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_code : Code :=
{
  name := "_sort_to_mode"
  qualname := "_sort_to_mode"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 14
  consts := #[.str "Convert sort choice string to SORT_MODE constant.", .str "nsamples", .str "tottime", .str "cumtime", .str "sample-pct", .str "cumul-pct", .str "nsamples-cumul", .str "name"]
  names := #["SORT_MODE_NSAMPLES", "SORT_MODE_TOTTIME", "SORT_MODE_CUMTIME", "SORT_MODE_SAMPLE_PCT", "SORT_MODE_CUMUL_PCT", "SORT_MODE_NSAMPLES_CUMUL", "get"]
  localsplusnames := #["sort_choice", "sort_map"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BUILD_MAP, arg := 7 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SORT_MODE_NSAMPLES" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt16 rt20 rt22 : Rt) (g1 g3 g5 g7 g9 g11 mp13 m17 self18 arg0 g19 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SORT_MODE_NSAMPLES" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "SORT_MODE_TOTTIME" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "SORT_MODE_CUMTIME" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "SORT_MODE_SAMPLE_PCT" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "SORT_MODE_CUMUL_PCT" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "SORT_MODE_NSAMPLES_CUMUL" r = .ok g11 { r with rt := rt12 }) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e ([(.str "nsamples"), (g1), (.str "tottime"), (g3), (.str "cumtime"), (g5), (.str "sample-pct"), (g7), (.str "cumul-pct"), (g9), (.str "nsamples-cumul"), (g11), (.str "name"), (.int (-1))]) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mp13) "get" (rt15) = .ok (m17, self18) rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "SORT_MODE_NSAMPLES" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (m17) (rt20) = .ok none (rt20)) →
    (isFunction (m17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg0, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_wp : w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_code : Code :=
{
  name := "_capture_config_from_args"
  qualname := "_capture_config_from_args"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "all_threads", .str "native", .str "gc", .str "opcodes", .str "blocking"]
  names := #["all_threads", "native", "gc", "opcodes", "blocking"]
  localsplusnames := #["args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt12 rt13 : Rt) (arg0 a2 a4 a6 a8 a10 mp11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "native" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "gc" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "blocking" (rt7) = .ok a10 rt9) →
    (mkDict (rt9) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e ([(.str "all_threads"), (a2), (.str "native"), (a4), (.str "gc"), (a6), (.str "opcodes"), (a8), (.str "blocking"), (a10)]) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (mp11) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_wp : w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__create_collector_code (k_5 : Val) (k_8 : Val) (k_10 : Val) (k_12 : Val) (k_13 : Val) : Code :=
{
  name := "_create_collector"
  qualname := "_create_collector"
  flags := 67108867
  argcount := 9
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 10
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Create the appropriate collector based on format type.\n\nArgs:\n    format_type: The output format ('pstats', 'collapsed', 'flamegraph',\n                'gecko', 'heatmap', 'jsonl', 'binary', 'diff_flamegraph')\n    sample_interval_usec: Sampling interval in microseconds\n    skip_idle: Whether to skip idle samples\n    opcodes: Whether to collect opcode information (only used by gecko format\n             for creating interval markers in Firefox Profiler)\n    mode: Profiling mode for collectors that expose it in metadata\n    output_file: Output file path (required for binary format)\n    compression: Compression type for binary format ('auto', 'zstd', 'none')\n    diff_baseline: Path to baseline binary file for differential flamegraph\n    capture_config: Capture feature mapping for binary profiles and diffs\n\nReturns:\n    A collector instance of the appropriate type\n", .str "Unknown format: ", .str "diff_flamegraph", .str "Differential flamegraph requires a baseline file", .str "Baseline file not found: ", k_5, .str "binary", .str "Binary format requires an output file", k_8, .str "gecko", k_10, .str "jsonl", k_12, k_13]
  names := #["COLLECTOR_MAP", "get", "ValueError", "os", "path", "exists"]
  localsplusnames := #["format_type", "sample_interval_usec", "skip_idle", "opcodes", "mode", "output_file", "compression", "diff_baseline", "capture_config", "collector_class"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 80 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 100 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 12 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 13 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_cli_py__create_collector_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_8 k_10 k_12 k_13 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__create_collector_code k_5 k_8 k_10 k_12 k_13) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "COLLECTOR_MAP" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt15 : Rt) (k_5 k_8 k_10 k_12 k_13 g1 m4 self5 arg0 call6 g8 fmt10 call12 ev14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__create_collector_code k_5 k_8 k_10 k_12 k_13) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "COLLECTOR_MAP" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (9 < f.fast.size) →
    (call6 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "ValueError" r = .ok g8 { r with rt := rt9 }) →
    (∀ sv, (arg0) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg0) .null (rt9) = .ok fmt10 rt11) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [.str (String.join (([Val.str "Unknown format: ", fmt10] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 40 } (ev14) (rt15)))

theorem w17ak_Lib_profiling_sampling_cli_py__create_collector_wp : w17ak_Lib_profiling_sampling_cli_py__create_collector_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__create_collector_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__open_in_browser_code (k_3 : Val) : Code :=
{
  name := "_open_in_browser"
  qualname := "_open_in_browser"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Open a file or directory in the default web browser.\n\nArgs:\n    path: File path or directory path to open\n\nFor directories (heatmap), opens the index.html file inside.\n", .str "index.html", .str "Warning: Could not find index.html in ", k_3, .str "file://", .str "Warning: Could not open browser: "]
  names := #["os", "path", "abspath", "isdir", "join", "exists", "print", "sys", "stderr", "webbrowser", "open", "Exception"]
  localsplusnames := #["path", "abs_path", "index_path", "file_url", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 105 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 32 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .DELETE_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .DELETE_FAST, arg := 4 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 52, 22, 67, 12, 0, 195, 12, 11, 68, 0, 3, 195, 23, 30, 67, 59, 3, 195, 59, 5, 68, 0, 3]
}

def w17ak_Lib_profiling_sampling_cli_py__open_in_browser_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__open_in_browser_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 rt22 rt24 rt25 rt28 : Rt) (k_3 g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 fmt21 g23 a26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__open_in_browser_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "abspath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ sv, (call8) ≠ .str sv) →
    (∀ ctx, om.format ctx (call8) .null (rt20) = .ok fmt21 rt22) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "webbrowser" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "open" (rt24) = .ok a26 rt25) →
    (methodParts (a26) (rt25) = .ok none (rt25)) →
    (isFunction (a26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [.str (String.join (([Val.str "file://", fmt21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 rt22 rt23 rt25 rt29 rt31 rt32 rt34 rt38 rt40 rt42 rt44 rt45 rt48 : Rt) (k_3 g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 g21 a24 m26 self27 call28 g30 a33 m35 self36 call37 fmt41 g43 a46 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__open_in_browser_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "abspath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "join" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call8, .str "index.html"]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "os" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (g30) "path" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getMethod ctx (a33) "exists" (rt32) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [call28]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call37) (rt38) = .ok true rt40) →
    (1 < f.fast.size) →
    (∀ sv, (call28) ≠ .str sv) →
    (∀ ctx, om.format ctx (call28) .null (rt40) = .ok fmt41 rt42) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "webbrowser" r = .ok g43 { r with rt := rt44 }) →
    (∀ ctx, om.getAttr ctx (g43) "open" (rt44) = .ok a46 rt45) →
    (methodParts (a46) (rt45) = .ok none (rt45)) →
    (isFunction (a46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (a46) (withSelf (.null) [.str (String.join (([Val.str "file://", fmt41] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 rt22 rt23 rt25 rt29 rt31 rt32 rt34 rt38 rt40 rt42 rt44 rt46 rt47 rt51 : Rt) (k_3 g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 g21 a24 m26 self27 call28 g30 a33 m35 self36 call37 g41 fmt43 g45 a48 callkw50 : Val) (kw49 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__open_in_browser_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "abspath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "join" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call8, .str "index.html"]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "os" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (g30) "path" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getMethod ctx (a33) "exists" (rt32) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [call28]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call37) (rt38) = .ok false rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "print" r = .ok g41 { r with rt := rt42 }) →
    (∀ sv, (arg0) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg0) .null (rt42) = .ok fmt43 rt44) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt44 → loadGlobal e "sys" r = .ok g45 { r with rt := rt46 }) →
    (∀ ctx, om.getAttr ctx (g45) "stderr" (rt46) = .ok a48 rt47) →
    (kwNames (k_3) (rt47) = .ok kw49 (rt47)) →
    (methodParts (g41) (rt47) = .ok none (rt47)) →
    (isFunction (g41) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (g41) (withSelf (.null) [.str (String.join (([Val.str "Warning: Could not find index.html in ", fmt43] : List Val).map fun | Val.str sv => sv | _ => "")), a48]) kw49 (rt47) = .ok callkw50 rt51) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__open_in_browser_wp : w17ak_Lib_profiling_sampling_cli_py__open_in_browser_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__open_in_browser_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_code (k_4 : Val) : Code :=
{
  name := "_validate_replay_input_file"
  qualname := "_validate_replay_input_file"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Validate that the replay input looks like a sampling binary profile.", .str "rb", .str "Error: Could not read input file ", .str ": ", k_4, .str "Error: Input file is not a binary sampling profile. The replay command only accepts files created with --binary"]
  names := #["open", "read", "_BINARY_PROFILE_HEADER_SIZE", "OSError", "sys", "exit", "len", "_BINARY_PROFILE_MAGICS"]
  localsplusnames := #["filename", "file", "header", "exc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 80 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 127 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 20, 66, 8, 0, 151, 22, 65, 53, 5, 173, 8, 66, 8, 0, 193, 53, 11, 66, 5, 9, 194, 0, 4, 66, 8, 0, 194, 5, 3, 66, 8, 0, 194, 8, 11, 66, 57, 3, 194, 19, 28, 66, 52, 3, 194, 52, 5, 66, 57, 3]
}

def w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_4 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "open" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }

theorem w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_wp : w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_spec
  intros
  bytecode_wp


def w17ak_Lib_profiling_sampling_cli_py__handle_attach_code (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "_handle_attach"
  qualname := "_handle_attach"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 16
  consts := #[.str "Handle the 'attach' command.", .str "gecko", .str "binary", .str "compression", .str "auto", k_5, k_6]
  names := #["_is_process_running", "pid", "SamplingUnknownProcessError", "live", "_handle_live_attach", "format", "PROFILING_MODE_ALL", "_parse_mode", "mode", "PROFILING_MODE_WALL", "outfile", "_generate_output_filename", "_create_collector", "sample_interval_usec", "opcodes", "getattr", "diff_baseline", "_capture_config_from_args", "_get_child_monitor_context", "sample", "duration", "all_threads", "realtime_stats", "async_aware", "async_mode", "native", "gc", "blocking", "_handle_output"]
  localsplusnames := #["args", "mode", "skip_idle", "output_file", "collector"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 20 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[197, 16, 66, 28, 71, 54, 5, 199, 54, 11, 72, 7, 9]
}

def w17ak_Lib_profiling_sampling_cli_py__handle_attach_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_attach_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 : Rt) (k_5 k_6 g1 arg0 a4 call5 g9 a12 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_attach_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "SamplingUnknownProcessError" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt10) = .ok a12 rt11) →
    (methodParts (g9) (rt11) = .ok none (rt11)) →
    (isFunction (g9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 49 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 : Rt) (k_5 k_6 g1 arg0 a4 call5 a10 g13 a16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_attach_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "live" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_handle_live_attach" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt14) = .ok a16 rt15) →
    (methodParts (g13) (rt15) = .ok none (rt15)) →
    (isFunction (g13) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0, a16]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__handle_attach_wp : w17ak_Lib_profiling_sampling_cli_py__handle_attach_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__handle_attach_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__handle_dump_code (k_2 : Val) (k_5 : Val) : Code :=
{
  name := "_handle_dump"
  qualname := "_handle_dump"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "async_mode", .str "all", k_2, .str "No stack dump collected - process ", .str " exited before its stack could be read.", k_5]
  names := #["_is_process_running", "pid", "SamplingUnknownProcessError", "async_aware", "PROFILING_MODE_WALL", "PROFILING_MODE_ALL", "getattr", "dump_stack", "all_threads", "native", "gc", "opcodes", "blocking", "ProcessLookupError", "sys", "exit", "print_stack_dump"]
  localsplusnames := #["args", "mode", "async_mode", "stack_frames"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 5 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 74 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 50, 65, 15, 67, 26, 0, 195, 26, 47, 68, 12, 3, 196, 11, 1, 68, 12, 3]
}

def w17ak_Lib_profiling_sampling_cli_py__handle_dump_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 : Rt) (k_2 k_5 g1 arg0 a4 call5 g9 a12 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "SamplingUnknownProcessError" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt10) = .ok a12 rt11) →
    (methodParts (g9) (rt11) = .ok none (rt11)) →
    (isFunction (g9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 49 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt25 rt27 rt29 rt31 rt33 rt35 rt39 rt41 rt42 rt46 : Rt) (k_2 k_5 g1 arg0 a4 call5 a10 g13 a16 g19 call21 g23 a26 a28 a30 a32 a34 a36 callkw38 g40 a43 callkw45 : Val) (kw37 kw44 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "PROFILING_MODE_WALL" r = .ok g13 { r with rt := rt14 }) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "getattr" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg0, .str "async_mode", .str "all"]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "dump_stack" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "native" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "gc" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "blocking" (rt33) = .ok a36 rt35) →
    (kwNames (k_2) (rt35) = .ok kw37 (rt35)) →
    (methodParts (g23) (rt35) = .ok none (rt35)) →
    (isFunction (g23) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a26, a28, g13, call21, a30, a32, a34, a36]) kw37 (rt35) = .ok callkw38 rt39) →
    (rt39.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "print_stack_dump" r = .ok g40 { r with rt := rt41 }) →
    ((callkw38 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt41) = .ok a43 rt42) →
    (kwNames (k_5) (rt42) = .ok kw44 (rt42)) →
    (methodParts (g40) (rt42) = .ok none (rt42)) →
    (isFunction (g40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [callkw38, a43]) kw44 (rt42) = .ok callkw45 rt46) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt35 rt37 rt38 rt42 : Rt) (k_2 k_5 g1 arg0 a4 call5 a10 g13 a16 g19 a22 a24 a26 a28 a30 a32 callkw34 g36 a39 callkw41 : Val) (kw33 kw40 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "PROFILING_MODE_WALL" r = .ok g13 { r with rt := rt14 }) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "dump_stack" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "native" (rt23) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "gc" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "blocking" (rt29) = .ok a32 rt31) →
    (kwNames (k_2) (rt31) = .ok kw33 (rt31)) →
    (methodParts (g19) (rt31) = .ok none (rt31)) →
    (isFunction (g19) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [a22, a24, g13, .none, a26, a28, a30, a32]) kw33 (rt31) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "print_stack_dump" r = .ok g36 { r with rt := rt37 }) →
    ((callkw34 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt37) = .ok a39 rt38) →
    (kwNames (k_5) (rt38) = .ok kw40 (rt38)) →
    (methodParts (g36) (rt38) = .ok none (rt38)) →
    (isFunction (g36) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [callkw34, a39]) kw40 (rt38) = .ok callkw41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt25 rt27 rt29 rt31 rt33 rt35 rt39 rt41 rt42 rt46 : Rt) (k_2 k_5 g1 arg0 a4 call5 a10 g13 a16 g19 call21 g23 a26 a28 a30 a32 a34 a36 callkw38 g40 a43 callkw45 : Val) (kw37 kw44 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "PROFILING_MODE_ALL" r = .ok g13 { r with rt := rt14 }) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "getattr" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg0, .str "async_mode", .str "all"]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "dump_stack" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "native" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "gc" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "blocking" (rt33) = .ok a36 rt35) →
    (kwNames (k_2) (rt35) = .ok kw37 (rt35)) →
    (methodParts (g23) (rt35) = .ok none (rt35)) →
    (isFunction (g23) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a26, a28, g13, call21, a30, a32, a34, a36]) kw37 (rt35) = .ok callkw38 rt39) →
    (rt39.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "print_stack_dump" r = .ok g40 { r with rt := rt41 }) →
    ((callkw38 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt41) = .ok a43 rt42) →
    (kwNames (k_5) (rt42) = .ok kw44 (rt42)) →
    (methodParts (g40) (rt42) = .ok none (rt42)) →
    (isFunction (g40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [callkw38, a43]) kw44 (rt42) = .ok callkw45 rt46) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt35 rt37 rt38 rt42 : Rt) (k_2 k_5 g1 arg0 a4 call5 a10 g13 a16 g19 a22 a24 a26 a28 a30 a32 callkw34 g36 a39 callkw41 : Val) (kw33 kw40 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_dump_code k_2 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_process_running" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "PROFILING_MODE_ALL" r = .ok g13 { r with rt := rt14 }) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "async_aware" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "dump_stack" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "all_threads" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "native" (rt23) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "gc" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "blocking" (rt29) = .ok a32 rt31) →
    (kwNames (k_2) (rt31) = .ok kw33 (rt31)) →
    (methodParts (g19) (rt31) = .ok none (rt31)) →
    (isFunction (g19) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [a22, a24, g13, .none, a26, a28, a30, a32]) kw33 (rt31) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "print_stack_dump" r = .ok g36 { r with rt := rt37 }) →
    ((callkw34 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "pid" (rt37) = .ok a39 rt38) →
    (kwNames (k_5) (rt38) = .ok kw40 (rt38)) →
    (methodParts (g36) (rt38) = .ok none (rt38)) →
    (isFunction (g36) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [callkw34, a39]) kw40 (rt38) = .ok callkw41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__handle_dump_wp : w17ak_Lib_profiling_sampling_cli_py__handle_dump_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__handle_dump_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_cli_py__handle_replay_code : Code :=
{
  name := "_handle_replay"
  qualname := "_handle_replay"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Handle the 'replay' command - convert binary profile to another format.", .str "Error: Input file not found: ", .str "Error: "]
  names := #["os", "path", "exists", "input_file", "sys", "exit", "_validate_replay_input_file", "BinaryReader", "_replay_with_reader", "OSError", "ValueError"]
  localsplusnames := #["args", "reader", "exc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .DELETE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .DELETE_FAST, arg := 2 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 42, 29, 66, 49, 0, 194, 7, 12, 66, 29, 5, 194, 19, 8, 66, 49, 0, 194, 29, 11, 66, 46, 9, 194, 40, 4, 66, 49, 0, 194, 46, 3, 66, 49, 0, 194, 49, 17, 67, 38, 3, 195, 2, 25, 67, 33, 3, 195, 33, 5, 67, 38, 3]
}

def w17ak_Lib_profiling_sampling_cli_py__handle_replay_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_replay_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt11 rt13 rt15 rt16 rt19 rt21 rt22 rt25 rt28 rt31 rt33 rt35 rt37 rt39 : Rt) (g1 a4 m6 self7 arg0 a9 call10 g14 a17 call18 g20 a23 call24 sm26 sself27 sm29 sself30 call32 g34 call36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_replay_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "exists" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_validate_replay_input_file" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt15) = .ok a17 rt16) →
    (methodParts (g14) (rt16) = .ok none (rt16)) →
    (isFunction (g14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "BinaryReader" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt21) = .ok a23 rt22) →
    (methodParts (g20) (rt22) = .ok none (rt22)) →
    (isFunction (g20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (call24) (specialName 1) (rt25) = .ok (some (sm26, sself27)) rt28) →
    (∀ ctx, om.lookupSpecial ctx (call24) (specialName 0) (rt28) = .ok (some (sm29, sself30)) rt31) →
    (methodParts (sm29) (rt31) = .ok none (rt31)) →
    (isFunction (sm29) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (sm29) (withSelf (sself30) []) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "_replay_with_reader" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [arg0, call32]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (methodParts (sm26) (rt37) = .ok none (rt37)) →
    (isFunction (sm26) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (sm26) (withSelf (sself27) [.none, .none, .none]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt11 rt13 rt15 rt16 rt18 rt21 rt23 rt25 rt26 rt29 rt31 rt32 rt35 rt38 rt41 rt43 rt45 rt47 rt49 : Rt) (g1 a4 m6 self7 arg0 a9 call10 g14 a17 a19 fmt20 call22 g24 a27 call28 g30 a33 call34 sm36 sself37 sm39 sself40 call42 g44 call46 call48 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_cli_py__handle_replay_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "exists" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "sys" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "exit" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt16) = .ok a19 rt18) →
    (∀ sv, (a19) ≠ .str sv) →
    (∀ ctx, om.format ctx (a19) .null (rt18) = .ok fmt20 rt21) →
    (methodParts (a17) (rt21) = .ok none (rt21)) →
    (isFunction (a17) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [.str (String.join (([Val.str "Error: Input file not found: ", fmt20] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_validate_replay_input_file" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt25) = .ok a27 rt26) →
    (methodParts (g24) (rt26) = .ok none (rt26)) →
    (isFunction (g24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "BinaryReader" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (arg0) "input_file" (rt31) = .ok a33 rt32) →
    (methodParts (g30) (rt32) = .ok none (rt32)) →
    (isFunction (g30) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [a33]) [] (rt32) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (call34) (specialName 1) (rt35) = .ok (some (sm36, sself37)) rt38) →
    (∀ ctx, om.lookupSpecial ctx (call34) (specialName 0) (rt38) = .ok (some (sm39, sself40)) rt41) →
    (methodParts (sm39) (rt41) = .ok none (rt41)) →
    (isFunction (sm39) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (sm39) (withSelf (sself40) []) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "_replay_with_reader" r = .ok g44 { r with rt := rt45 }) →
    (methodParts (g44) (rt45) = .ok none (rt45)) →
    (isFunction (g44) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (g44) (withSelf (.null) [arg0, call42]) [] (rt45) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (methodParts (sm36) (rt47) = .ok none (rt47)) →
    (isFunction (sm36) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (sm36) (withSelf (sself37) [.none, .none, .none]) [] (rt47) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_cli_py__handle_replay_wp : w17ak_Lib_profiling_sampling_cli_py__handle_replay_spec := by
  unfold w17ak_Lib_profiling_sampling_cli_py__handle_replay_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code : Code :=
{
  name := "_is_internal_frame"
  qualname := "_is_internal_frame"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0), .str "filename"]
  names := #["isinstance", "tuple", "getattr", "endswith", "_INTERNAL_FRAME_SUFFIXES"]
  localsplusnames := #["frame", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 13 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt21 : Rt) (g1 arg0 g3 call5 g9 call11 m16 self17 g18 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "filename", .str ""]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (call11) "endswith" (rt14) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_INTERNAL_FRAME_SUFFIXES" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg0 g3 call5 g9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "filename", .str ""]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.bool false) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt21 : Rt) (g1 arg0 g3 call5 res11 m16 self17 g18 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok true rt10) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 0) (rt10) = .ok res11 rt12) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (res11) "endswith" (rt14) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_INTERNAL_FRAME_SUFFIXES" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg0 g3 call5 res11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok true rt10) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 0) (rt10) = .ok res11 rt12) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res11) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.bool false) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt19 : Rt) (g1 arg0 g3 call5 m14 self15 g16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok false rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (.str "") (rt10) = .ok true rt12) →
    (∀ ctx, om.getMethod ctx (.str "") "endswith" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_INTERNAL_FRAME_SUFFIXES" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (m14) (rt17) = .ok none (rt17)) →
    (isFunction (m14) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok false rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (.str "") (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.bool false) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_wp : w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_spec := by
  unfold w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_dump_py__theme_for_code (k_1 : Val) (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "_theme_for"
  qualname := "_theme_for"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool true, k_1, k_2, k_3]
  names := #["_colorize", "get_theme", "profiler_dump"]
  localsplusnames := #["file", "colorize"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_dump_py__theme_for_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (k_1 k_2 k_3 arg1 g1 a4 callkw6 a9 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_theme" (rt2) = .ok a4 rt3) →
    (kwNames (k_1) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.bool true]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (callkw6) "profiler_dump" (rt7) = .ok a9 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (a9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 47 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (k_1 k_2 k_3 arg1 g1 a4 callkw6 a9 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_theme" (rt2) = .ok a4 rt3) →
    (kwNames (k_2) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.bool true]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (callkw6) "profiler_dump" (rt7) = .ok a9 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (a9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 80 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (k_1 k_2 k_3 arg1 g1 a4 arg0 callkw6 a9 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__theme_for_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool true) then 1 else 0) ^^^ 0) != 0)) = false) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.bool false) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_colorize" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_theme" (rt2) = .ok a4 rt3) →
    (kwNames (k_3) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (callkw6) "profiler_dump" (rt7) = .ok a9 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (a9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_dump_py__theme_for_wp : w17ak_Lib_profiling_sampling_dump_py__theme_for_spec := by
  unfold w17ak_Lib_profiling_sampling_dump_py__theme_for_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_dump_py__location_field_code : Code :=
{
  name := "_location_field"
  qualname := "_location_field"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["IndexError", "TypeError"]
  localsplusnames := #["location", "index", "default", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[137, 8, 25, 0, 153, 19, 47, 3, 174, 1, 47, 3]
}

def w17ak_Lib_profiling_sampling_dump_py__location_field_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__location_field_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (arg2) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 arg1 res1 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__location_field_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg0 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (3 < f.fast.size) →
    (res1 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (arg2) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 arg1 res1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__location_field_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (3 < f.fast.size) →
    (res1 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (res1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 : Rt) (arg0 arg1 ev1 g3 g5 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__location_field_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg0 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)) → loadGlobal e "IndexError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "TypeError" r = .ok g5 { r with rt := rt6 }) →
    (checkExceptTypeValid (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (rt6).heap.size) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (arg2) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 : Rt) (arg0 arg1 ev1 g3 g5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py__location_field_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)) → loadGlobal e "IndexError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "TypeError" r = .ok g5 { r with rt := rt6 }) →
    (checkExceptTypeValid (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (rt6).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 10 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_dump_py__location_field_wp : w17ak_Lib_profiling_sampling_dump_py__location_field_spec := by
  unfold w17ak_Lib_profiling_sampling_dump_py__location_field_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_code (k_1 : Val) : Code :=
{
  name := "print_stack_dump"
  qualname := "print_stack_dump"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 3
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Pretty-print a one-shot stack dump.", k_1]
  names := #["sys", "stdout", "write", "format_stack_dump"]
  localsplusnames := #["stack_frames", "pid", "file", "colorize"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt12 rt14 : Rt) (k_1 arg2 g1 a4 m6 self7 g8 arg0 arg1 arg3 callkw11 call13 : Val) (kw10 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdout" (rt2) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (a4) "write" (rt3) = .ok (m6, self7) rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "format_stack_dump" r = .ok g8 { r with rt := rt9 }) →
    (kwNames (k_1) (rt9) = .ok kw10 (rt9)) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg0, arg1, a4, arg3]) kw10 (rt9) = .ok callkw11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (m6) (rt12) = .ok none (rt12)) →
    (isFunction (m6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [callkw11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg2) "write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 23 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 : Rt) (k_1 arg2 m2 self3 g4 arg0 arg1 arg3 callkw7 call9 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg2) "write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "format_stack_dump" r = .ok g4 { r with rt := rt5 }) →
    (kwNames (k_1) (rt5) = .ok kw6 (rt5)) →
    (methodParts (g4) (rt5) = .ok none (rt5)) →
    (isFunction (g4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [arg0, arg1, arg2, arg3]) kw6 (rt5) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [callkw7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_wp : w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_spec := by
  unfold w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___code : Code :=
{
  name := "__init__"
  qualname := "SamplingUnknownProcessError.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.str "Process with PID '", .str "' does not exist."]
  names := #["pid", "super", "__init__"]
  localsplusnames := #["self", "pid", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "pid" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (cf2 arg1 arg0 g4 dv6 sup8 sa10 fmt12 call14 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "pid" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (∀ sv, (arg1) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt11) = .ok fmt12 rt13) →
    (methodParts (sa10) (rt13) = .ok none (rt13)) →
    (isFunction (sa10) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [.str (String.join (([Val.str "Process with PID '", fmt12, Val.str "' does not exist."] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___wp : w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___spec := by
  unfold w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___code : Code :=
{
  name := "__init__"
  qualname := "SamplingScriptNotFoundError.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.str "Script '", .str "' not found."]
  names := #["script_path", "super", "__init__"]
  localsplusnames := #["self", "script_path", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "script_path" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (cf2 arg1 arg0 g4 dv6 sup8 sa10 fmt12 call14 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "script_path" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (∀ sv, (arg1) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt11) = .ok fmt12 rt13) →
    (methodParts (sa10) (rt13) = .ok none (rt13)) →
    (isFunction (sa10) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [.str (String.join (([Val.str "Script '", fmt12, Val.str "' not found."] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___wp : w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___spec := by
  unfold w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___code : Code :=
{
  name := "__init__"
  qualname := "SamplingModuleNotFoundError.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.str "Module '", .str "' not found."]
  names := #["module_name", "super", "__init__"]
  localsplusnames := #["self", "module_name", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "module_name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (cf2 arg1 arg0 g4 dv6 sup8 sa10 fmt12 call14 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "module_name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (∀ sv, (arg1) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt11) = .ok fmt12 rt13) →
    (methodParts (sa10) (rt13) = .ok none (rt13)) →
    (isFunction (sa10) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [.str (String.join (([Val.str "Module '", fmt12, Val.str "' not found."] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___wp : w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___spec := by
  unfold w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___code : Code :=
{
  name := "__init__"
  qualname := "GeckoCollector.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (1000), .str "(root)", .float (UInt64.ofNat 4607182418800017408)]
  names := #["sample_interval_usec", "skip_idle", "opcodes_enabled", "time", "monotonic", "start_time", "global_strings", "global_string_map", "threads", "spill_dir", "exported", "libs", "sample_count", "last_sample_time", "interval", "has_gil_start", "no_gil_start", "on_cpu_start", "off_cpu_start", "python_code_start", "native_code_start", "gil_wait_start", "exception_start", "no_exception_start", "gc_start_per_thread", "set", "initialized_threads", "opcode_state", "_replay_base_timestamp_us"]
  localsplusnames := #["self", "sample_interval_usec", "skip_idle", "opcodes"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt12 rt13 rt15 rt16 rt17 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt27 rt29 rt30 rt31 rt33 rt34 rt35 rt37 rt38 rt39 rt41 rt42 rt43 rt45 rt46 rt47 rt49 rt50 rt51 rt53 rt54 rt55 rt57 rt58 rt59 rt61 rt62 rt63 rt65 rt66 rt67 rt69 rt71 rt72 rt74 rt75 rt76 rt77 : Rt) (arg1 arg0 arg2 arg3 g4 a7 call8 res10 mp14 mp18 mp28 mp32 mp36 mp40 mp44 mp48 mp52 mp56 mp60 mp64 g68 call70 mp73 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "skip_idle" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "opcodes_enabled" (arg3) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "time" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.getAttr ctx (g4) "monotonic" (rt5) = .ok a7 rt6) →
    (methodParts (a7) (rt6) = .ok none (rt6)) →
    (isFunction (a7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a7) (withSelf (.null) []) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (call8) (.int (1000)) (rt9) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "start_time" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "global_strings" (.ref (rt12).heap.size) ({ rt12 with heap := (rt12).heap.push (.list ([.str "(root)"] : List Val).toArray) }) = .ok () rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "(root)"), (Val.int 0)]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "global_string_map" (mp14) (rt16) = .ok () rt17) →
    (mkDict (rt17) = .ok mp18 rt19) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp18) : RM Unit) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "threads" (mp18) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "spill_dir" (.none) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "exported" (.bool false) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "libs" (.ref (rt23).heap.size) ({ rt23 with heap := (rt23).heap.push (.list ([] : List Val).toArray) }) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "sample_count" (Val.int 0) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "last_sample_time" (Val.int 0) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "interval" (.float (UInt64.ofNat 4607182418800017408)) (rt26) = .ok () rt27) →
    (mkDict (rt27) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "has_gil_start" (mp28) (rt30) = .ok () rt31) →
    (mkDict (rt31) = .ok mp32 rt33) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp32) : RM Unit) (rt33) = .ok () rt34) →
    (∀ ctx, om.setAttr ctx (arg0) "no_gil_start" (mp32) (rt34) = .ok () rt35) →
    (mkDict (rt35) = .ok mp36 rt37) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp36) : RM Unit) (rt37) = .ok () rt38) →
    (∀ ctx, om.setAttr ctx (arg0) "on_cpu_start" (mp36) (rt38) = .ok () rt39) →
    (mkDict (rt39) = .ok mp40 rt41) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp40) : RM Unit) (rt41) = .ok () rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "off_cpu_start" (mp40) (rt42) = .ok () rt43) →
    (mkDict (rt43) = .ok mp44 rt45) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp44) : RM Unit) (rt45) = .ok () rt46) →
    (∀ ctx, om.setAttr ctx (arg0) "python_code_start" (mp44) (rt46) = .ok () rt47) →
    (mkDict (rt47) = .ok mp48 rt49) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp48) : RM Unit) (rt49) = .ok () rt50) →
    (∀ ctx, om.setAttr ctx (arg0) "native_code_start" (mp48) (rt50) = .ok () rt51) →
    (mkDict (rt51) = .ok mp52 rt53) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp52) : RM Unit) (rt53) = .ok () rt54) →
    (∀ ctx, om.setAttr ctx (arg0) "gil_wait_start" (mp52) (rt54) = .ok () rt55) →
    (mkDict (rt55) = .ok mp56 rt57) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp56) : RM Unit) (rt57) = .ok () rt58) →
    (∀ ctx, om.setAttr ctx (arg0) "exception_start" (mp56) (rt58) = .ok () rt59) →
    (mkDict (rt59) = .ok mp60 rt61) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp60) : RM Unit) (rt61) = .ok () rt62) →
    (∀ ctx, om.setAttr ctx (arg0) "no_exception_start" (mp60) (rt62) = .ok () rt63) →
    (mkDict (rt63) = .ok mp64 rt65) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp64) : RM Unit) (rt65) = .ok () rt66) →
    (∀ ctx, om.setAttr ctx (arg0) "gc_start_per_thread" (mp64) (rt66) = .ok () rt67) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt67 → loadGlobal e "set" r = .ok g68 { r with rt := rt69 }) →
    (methodParts (g68) (rt69) = .ok none (rt69)) →
    (isFunction (g68) (rt69) = .ok false (rt69)) →
    (∀ ctx, om.call ctx (g68) (withSelf (.null) []) [] (rt69) = .ok call70 rt71) →
    (rt71.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "initialized_threads" (call70) (rt71) = .ok () rt72) →
    (mkDict (rt72) = .ok mp73 rt74) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp73) : RM Unit) (rt74) = .ok () rt75) →
    (∀ ctx, om.setAttr ctx (arg0) "opcode_state" (mp73) (rt75) = .ok () rt76) →
    (∀ ctx, om.setAttr ctx (arg0) "_replay_base_timestamp_us" (.none) (rt76) = .ok () rt77) →
    ∀ fuel : Nat, evalFrame P om (fuel + 88) f none rt = .ok (.none) { rt77 with pyRecursionRemaining := (rt77).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_code : Code :=
{
  name := "_create_thread"
  qualname := "GeckoCollector._create_thread"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 26
  consts := #[.str "Create a new thread structure with processed profile format.", .str "name", .str "Thread-", .str "isMainThread", .str "processStartupTime", .str "processShutdownTime", .str "registerTime", .str "unregisterTime", .str "pausedRanges", .str "pid", .str "tid", .str "processType", .str "default", .str "processName", .str "Python Process", .str "stackTable", .str "frame", .str "category", .str "subcategory", .str "prefix", .str "length", .str "frameTable", .str "address", .str "func", .str "innerWindowID", .str "implementation", .str "optimizations", .str "line", .str "column", .str "inlineDepth", .str "nativeSymbol", .str "funcTable", .str "isJS", .str "relevantForJS", .str "resource", .str "fileName", .str "lineNumber", .str "columnNumber", .str "resourceTable", .str "lib", .str "host", .str "type", .str "nativeSymbols", .str "libIndex", .str "functionSize", .str "_stackCache", .str "_frameCache", .str "_funcCache", .str "_resourceCache", .str "_spill"]
  names := #["spill_dir", "tempfile", "TemporaryDirectory", "str", "os", "getpid", "GeckoThreadSpill", "name"]
  localsplusnames := #["self", "tid", "is_main_thread", "thread"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 8 }, { op := .BUILD_LIST, arg := 0 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 11 }, { op := .LOAD_CONST, arg := 12 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_CONST, arg := 14 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 16 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 19 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 5 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 21 }, { op := .LOAD_CONST, arg := 22 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 23 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 24 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 25 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 26 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 27 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 28 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 29 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 30 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 12 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 31 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 32 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 33 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 34 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 35 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 36 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 37 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 8 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 38 }, { op := .LOAD_CONST, arg := 39 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 40 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 41 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 5 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 42 }, { op := .LOAD_CONST, arg := 43 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 22 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 44 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 5 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 45 }, { op := .BUILD_MAP, arg := 0 }, { op := .MAP_ADD, arg := 1 }, { op := .LOAD_CONST, arg := 46 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_CONST, arg := 47 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_CONST, arg := 48 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_CONST, arg := 49 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .DICT_UPDATE, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "spill_dir" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_spec
  intros
  bytecode_wp


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_code (k_1 : Val) : Code :=
{
  name := "_is_python"
  qualname := "GeckoCollector._is_python"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "<", k_1]
  names := #["startswith"]
  localsplusnames := #["self", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "startswith" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 : Rt) (k_1 arg1 m2 self3 call4 : Val) (tb6 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "startswith" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "<"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok tb6 rt7) →
    (∀ ctx, om.isTrue ctx (.bool (!(tb6))) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.bool (!(tb6))) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 : Rt) (k_1 arg1 m2 self3 call4 : Val) (tb6 in10 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "startswith" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "<"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok tb6 rt7) →
    (∀ ctx, om.isTrue ctx (.bool (!(tb6))) (rt7) = .ok false rt9) →
    (∀ ctx, om.contains ctx (k_1) (arg1) (rt9) = .ok in10 rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool (((if in10 then 1 else 0) ^^^ 0) != 0)) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_code : Code :=
{
  name := "_add_marker"
  qualname := "GeckoCollector._add_marker"
  flags := 201326595
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 13
  consts := #[.str "Add an interval marker for a specific thread.", .str "_spill", .str "type", .str " ", .str "duration", .str "tid"]
  names := #["threads", "_intern_string", "append_marker", "replace"]
  localsplusnames := #["self", "tid", "name", "start_time", "end_time", "category", "duration", "name_idx"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 115 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_MAP, arg := 3 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "threads" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 rt12 rt15 rt17 rt18 rt21 rt25 rt27 rt28 rt30 : Rt) (arg1 arg0 a2 arg4 arg3 res5 m8 self9 arg2 call10 a13 res14 res16 m19 self20 arg5 m22 self23 call24 mp26 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.getAttr ctx (arg0) "threads" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok true rt4) →
    (∀ ctx, om.binaryOp ctx 10 (arg4) (arg3) (rt4) = .ok res5 rt6) →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_intern_string" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg2]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (7 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "threads" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (res14) (.str "_spill") (rt15) = .ok res16 rt17) →
    (∀ ctx, om.getMethod ctx (res16) "append_marker" (rt17) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getMethod ctx (arg2) "replace" (rt18) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.str " ", .str ""]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e ([(.str "type"), (call24), (.str "duration"), (res5), (.str "tid"), (arg1)]) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (methodParts (m19) (rt28) = .ok none (rt28)) →
    (isFunction (m19) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call10, arg3, arg4, Val.int 1, arg5, mp26]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "threads" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_code (k_1 : Val) (k_2 : Val) (k_5 : Val) (k_7 : Val) (k_11 : Val) : Code :=
{
  name := "export"
  qualname := "GeckoCollector.export"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 10
  ncellvars := 2
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Export the profile to a Gecko JSON file.", k_1, k_2, .str ".", .str "w", k_5, .float (UInt64.ofNat 4607182418800017408), k_7, .float (UInt64.ofNat 4576918229304087675), .str "Gecko profile written to ", .str "Open in Firefox Profiler: https://profiler.firefox.com/", k_11]
  names := #["sample_count", "last_sample_time", "interval", "itertools", "cycle", "threading", "Event", "Thread", "start", "_prepare_for_serialization", "os", "path", "dirname", "abspath", "tempfile", "NamedTemporaryFile", "name", "_stream_profile", "replace", "exported", "set", "join", "time", "sleep", "unlink", "FileNotFoundError", "_cleanup_spills", "print"]
  localsplusnames := #["self", "filename", "spin", "spinner_thread", "temp_path", "replaced", "output_dir", "file", "spinner", "stop_spinner"]
  instrs := #[{ op := .MAKE_CELL, arg := 8 }, { op := .MAKE_CELL, arg := 9 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 8 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 5 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 9 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 181 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 75 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 9 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .LOAD_ATTR, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_FORWARD, arg := 4 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 41, 65, 55, 72, 15, 0, 196, 32, 30, 71, 43, 5, 196, 62, 32, 72, 15, 0, 198, 42, 22, 71, 62, 0, 199, 43, 11, 71, 59, 9, 199, 54, 8, 72, 15, 0, 199, 62, 11, 72, 12, 3, 200, 11, 1, 72, 12, 3, 200, 15, 65, 12, 74, 21, 3, 201, 28, 22, 73, 51, 4, 201, 50, 1, 74, 21, 3, 201, 51, 11, 74, 1, 7, 201, 62, 2, 74, 21, 3, 202, 0, 1, 74, 1, 7, 202, 1, 20, 74, 21, 3]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_5 k_7 k_11 arg8 arg9 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_code k_1 k_2 k_5 k_7 k_11) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "sample_count" ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg8)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg8)) }).heap.push (.cell (arg9)) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_spec
  intros
  bytecode_wp


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_code : Code :=
{
  name := "_build_marker_schema"
  qualname := "GeckoCollector._build_marker_schema"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 25
  consts := #[.str "Build marker schema definitions for Firefox Profiler.", .str "name", .str "Opcode", .str "display", .str "marker-table", .str "marker-chart", .str "tooltipLabel", .str "{marker.data.opname}", .str "tableLabel", .str "{marker.data.opname} at line {marker.data.line}", .str "chartLabel", .str "fields", .str "key", .str "opname", .str "label", .str "format", .str "string", .str "searchable", .str "base_opname", .str "Base Opcode", .str "is_specialized", .str "Specialized", .str "line", .str "Line", .str "integer", .str "column", .str "Column", .str "function", .str "Function", .str "duration", .str "Duration"]
  names := #["opcodes_enabled", "append"]
  localsplusnames := #["self", "schema"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_CONST, arg := 10 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_CONST, arg := 11 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 16 }, { op := .LOAD_CONST, arg := 17 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BUILD_MAP, arg := 4 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 18 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 19 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 16 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 21 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 16 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 22 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 23 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 24 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 25 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 26 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 24 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 27 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 28 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 16 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 29 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 30 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 29 }, { op := .BUILD_MAP, arg := 3 }, { op := .BUILD_LIST, arg := 7 }, { op := .BUILD_MAP, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes_enabled" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt12 rt13 rt15 rt16 rt18 rt19 rt21 rt22 rt24 rt25 rt27 rt28 rt30 rt31 rt33 : Rt) (arg0 a2 m6 self7 mp8 mp11 mp14 mp17 mp20 mp23 mp26 mp29 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes_enabled" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt4) = .ok (m6, self7) rt5) →
    (mkDict ({ rt5 with heap := (rt5).heap.push (.list ([.str "marker-table", .str "marker-chart"] : List Val).toArray) }) = .ok mp8 rt9) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "opname"), (.str "label"), (.str "Opcode"), (.str "format"), (.str "string"), (.str "searchable"), (.bool true)]) (mp8) : RM Unit) (rt9) = .ok () rt10) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "base_opname"), (.str "label"), (.str "Base Opcode"), (.str "format"), (.str "string")]) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "is_specialized"), (.str "label"), (.str "Specialized"), (.str "format"), (.str "string")]) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    (mkDict (rt16) = .ok mp17 rt18) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "line"), (.str "label"), (.str "Line"), (.str "format"), (.str "integer")]) (mp17) : RM Unit) (rt18) = .ok () rt19) →
    (mkDict (rt19) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "column"), (.str "label"), (.str "Column"), (.str "format"), (.str "integer")]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    (mkDict (rt22) = .ok mp23 rt24) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "function"), (.str "label"), (.str "Function"), (.str "format"), (.str "string")]) (mp23) : RM Unit) (rt24) = .ok () rt25) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e ([(.str "key"), (.str "duration"), (.str "label"), (.str "Duration"), (.str "format"), (.str "duration")]) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (mkDict ({ rt28 with heap := (rt28).heap.push (.list ([mp8, mp11, mp14, mp17, mp20, mp23, mp26] : List Val).toArray) }) = .ok mp29 rt30) →
    (∀ e, (dictFromItems e ([(.str "name"), (.str "Opcode"), (.str "display"), (.ref (rt5).heap.size), (.str "tooltipLabel"), (.str "{marker.data.opname}"), (.str "tableLabel"), (.str "{marker.data.opname} at line {marker.data.line}"), (.str "chartLabel"), (.str "{marker.data.opname}"), (.str "fields"), (.ref (rt28).heap.size)]) (mp29) : RM Unit) (rt30) = .ok () rt31) →
    (methodParts (m6) (rt31) = .ok none (rt31)) →
    (isFunction (m6) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [mp29]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 81) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "opcodes_enabled" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_code : Code :=
{
  name := "_build_profile"
  qualname := "GeckoCollector._build_profile"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Build the complete profile structure in processed format."]
  names := #["_prepare_for_serialization", "io", "StringIO", "_stream_profile", "json", "loads", "getvalue", "exported", "_cleanup_spills"]
  localsplusnames := #["self", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 65, 25, 65, 52, 0, 193, 52, 25, 66, 13, 3]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt19 rt21 rt25 rt27 rt28 rt29 rt33 : Rt) (arg0 m2 self3 call4 g6 a9 call10 m13 self14 call15 g17 a20 m22 self23 call24 call26 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_prepare_for_serialization" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "io" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "StringIO" (rt7) = .ok a9 rt8) →
    (methodParts (a9) (rt8) = .ok none (rt8)) →
    (isFunction (a9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) []) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_stream_profile" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call10]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "json" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "loads" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (call10) "getvalue" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (a20) (rt25) = .ok none (rt25)) →
    (isFunction (a20) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [call24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "exported" (.bool true) (rt27) = .ok () rt28) →
    (∀ ctx, om.getMethod ctx (arg0) "_cleanup_spills" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call26) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 : Rt) (arg0 ev1 m5 self6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_prepare_for_serialization" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "exported" (.bool true) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_cleanup_spills" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt8) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt8)).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_code : Code :=
{
  name := "_profile_tail"
  qualname := "GeckoCollector._profile_tail"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "pages", .str "shared", .str "stringArray", .str "sources", .str "length", .str "uuid", .str "filename"]
  names := #["global_strings"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BUILD_LIST, arg := 0 }, { op := .BUILD_MAP, arg := 3 }, { op := .BUILD_MAP, arg := 2 }, { op := .BUILD_MAP, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "global_strings" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt8 rt10 rt11 : Rt) (arg0 a2 mp3 mp6 mp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "global_strings" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (mkDict ({ { rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e ([(.str "length"), (Val.int 0), (.str "uuid"), (.ref (rt1).heap.size), (.str "filename"), (.ref ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }).heap.size)]) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (mkDict (rt5) = .ok mp6 rt7) →
    (∀ e, (dictFromItems e ([(.str "stringArray"), (a2), (.str "sources"), (mp3)]) (mp6) : RM Unit) (rt7) = .ok () rt8) →
    (mkDict (rt8) = .ok mp9 rt10) →
    (∀ e, (dictFromItems e ([(.str "pages"), (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size), (.str "shared"), (mp6)]) (mp9) : RM Unit) (rt10) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (mp9) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_code : Code :=
{
  name := "_prepare_for_serialization"
  qualname := "GeckoCollector._prepare_for_serialization"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "GeckoCollector has already been exported", .str "_spill", .str "stackTable", .str "frame", .str "length", .str "frameTable", .str "func", .str "funcTable", .str "name", .str "resourceTable"]
  names := #["exported", "RuntimeError", "_finalize_markers", "threads", "values", "prepare_read", "len"]
  localsplusnames := #["self", "thread_data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 166 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 9 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 9 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 168 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "exported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 : Rt) (arg0 a2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "exported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "RuntimeError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "GeckoCollector has already been exported"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 30 } (ev9) (rt10))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt12 rt16 rt19 rt20 : Rt) (arg0 a2 m6 self7 call8 a11 m13 self14 call15 it17 idx18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "exported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "_finalize_markers" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "threads" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "values" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) (rt16) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt12 rt16 rt19 rt22 rt24 rt25 rt29 rt31 rt33 rt35 rt37 rt39 rt40 rt42 rt44 rt46 rt48 rt50 rt51 rt53 rt55 rt57 rt59 rt61 rt62 rt64 rt66 rt68 rt70 rt72 rt73 rt74 : Rt) (arg0 a2 m6 self7 call8 a11 m13 self14 call15 it17 idx18 item20 idx21 res23 m26 self27 call28 g30 res32 res34 call36 res38 g41 res43 res45 call47 res49 g52 res54 res56 call58 res60 g63 res65 res67 call69 res71 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "exported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "_finalize_markers" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "threads" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "values" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) (rt16) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok (some (item20, idx21)) rt22) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "_spill") (rt22) = .ok res23 rt24) →
    (∀ ctx, om.getMethod ctx (res23) "prepare_read" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "len" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "stackTable") (rt31) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 26 (res32) (.str "frame") (rt33) = .ok res34 rt35) →
    (methodParts (g30) (rt35) = .ok none (rt35)) →
    (isFunction (g30) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [res34]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "stackTable") (rt37) = .ok res38 rt39) →
    (∀ ctx, om.setItem ctx (res38) (.str "length") (call36) (rt39) = .ok () rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "len" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "frameTable") (rt42) = .ok res43 rt44) →
    (∀ ctx, om.binaryOp ctx 26 (res43) (.str "func") (rt44) = .ok res45 rt46) →
    (methodParts (g41) (rt46) = .ok none (rt46)) →
    (isFunction (g41) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (g41) (withSelf (.null) [res45]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "frameTable") (rt48) = .ok res49 rt50) →
    (∀ ctx, om.setItem ctx (res49) (.str "length") (call47) (rt50) = .ok () rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "len" r = .ok g52 { r with rt := rt53 }) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "funcTable") (rt53) = .ok res54 rt55) →
    (∀ ctx, om.binaryOp ctx 26 (res54) (.str "name") (rt55) = .ok res56 rt57) →
    (methodParts (g52) (rt57) = .ok none (rt57)) →
    (isFunction (g52) (rt57) = .ok false (rt57)) →
    (∀ ctx, om.call ctx (g52) (withSelf (.null) [res56]) [] (rt57) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "funcTable") (rt59) = .ok res60 rt61) →
    (∀ ctx, om.setItem ctx (res60) (.str "length") (call58) (rt61) = .ok () rt62) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt62 → loadGlobal e "len" r = .ok g63 { r with rt := rt64 }) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "resourceTable") (rt64) = .ok res65 rt66) →
    (∀ ctx, om.binaryOp ctx 26 (res65) (.str "name") (rt66) = .ok res67 rt68) →
    (methodParts (g63) (rt68) = .ok none (rt68)) →
    (isFunction (g63) (rt68) = .ok false (rt68)) →
    (∀ ctx, om.call ctx (g63) (withSelf (.null) [res67]) [] (rt68) = .ok call69 rt70) →
    (rt70.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (.str "resourceTable") (rt70) = .ok res71 rt72) →
    (∀ ctx, om.setItem ctx (res71) (.str "length") (call69) (rt72) = .ok () rt73) →
    ((rt73).pendingExc = .null) →
    (∀ e, (virtualNext e (it17) (idx21) : RM (Option (Val × Val))) (rt73) = .ok none rt74) →
    ∀ fuel : Nat, evalFrame P om (fuel + 76) f none rt = .ok (.none) { rt74 with pyRecursionRemaining := (rt74).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_code : Code :=
{
  name := "_stream_markers"
  qualname := "GeckoCollector._stream_markers"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "data", .str "name", .str "startTime", .str "endTime", .str "phase", .str "category", .str "length"]
  names := #["_stream_column_table", "markers_data", "iter_tokens", "markers_name", "markers_start_time", "markers_end_time", "markers_phase", "markers_category", "marker_count"]
  localsplusnames := #["self", "file", "spill"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BUILD_TUPLE, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_stream_column_table" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt24 rt26 rt30 rt31 rt33 rt37 rt38 rt40 rt44 rt45 rt47 rt50 : Rt) (g1 arg1 arg2 a4 m6 self7 call8 a11 m13 self14 call15 a18 m20 self21 call22 a25 m27 self28 call29 a32 m34 self35 call36 a39 m41 self42 call43 a46 a48 call49 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_stream_column_table" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_data" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "iter_tokens" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_name" ({ rt9 with heap := (rt9).heap.push (.tuple ([.str "data", call8] : List Val).toArray) }) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "iter_tokens" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_start_time" ({ rt16 with heap := (rt16).heap.push (.tuple ([.str "name", call15] : List Val).toArray) }) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "iter_tokens" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_end_time" ({ rt23 with heap := (rt23).heap.push (.tuple ([.str "startTime", call22] : List Val).toArray) }) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "iter_tokens" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_phase" ({ rt30 with heap := (rt30).heap.push (.tuple ([.str "endTime", call29] : List Val).toArray) }) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "iter_tokens" (rt31) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "markers_category" ({ rt37 with heap := (rt37).heap.push (.tuple ([.str "phase", call36] : List Val).toArray) }) = .ok a39 rt38) →
    (∀ ctx, om.getMethod ctx (a39) "iter_tokens" (rt38) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg2) "marker_count" ({ { rt44 with heap := (rt44).heap.push (.tuple ([.str "category", call43] : List Val).toArray) } with heap := ({ rt44 with heap := (rt44).heap.push (.tuple ([.str "category", call43] : List Val).toArray) }).heap.push (.tuple ([.ref (rt9).heap.size, .ref (rt16).heap.size, .ref (rt23).heap.size, .ref (rt30).heap.size, .ref (rt37).heap.size, .ref (rt44).heap.size] : List Val).toArray) }) = .ok a46 rt45) →
    (∀ ctx, om.getAttr ctx (arg2) "marker_count" (rt45) = .ok a48 rt47) →
    (methodParts (g1) ({ { rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) } with heap := ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.push (.tuple ([.ref (rt47).heap.size] : List Val).toArray) }) = .ok none ({ { rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) } with heap := ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.push (.tuple ([.ref (rt47).heap.size] : List Val).toArray) })) →
    (isFunction (g1) ({ { rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) } with heap := ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.push (.tuple ([.ref (rt47).heap.size] : List Val).toArray) }) = .ok false ({ { rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) } with heap := ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.push (.tuple ([.ref (rt47).heap.size] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref ({ rt44 with heap := (rt44).heap.push (.tuple ([.str "category", call43] : List Val).toArray) }).heap.size, a46, .ref ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.size]) [] ({ { rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) } with heap := ({ rt47 with heap := (rt47).heap.push (.tuple ([.str "length", a48] : List Val).toArray) }).heap.push (.tuple ([.ref (rt47).heap.size] : List Val).toArray) }) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 })

theorem w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_wp : w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_spec := by
  unfold w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling--sync-coordinator-py--execute-module"
    pyFile := "Lib/profiling/sampling/_sync_coordinator.py"
    pyFns := ["_execute_module"]
    statement := "Certified bytecode WP with E37 blind external spec (4/7 non-trivial mutants killed, 2 paths, sha256=cd8e826485f9d459)."
    source := "Lib/profiling/sampling/_sync_coordinator.py:_execute_module"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_spec
    thm := some ``w17ak_Lib_profiling_sampling__sync_coordinator_py__execute_module_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-binary-collector-py-BinaryCollector---init--"
    pyFile := "Lib/profiling/sampling/binary_collector.py"
    pyFns := ["BinaryCollector.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/7 non-trivial mutants killed, 3 paths, sha256=ca6b0ef73daf8bb1)."
    source := "Lib/profiling/sampling/binary_collector.py:BinaryCollector.__init__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___spec
    thm := some ``w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector___init___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-binary-collector-py-BinaryCollector-collect"
    pyFile := "Lib/profiling/sampling/binary_collector.py"
    pyFns := ["BinaryCollector.collect"]
    statement := "Certified bytecode WP with E37 blind external spec (5/10 non-trivial mutants killed, 4 paths, sha256=c428d699c62baf29)."
    source := "Lib/profiling/sampling/binary_collector.py:BinaryCollector.collect"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_spec
    thm := some ``w17ak_Lib_profiling_sampling_binary_collector_py_BinaryCollector_collect_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py-DiffFlamegraphAction---call--"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["DiffFlamegraphAction.__call__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6ffae2e1c6b36bcd)."
    source := "Lib/profiling/sampling/cli.py:DiffFlamegraphAction.__call__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py_DiffFlamegraphAction___call___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--parse-mode"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_parse_mode"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=111f47917ce50ec8)."
    source := "Lib/profiling/sampling/cli.py:_parse_mode"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__parse_mode_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__parse_mode_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--sort-to-mode"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_sort_to_mode"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 2 paths, sha256=35e47f7d0fe7db74)."
    source := "Lib/profiling/sampling/cli.py:_sort_to_mode"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__sort_to_mode_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--capture-config-from-args"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_capture_config_from_args"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=606ac08ff7ed3a74)."
    source := "Lib/profiling/sampling/cli.py:_capture_config_from_args"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__capture_config_from_args_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--create-collector"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_create_collector"]
    statement := "Certified bytecode WP with E37 blind external spec (15/16 non-trivial mutants killed, 2 paths, sha256=571af8eb9db4ab94)."
    source := "Lib/profiling/sampling/cli.py:_create_collector"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__create_collector_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__create_collector_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--open-in-browser"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_open_in_browser"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 4 paths, sha256=d1be38581ca82b23)."
    source := "Lib/profiling/sampling/cli.py:_open_in_browser"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__open_in_browser_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__open_in_browser_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--validate-replay-input-file"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_validate_replay_input_file"]
    statement := "Certified bytecode WP with E37 blind external spec (5/8 non-trivial mutants killed, 1 paths, sha256=aab5f96282b32f9d)."
    source := "Lib/profiling/sampling/cli.py:_validate_replay_input_file"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__validate_replay_input_file_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--handle-attach"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_handle_attach"]
    statement := "Certified bytecode WP with E37 blind external spec (13/13 non-trivial mutants killed, 3 paths, sha256=c36bc032f675ccb5)."
    source := "Lib/profiling/sampling/cli.py:_handle_attach"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__handle_attach_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__handle_attach_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--handle-dump"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_handle_dump"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 6 paths, sha256=dface3795f6ef53e)."
    source := "Lib/profiling/sampling/cli.py:_handle_dump"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__handle_dump_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__handle_dump_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-cli-py--handle-replay"
    pyFile := "Lib/profiling/sampling/cli.py"
    pyFns := ["_handle_replay"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=9758758cbefbf71c)."
    source := "Lib/profiling/sampling/cli.py:_handle_replay"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_cli_py__handle_replay_spec
    thm := some ``w17ak_Lib_profiling_sampling_cli_py__handle_replay_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-collector-py--is-internal-frame"
    pyFile := "Lib/profiling/sampling/collector.py"
    pyFns := ["_is_internal_frame"]
    statement := "Certified bytecode WP with E37 blind external spec (4/7 non-trivial mutants killed, 7 paths, sha256=71f4d8daba4a6f50)."
    source := "Lib/profiling/sampling/collector.py:_is_internal_frame"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_spec
    thm := some ``w17ak_Lib_profiling_sampling_collector_py__is_internal_frame_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-dump-py--theme-for"
    pyFile := "Lib/profiling/sampling/dump.py"
    pyFns := ["_theme_for"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 6 paths, sha256=53805a88e9ab4309)."
    source := "Lib/profiling/sampling/dump.py:_theme_for"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_dump_py__theme_for_spec
    thm := some ``w17ak_Lib_profiling_sampling_dump_py__theme_for_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-dump-py--location-field"
    pyFile := "Lib/profiling/sampling/dump.py"
    pyFns := ["_location_field"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 5 paths, sha256=ac679ac970284280)."
    source := "Lib/profiling/sampling/dump.py:_location_field"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_dump_py__location_field_spec
    thm := some ``w17ak_Lib_profiling_sampling_dump_py__location_field_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-dump-py-print-stack-dump"
    pyFile := "Lib/profiling/sampling/dump.py"
    pyFns := ["print_stack_dump"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=4cb162523503eb7f)."
    source := "Lib/profiling/sampling/dump.py:print_stack_dump"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_spec
    thm := some ``w17ak_Lib_profiling_sampling_dump_py_print_stack_dump_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-errors-py-SamplingUnknownProcessError---init--"
    pyFile := "Lib/profiling/sampling/errors.py"
    pyFns := ["SamplingUnknownProcessError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=553fba888c7b994f)."
    source := "Lib/profiling/sampling/errors.py:SamplingUnknownProcessError.__init__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___spec
    thm := some ``w17ak_Lib_profiling_sampling_errors_py_SamplingUnknownProcessError___init___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-errors-py-SamplingScriptNotFoundError---init--"
    pyFile := "Lib/profiling/sampling/errors.py"
    pyFns := ["SamplingScriptNotFoundError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=553fba888c7b994f)."
    source := "Lib/profiling/sampling/errors.py:SamplingScriptNotFoundError.__init__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___spec
    thm := some ``w17ak_Lib_profiling_sampling_errors_py_SamplingScriptNotFoundError___init___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-errors-py-SamplingModuleNotFoundError---init--"
    pyFile := "Lib/profiling/sampling/errors.py"
    pyFns := ["SamplingModuleNotFoundError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=553fba888c7b994f)."
    source := "Lib/profiling/sampling/errors.py:SamplingModuleNotFoundError.__init__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___spec
    thm := some ``w17ak_Lib_profiling_sampling_errors_py_SamplingModuleNotFoundError___init___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector---init--"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (9/11 non-trivial mutants killed, 2 paths, sha256=06df4770916e02c7)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector.__init__"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector___init___wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--create-thread"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._create_thread"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 1 paths, sha256=a20b2e044030dd26)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._create_thread"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__create_thread_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--is-python"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._is_python"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=91ec75aa621ca461)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._is_python"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__is_python_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--add-marker"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._add_marker"]
    statement := "Certified bytecode WP with E37 blind external spec (8/10 non-trivial mutants killed, 3 paths, sha256=d1dc1fed8e26f794)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._add_marker"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__add_marker_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector-export"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector.export"]
    statement := "Certified bytecode WP with E37 blind external spec (12/16 non-trivial mutants killed, 1 paths, sha256=247f81f1f1014ffd)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector.export"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--build-marker-schema"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._build_marker_schema"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 3 paths, sha256=4f0bd93ce3e989b8)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._build_marker_schema"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_marker_schema_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--build-profile"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._build_profile"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=97cacd429e373d6c)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._build_profile"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__build_profile_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--profile-tail"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._profile_tail"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 2 paths, sha256=4b5867ea85510f77)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._profile_tail"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_tail_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--prepare-for-serialization"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._prepare_for_serialization"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 4 paths, sha256=6c6f6ab34b75036c)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._prepare_for_serialization"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__prepare_for_serialization_wp },
  { id := "bytecode-wp-w17ak-Lib-profiling-sampling-gecko-collector-py-GeckoCollector--stream-markers"
    pyFile := "Lib/profiling/sampling/gecko_collector.py"
    pyFns := ["GeckoCollector._stream_markers"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=ebebd40b16c7a541)."
    source := "Lib/profiling/sampling/gecko_collector.py:GeckoCollector._stream_markers"
    status := .proven
    prop := ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_spec
    thm := some ``w17ak_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_markers_wp }
]

end PyLean.Bytecode.Wave17ak
