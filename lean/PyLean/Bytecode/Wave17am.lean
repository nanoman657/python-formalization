import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17am): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17am

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___code : Code :=
{
  name := "__init__"
  qualname := "StackTraceCollector.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["sample_interval_usec", "skip_idle"]
  localsplusnames := #["self", "sample_interval_usec", "skip_idle"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "sample_interval_usec" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "skip_idle" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___wp : w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___spec := by
  unfold w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "collect"
  qualname := "StackTraceCollector.collect"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.int (1), k_1, k_2]
  names := #["len", "_iter_stacks", "skip_idle", "process_frames"]
  localsplusnames := #["self", "stack_frames", "timestamps_us", "weight", "frames", "thread_id"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt14 rt17 rt18 : Rt) (k_1 k_2 arg2 g3 call5 arg0 m8 self9 arg1 a11 callkw13 it15 idx16 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "len" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_iter_stacks" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "skip_idle" (rt7) = .ok a11 rt10) →
    (kwNames (k_1) (rt10) = .ok kw12 (rt10)) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, a11]) kw12 (rt10) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (callkw13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt10 rt13 rt14 : Rt) (k_1 k_2 arg2 arg0 m4 self5 arg1 a7 callkw9 it11 idx12 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_iter_stacks" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "skip_idle" (rt3) = .ok a7 rt6) →
    (kwNames (k_1) (rt6) = .ok kw8 (rt6)) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, a7]) kw8 (rt6) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e c, (getIterStack e c (callkw9) : RM (List Val)) (rt10) = .ok [it11, idx12] rt13) →
    (∀ e, (virtualNext e (it11) (idx12) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt14 rt17 rt20 rt23 rt24 rt29 rt30 : Rt) (k_1 k_2 arg2 g3 call5 arg0 m8 self9 arg1 a11 callkw13 it15 idx16 item18 idx19 u21 u22 m25 self26 callkw28 : Val) (kw12 kw27 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "len" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_iter_stacks" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "skip_idle" (rt7) = .ok a11 rt10) →
    (kwNames (k_1) (rt10) = .ok kw12 (rt10)) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, a11]) kw12 (rt10) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (callkw13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok (some (item18, idx19)) rt20) →
    (∀ ctx, (unpackIterable om ctx (item18) 2 none : RM (List Val)) (rt20) = .ok [u21, u22] rt23) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "process_frames" (rt23) = .ok (m25, self26) rt24) →
    (kwNames (k_2) (rt24) = .ok kw27 (rt24)) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [u21, u22, call5]) kw27 (rt24) = .ok callkw28 rt29) →
    (rt29.pendingExc = .null) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it15) (idx19) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt10 rt13 rt16 rt19 rt20 rt25 rt26 : Rt) (k_1 k_2 arg2 arg0 m4 self5 arg1 a7 callkw9 it11 idx12 item14 idx15 u17 u18 m21 self22 callkw24 : Val) (kw8 kw23 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_iter_stacks" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "skip_idle" (rt3) = .ok a7 rt6) →
    (kwNames (k_1) (rt6) = .ok kw8 (rt6)) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, a7]) kw8 (rt6) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e c, (getIterStack e c (callkw9) : RM (List Val)) (rt10) = .ok [it11, idx12] rt13) →
    (∀ e, (virtualNext e (it11) (idx12) : RM (Option (Val × Val))) (rt13) = .ok (some (item14, idx15)) rt16) →
    (∀ ctx, (unpackIterable om ctx (item14) 2 none : RM (List Val)) (rt16) = .ok [u17, u18] rt19) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "process_frames" (rt19) = .ok (m21, self22) rt20) →
    (kwNames (k_2) (rt20) = .ok kw23 (rt20)) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [u17, u18, Val.int 1]) kw23 (rt20) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it11) (idx15) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_wp : w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_spec := by
  unfold w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_code : Code :=
{
  name := "set_stats"
  qualname := "FlamegraphCollector.set_stats"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "Set profiling statistics to include in flamegraph data.", .str "sample_interval_usec", .str "duration_sec", .str "sample_rate", .str "error_rate", .str "missed_samples", .str "mode"]
  names := #["stats"]
  localsplusnames := #["self", "sample_interval_usec", "duration_sec", "sample_rate", "error_rate", "missed_samples", "mode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BUILD_MAP, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (arg1 arg2 arg3 arg4 arg5 arg6 mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_code) →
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
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "sample_interval_usec"), (arg1), (.str "duration_sec"), (arg2), (.str "sample_rate"), (arg3), (.str "error_rate"), (arg4), (.str "missed_samples"), (arg5), (.str "mode"), (arg6)]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "stats" (mp1) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 16 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 : Rt) (arg1 arg2 arg3 arg4 arg5 arg6 mp1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_code) →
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
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "sample_interval_usec"), (arg1), (.str "duration_sec"), (arg2), (.str "sample_rate"), (arg3), (.str "error_rate"), (arg4), (.str "missed_samples"), (arg5), (.str "mode"), (arg6)]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "stats" (mp1) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_wp : w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_spec := by
  unfold w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_code (k_6 : Val) : Code :=
{
  name := "set_replay_stats"
  qualname := "FlamegraphCollector.set_replay_stats"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Restore measured statistics stored in a binary profile.", .str "duration_sec", .str "sample_rate", .str "error_rate", .str "missed_samples", .str "mode", k_6]
  names := #["get", "set_stats", "sample_interval_usec", "stats"]
  localsplusnames := #["self", "info", "duration_sec", "sample_rate"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (k_6 arg1 m2 self3 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "duration_sec"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "get" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.str "sample_rate"]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (k_6 arg1 m2 self3 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "duration_sec"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "get" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.str "sample_rate"]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (call4 ≠ .none) →
    (call9 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt14 rt16 rt20 rt21 rt25 rt26 rt28 rt32 rt35 : Rt) (k_6 arg1 m2 self3 call4 m7 self8 call9 arg0 m12 self13 a15 m17 self18 call19 m22 self23 call24 a27 m29 self30 call31 callkw34 : Val) (kw33 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "duration_sec"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "get" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.str "sample_rate"]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (call4 ≠ .none) →
    (call9 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "set_stats" (rt10) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "sample_interval_usec" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "get" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [.str "error_rate"]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg1) "get" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.str "missed_samples"]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stats" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "get" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [.str "mode"]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (kwNames (k_6) (rt32) = .ok kw33 (rt32)) →
    (methodParts (m12) (rt32) = .ok none (rt32)) →
    (isFunction (m12) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [a15, call4, call9, call19, call24, call31]) kw33 (rt32) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_wp : w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_spec := by
  unfold w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_code : Code :=
{
  name := "_convert_to_flamegraph_format"
  qualname := "DiffFlamegraphCollector._convert_to_flamegraph_format"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 1
  stacksize := 6
  consts := #[.str "Convert to flamegraph format with differential annotations.", .float (UInt64.ofNat 4607182418800017408)]
  names := #["_baseline_collector", "_load_baseline", "super", "_convert_to_flamegraph_format", "_aggregate_path_samples", "_root", "_total_samples", "sample_interval_usec", "_annotate_nodes_with_diff", "_add_elided_flamegraph"]
  localsplusnames := #["self", "current_flamegraph", "current_stats", "baseline_stats", "baseline_total", "scale", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 53 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 53 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_baseline_collector" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))

theorem w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_wp : w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_spec := by
  unfold w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_spec
  intros
  bytecode_wp


def w17am_Lib_profiling_tracing___init___py_label_code : Code :=
{
  name := "label"
  qualname := "label"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "~"]
  names := #["isinstance", "str", "co_filename", "co_firstlineno", "co_name"]
  localsplusnames := #["code"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_profiling_tracing___init___py_label_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_tracing___init___py_label_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_tracing___init___py_label_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.ref (rt8).heap.size) { { rt8 with heap := (rt8).heap.push (.tuple ([.str "~", Val.int 0, arg0] : List Val).toArray) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.tuple ([.str "~", Val.int 0, arg0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt13 : Rt) (g1 arg0 g3 call5 a10 a12 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_profiling_tracing___init___py_label_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "co_filename" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "co_firstlineno" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "co_name" (rt11) = .ok a14 rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.ref (rt13).heap.size) { { rt13 with heap := (rt13).heap.push (.tuple ([a10, a12, a14] : List Val).toArray) } with pyRecursionRemaining := ({ rt13 with heap := (rt13).heap.push (.tuple ([a10, a12, a14] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17am_Lib_profiling_tracing___init___py_label_wp : w17am_Lib_profiling_tracing___init___py_label_spec := by
  unfold w17am_Lib_profiling_tracing___init___py_label_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_Stats___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "Stats.__init__"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, k_1]
  names := #["sys", "stdout", "stream", "len", "init", "add"]
  localsplusnames := #["self", "stream", "args", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_Stats___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt18 rt19 rt22 : Rt) (k_1 arg1 arg0 g4 arg2 call6 res10 res12 m15 self16 call17 a20 callex21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "len" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (g4) (rt5) = .ok none (rt5)) →
    (isFunction (g4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [arg2]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (Val.int 0) (rt9) = .ok res10 rt11) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (k_1) (rt11) = .ok res12 rt13) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "init" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [res10]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "add" (rt18) = .ok a20 rt19) →
    ((isExactTuple (res12) : RM Bool) (rt19) = .ok true (rt19)) →
    ((isFunction (a20) : RM Bool) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.callDict ctx (a20) (res12) (.null) (rt19) = .ok callex21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt10 rt14 rt15 rt18 : Rt) (k_1 arg1 arg0 g4 arg2 call6 m11 self12 call13 a16 callex17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "len" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (g4) (rt5) = .ok none (rt5)) →
    (isFunction (g4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [arg2]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "init" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.none]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "add" (rt14) = .ok a16 rt15) →
    ((isExactTuple (arg2) : RM Bool) (rt15) = .ok true (rt15)) →
    ((isFunction (a16) : RM Bool) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.callDict ctx (a16) (arg2) (.null) (rt15) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt18 rt22 rt23 rt26 : Rt) (k_1 arg1 g3 a6 arg0 g8 arg2 call10 res14 res16 m19 self20 call21 a24 callex25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "stdout" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (a6) (rt5) = .ok () rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "len" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (Val.int 0) (rt13) = .ok res14 rt15) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (k_1) (rt15) = .ok res16 rt17) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "init" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [res14]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "add" (rt22) = .ok a24 rt23) →
    ((isExactTuple (res16) : RM Bool) (rt23) = .ok true (rt23)) →
    ((isFunction (a24) : RM Bool) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.callDict ctx (a24) (res16) (.null) (rt23) = .ok callex25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt14 rt18 rt19 rt22 : Rt) (k_1 arg1 g3 a6 arg0 g8 arg2 call10 m15 self16 call17 a20 callex21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "stdout" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (a6) (rt5) = .ok () rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "len" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "init" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.none]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "add" (rt18) = .ok a20 rt19) →
    ((isExactTuple (arg2) : RM Bool) (rt19) = .ok true (rt19)) →
    ((isFunction (a20) : RM Bool) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.callDict ctx (a20) (arg2) (.null) (rt19) = .ok callex21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_Stats___init___wp : w17am_Lib_pstats_py_Stats___init___spec := by
  unfold w17am_Lib_pstats_py_Stats___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_Stats_get_top_level_stats_code (k_1 : Val) : Code :=
{
  name := "get_top_level_stats"
  qualname := "Stats.get_top_level_stats"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "jprofile", k_1]
  names := #["stats", "items", "total_calls", "prim_calls", "total_tt", "top_level", "add", "len", "func_std_string", "max_name_len"]
  localsplusnames := #["self", "func", "cc", "nc", "tt", "ct", "callers"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 181 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .UNPACK_SEQUENCE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 156 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 183 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_Stats_get_top_level_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_top_level_stats_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stats" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt11 : Rt) (k_1 arg0 a2 m4 self5 call6 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_top_level_stats_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stats" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_Stats_get_top_level_stats_wp : w17am_Lib_pstats_py_Stats_get_top_level_stats_spec := by
  unfold w17am_Lib_pstats_py_Stats_get_top_level_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_Stats_sort_stats_code (k_5 : Val) (k_8 : Val) (k_9 : Val) : Code :=
{
  name := "sort_stats"
  qualname := "Stats.sort_stats"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 16
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.int (0), .str "stdname", .str "calls", .str "time", .str "cumulative", k_5, .str "Can't have mixed argument type", .str ", ", k_8, k_9]
  names := #["fcn_list", "len", "isinstance", "int", "type", "TypeError", "get_sort_arg_defs", "sort_type", "SortKey", "value", "stats", "items", "append", "func_std_string", "sort", "cmp_to_key", "TupleComp", "compare"]
  localsplusnames := #["self", "field", "arg", "sort_arg_defs", "sort_tuple", "connector", "word", "stats_list", "func", "cc", "nc", "tt", "ct", "callers", "fcn_list", "tuple"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_MAP, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 76 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_CONST, arg := 9 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 106 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 83 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_BACKWARD, arg := 108 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .UNPACK_SEQUENCE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 154 }, { op := .STORE_FAST_STORE_FAST, arg := 188 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 154 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 188 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST, arg := 7 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_Stats_sort_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_8 k_9 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_sort_stats_code k_5 k_8 k_9) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 : Rt) (k_5 k_8 k_9 arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_sort_stats_code k_5 k_8 k_9) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "fcn_list" (Val.int 0) (rt2) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (arg0) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_Stats_sort_stats_wp : w17am_Lib_pstats_py_Stats_sort_stats_spec := by
  unfold w17am_Lib_pstats_py_Stats_sort_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_Stats_get_stats_profile_code (k_1 : Val) : Code :=
{
  name := "get_stats_profile"
  qualname := "Stats.get_stats_profile"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 20
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "This method returns an instance of StatsProfile, which contains a mapping\nof function names to instances of FunctionProfile. Each FunctionProfile\ninstance holds information related to the function's profile such as how\nlong the function took to run, how many times it was called, etc...\n", k_1, .str "/"]
  names := #["fcn_list", "list", "stats", "keys", "StatsProfile", "float", "f8", "total_tt", "str", "FunctionProfile"]
  localsplusnames := #["self", "func_list", "total_tt", "func_profiles", "stats_profile", "func", "cc", "nc", "tt", "ct", "callers", "file_name", "line_number", "func_name", "ncalls", "tottime", "percall_tottime", "cumtime", "percall_cumtime", "func_profile"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 34 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 213 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 103 }, { op := .STORE_FAST_STORE_FAST, arg := 137 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 188 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 118 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 33 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .JUMP_FORWARD, arg := 25 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 135 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .JUMP_FORWARD, arg := 25 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 150 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 18 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .CALL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 19 }, { op := .LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 61 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 215 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_Stats_get_stats_profile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_stats_profile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 rt23 rt25 rt27 rt30 rt31 : Rt) (k_1 arg0 a2 a6 res7 g11 g13 a16 call17 call19 mp21 g24 call26 it28 idx29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_stats_profile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (k_1) (rt5) = .ok res7 rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "float" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "f8" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (arg0) "total_tt" (rt14) = .ok a16 rt15) →
    (methodParts (g13) (rt15) = .ok none (rt15)) →
    (isFunction (g13) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [a16]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g11) (rt18) = .ok none (rt18)) →
    (isFunction (g11) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (mkDict (rt20) = .ok mp21 rt22) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp21) : RM Unit) (rt22) = .ok () rt23) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "StatsProfile" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call19, mp21]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (res7) : RM (List Val)) (rt27) = .ok [it28, idx29] rt30) →
    (∀ e, (virtualNext e (it28) (idx29) : RM (Option (Val × Val))) (rt30) = .ok none rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call26) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 rt14 rt15 rt17 : Rt) (k_1 arg0 a2 a6 res7 g11 mp13 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_stats_profile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (k_1) (rt5) = .ok res7 rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "StatsProfile" r = .ok g11 { r with rt := rt12 }) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (methodParts (g11) (rt15) = .ok none (rt15)) →
    (isFunction (g11) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [Val.int 0, mp13]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 rt22 rt25 rt27 rt29 rt30 rt32 rt34 rt37 rt38 : Rt) (k_1 arg0 a2 g5 a8 m10 self11 call12 call14 g18 g20 a23 call24 call26 mp28 g31 call33 it35 idx36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_stats_profile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stats" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "keys" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (g5) (rt13) = .ok none (rt13)) →
    (isFunction (g5) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "float" r = .ok g18 { r with rt := rt19 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "f8" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (arg0) "total_tt" (rt21) = .ok a23 rt22) →
    (methodParts (g20) (rt22) = .ok none (rt22)) →
    (isFunction (g20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (g18) (rt25) = .ok none (rt25)) →
    (isFunction (g18) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [call24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (2 < f.fast.size) →
    (mkDict (rt27) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "StatsProfile" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (g31) (rt32) = .ok none (rt32)) →
    (isFunction (g31) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [call26, mp28]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt34) = .ok [it35, idx36] rt37) →
    (∀ e, (virtualNext e (it35) (idx36) : RM (Option (Val × Val))) (rt37) = .ok none rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call33) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 rt22 rt24 : Rt) (k_1 arg0 a2 g5 a8 m10 self11 call12 call14 g18 mp20 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_get_stats_profile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "fcn_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stats" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "keys" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (g5) (rt13) = .ok none (rt13)) →
    (isFunction (g5) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "StatsProfile" r = .ok g18 { r with rt := rt19 }) →
    (mkDict (rt19) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    (methodParts (g18) (rt22) = .ok none (rt22)) →
    (isFunction (g18) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [Val.int 0, mp20]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_Stats_get_stats_profile_wp : w17am_Lib_pstats_py_Stats_get_stats_profile_spec := by
  unfold w17am_Lib_pstats_py_Stats_get_stats_profile_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_Stats_print_callees_code (k_1 : Val) : Code :=
{
  name := "print_callees"
  qualname := "Stats.print_callees"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "called...", k_1]
  names := #["get_print_list", "calc_callees", "print_call_heading", "all_callees", "print_call_line", "print", "stream"]
  localsplusnames := #["self", "amount", "width", "list", "func"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 160 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 74 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 76 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_Stats_print_callees_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_print_callees_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_print_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt15 rt16 rt20 rt23 rt24 rt26 rt27 rt31 rt33 rt34 rt38 : Rt) (k_1 arg0 m2 self3 arg1 call4 u6 u7 m12 self13 call14 m17 self18 call19 it21 idx22 g25 a28 callkw30 g32 a35 callkw37 : Val) (kw29 kw36 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_print_callees_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "get_print_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (u7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "calc_callees" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "print_call_heading" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [u6, .str "called..."]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e c, (getIterStack e c (u7) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "print" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt26) = .ok a28 rt27) →
    (kwNames (k_1) (rt27) = .ok kw29 (rt27)) →
    (methodParts (g25) (rt27) = .ok none (rt27)) →
    (isFunction (g25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [a28]) kw29 (rt27) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "print" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt33) = .ok a35 rt34) →
    (kwNames (k_1) (rt34) = .ok kw36 (rt34)) →
    (methodParts (g32) (rt34) = .ok none (rt34)) →
    (isFunction (g32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [a35]) kw36 (rt34) = .ok callkw37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (arg0) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 : Rt) (k_1 arg0 m2 self3 arg1 call4 u6 u7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_print_callees_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "get_print_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (u7) (rt8) = .ok false rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (arg0) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt15 rt16 rt20 rt23 rt26 rt27 rt30 rt31 rt34 rt37 rt39 rt40 rt42 rt43 rt47 rt49 rt50 rt54 : Rt) (k_1 arg0 m2 self3 arg1 call4 u6 u7 m12 self13 call14 m17 self18 call19 it21 idx22 item24 idx25 a28 m32 self33 a35 res36 call38 g41 a44 callkw46 g48 a51 callkw53 : Val) (kw45 kw52 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_print_callees_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "get_print_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (u7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "calc_callees" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "print_call_heading" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [u6, .str "called..."]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e c, (getIterStack e c (u7) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "all_callees" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.contains ctx (a28) (item24) (rt27) = .ok true rt30) →
    (∀ ctx, om.getMethod ctx (arg0) "print_call_line" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "all_callees" (rt31) = .ok a35 rt34) →
    (∀ ctx, om.binaryOp ctx 26 (a35) (item24) (rt34) = .ok res36 rt37) →
    (methodParts (m32) (rt37) = .ok none (rt37)) →
    (isFunction (m32) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [u6, item24, res36]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ((rt39).pendingExc = .null) →
    (∀ e, (virtualNext e (it21) (idx25) : RM (Option (Val × Val))) (rt39) = .ok none rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "print" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt42) = .ok a44 rt43) →
    (kwNames (k_1) (rt43) = .ok kw45 (rt43)) →
    (methodParts (g41) (rt43) = .ok none (rt43)) →
    (isFunction (g41) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (g41) (withSelf (.null) [a44]) kw45 (rt43) = .ok callkw46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt47 → loadGlobal e "print" r = .ok g48 { r with rt := rt49 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt49) = .ok a51 rt50) →
    (kwNames (k_1) (rt50) = .ok kw52 (rt50)) →
    (methodParts (g48) (rt50) = .ok none (rt50)) →
    (isFunction (g48) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (g48) (withSelf (.null) [a51]) kw52 (rt50) = .ok callkw53 rt54) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (arg0) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt15 rt16 rt20 rt23 rt26 rt27 rt30 rt31 rt35 rt36 rt38 rt39 rt41 rt42 rt46 rt48 rt49 rt53 : Rt) (k_1 arg0 m2 self3 arg1 call4 u6 u7 m12 self13 call14 m17 self18 call19 it21 idx22 item24 idx25 a28 m32 self33 mp34 call37 g40 a43 callkw45 g47 a50 callkw52 : Val) (kw44 kw51 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_Stats_print_callees_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "get_print_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (u7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "calc_callees" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "print_call_heading" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [u6, .str "called..."]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e c, (getIterStack e c (u7) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "all_callees" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.contains ctx (a28) (item24) (rt27) = .ok false rt30) →
    (∀ ctx, om.getMethod ctx (arg0) "print_call_line" (rt30) = .ok (m32, self33) rt31) →
    (mkDict (rt31) = .ok mp34 rt35) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp34) : RM Unit) (rt35) = .ok () rt36) →
    (methodParts (m32) (rt36) = .ok none (rt36)) →
    (isFunction (m32) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [u6, item24, mp34]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ((rt38).pendingExc = .null) →
    (∀ e, (virtualNext e (it21) (idx25) : RM (Option (Val × Val))) (rt38) = .ok none rt39) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "print" r = .ok g40 { r with rt := rt41 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt41) = .ok a43 rt42) →
    (kwNames (k_1) (rt42) = .ok kw44 (rt42)) →
    (methodParts (g40) (rt42) = .ok none (rt42)) →
    (isFunction (g40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [a43]) kw44 (rt42) = .ok callkw45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "print" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt48) = .ok a50 rt49) →
    (kwNames (k_1) (rt49) = .ok kw51 (rt49)) →
    (methodParts (g47) (rt49) = .ok none (rt49)) →
    (isFunction (g47) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (g47) (withSelf (.null) [a50]) kw51 (rt49) = .ok callkw52 rt53) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (arg0) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_Stats_print_callees_wp : w17am_Lib_pstats_py_Stats_print_callees_spec := by
  unfold w17am_Lib_pstats_py_Stats_print_callees_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_TupleComp_compare_code : Code :=
{
  name := "compare"
  qualname := "TupleComp.compare"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0)]
  names := #["comp_select_list"]
  localsplusnames := #["self", "left", "right", "index", "direction", "l", "r"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_TupleComp_compare_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_TupleComp_compare_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "comp_select_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_TupleComp_compare_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "comp_select_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (Val.int 0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_TupleComp_compare_wp : w17am_Lib_pstats_py_TupleComp_compare_spec := by
  unfold w17am_Lib_pstats_py_TupleComp_compare_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pstats_py_count_calls_code : Code :=
{
  name := "count_calls"
  qualname := "count_calls"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Sum the caller statistics to get total number of calls received."]
  names := #["values"]
  localsplusnames := #["callers", "nc", "calls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pstats_py_count_calls_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_count_calls_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 : Rt) (arg0 m2 self3 call4 it6 idx7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_count_calls_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (Val.int 0) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt13 rt14 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 res12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pstats_py_count_calls_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (2 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 13 (Val.int 0) (item9) (rt11) = .ok res12 rt13) →
    (1 < f.fast.size) →
    ((rt13).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (res12) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17am_Lib_pstats_py_count_calls_wp : w17am_Lib_pstats_py_count_calls_spec := by
  unfold w17am_Lib_pstats_py_count_calls_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pty_py__open_terminal_code : Code :=
{
  name := "_open_terminal"
  qualname := "_open_terminal"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Open pty master and return (master_fd, tty_name).", .str "pqrstuvwxyzPQRST", .str "0123456789abcdef", .str "/dev/pty", .str "/dev/tty", .str "out of pty devices"]
  names := #["os", "open", "O_RDWR", "OSError"]
  localsplusnames := #["x", "y", "pty_name", "fd"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 89 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 79 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .JUMP_BACKWARD, arg := 91 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 112 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[159, 37, 65, 45, 8, 193, 45, 11, 65, 60, 11, 193, 59, 1, 65, 60, 11]
}

def w17am_Lib_pty_py__open_terminal_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__open_terminal_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (.str "pqrstuvwxyzPQRST") : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 rt6 rt8 rt10 : Rt) (it1 idx2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__open_terminal_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (.str "pqrstuvwxyzPQRST") : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "OSError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "out of pty devices"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 108 } (ev9) (rt10))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt9 rt10 rt11 rt13 rt15 rt17 : Rt) (it1 idx2 item4 idx5 it7 idx8 g12 call14 ev16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__open_terminal_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (.str "pqrstuvwxyzPQRST") : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (0 < f.fast.size) →
    (∀ e c, (getIterStack e c (.str "0123456789abcdef") : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    ((rt10).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "OSError" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [.str "out of pty devices"]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call14) (Val.null) (rt15) = .error (.exc ev16) rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev16)) (excFinalRt P { f with instrPtr := 108 } (ev16) (rt17))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt23 rt26 rt28 rt30 : Rt) (it1 idx2 item4 idx5 it7 idx8 item10 idx11 res13 res15 g17 a20 g21 a24 call25 res27 res29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__open_terminal_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (.str "pqrstuvwxyzPQRST") : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (0 < f.fast.size) →
    (∀ e c, (getIterStack e c (.str "0123456789abcdef") : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.str "/dev/pty") (item4) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.binaryOp ctx 0 (res13) (item10) (rt14) = .ok res15 rt16) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "open" (rt18) = .ok a20 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "O_RDWR" (rt22) = .ok a24 rt23) →
    (methodParts (a20) (rt23) = .ok none (rt23)) →
    (isFunction (a20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [res15, a24]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.str "/dev/tty") (item4) (rt26) = .ok res27 rt28) →
    (∀ ctx, om.binaryOp ctx 0 (res27) (item10) (rt28) = .ok res29 rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.ref (rt30).heap.size) { { rt30 with heap := (rt30).heap.push (.tuple ([call25, res29] : List Val).toArray) } with pyRecursionRemaining := ({ rt30 with heap := (rt30).heap.push (.tuple ([call25, res29] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17am_Lib_pty_py__open_terminal_wp : w17am_Lib_pty_py__open_terminal_spec := by
  unfold w17am_Lib_pty_py__open_terminal_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pty_py_fork_code : Code :=
{
  name := "fork"
  qualname := "fork"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "fork() -> (pid, master_fd)\nFork and make the child a session leader with a controlling terminal."]
  names := #["os", "forkpty", "CHILD", "setsid", "OSError", "AttributeError", "openpty", "fork", "close", "login_tty"]
  localsplusnames := #["pid", "fd", "master_fd", "slave_fd"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_FORWARD, arg := 4 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[131, 23, 65, 20, 0, 166, 21, 65, 1, 0, 193, 1, 11, 65, 17, 3, 193, 16, 1, 65, 17, 3, 193, 20, 17, 65, 40, 3, 193, 39, 1, 65, 40, 3]
}

def w17am_Lib_pty_py_fork_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 : Rt) (ev1 g3 g5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py_fork_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "OSError" r = .ok g5 { r with rt := rt6 }) →
    (checkExceptTypeValid (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (rt6).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }

theorem w17am_Lib_pty_py_fork_wp : w17am_Lib_pty_py_fork_spec := by
  unfold w17am_Lib_pty_py_fork_spec
  intros
  bytecode_wp


def w17am_Lib_pty_py__copy_code (k_1 : Val) : Code :=
{
  name := "_copy"
  qualname := "_copy"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 13
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Parent copy loop.\nCopies\n        pty master -> standard output   (master_read)\n        standard input -> pty master    (stdin_read)", k_1, .int (4096), .bytes []]
  names := #["os", "get_blocking", "set_blocking", "_copy", "STDIN_FILENO", "STDOUT_FILENO", "len", "append", "select", "write", "OSError"]
  localsplusnames := #["master_fd", "master_read", "stdin_read", "high_waterlevel", "stdin_avail", "stdout_avail", "i_buf", "o_buf", "rfds", "wfds", "_xfds", "n", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 7 }, { op := .NOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 137 }, { op := .BUILD_LIST, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 137 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 123 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 8 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 124 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 9 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 107 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 4 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 108 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD, arg := 97 }, { op := .CACHE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 5 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 169 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 12 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 173 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[182, 13, 71, 21, 0, 196, 56, 31, 71, 49, 0, 197, 30, 8, 72, 4, 0, 199, 21, 25, 71, 46, 3, 199, 49, 13, 72, 1, 3, 200, 0, 1, 72, 1, 3, 200, 4, 13, 72, 20, 3, 200, 19, 1, 72, 20, 3]
}

def w17am_Lib_pty_py__copy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__copy_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 rt19 rt21 rt22 rt25 : Rt) (k_1 g1 a4 arg0 call5 g9 a12 call13 g15 arg1 arg2 callkw18 g20 a23 call24 : Val) (kw17 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pty_py__copy_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_blocking" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "os" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "set_blocking" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [arg0, .bool false]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_copy" r = .ok g15 { r with rt := rt16 }) →
    (kwNames (k_1) (rt16) = .ok kw17 (rt16)) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, arg1, arg2]) kw17 (rt16) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "os" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (g20) "set_blocking" (rt21) = .ok a23 rt22) →
    (methodParts (a23) (rt22) = .ok none (rt22)) →
    (isFunction (a23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (a23) (withSelf (.null) [arg0, .bool true]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17am_Lib_pty_py__copy_wp : w17am_Lib_pty_py__copy_spec := by
  unfold w17am_Lib_pty_py__copy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_py_compile_py_compile_code (k_1 : Val) (k_5 : Val) : Code :=
{
  name := "compile"
  qualname := "compile"
  flags := 67108867
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 19
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Byte-compile one Python source file to Python bytecode.\n\n:param file: The source file name.\n:param cfile: The target byte compiled file name.  When not given, this\n    defaults to the PEP 3147/PEP 488 location.\n:param dfile: Purported file name, i.e. the file name that shows up in\n    error messages.  Defaults to the source file name.\n:param doraise: Flag indicating whether or not an exception should be\n    raised when a compile error is found.  If an exception occurs and this\n    flag is set to False, a string indicating the nature of the exception\n    will be printed, and the function will return to the caller. If an\n    exception occurs and this flag is set to True, a PyCompileError\n    exception will be raised.\n:param optimize: The optimization level for the compiler.  Valid values\n    are -1, 0, 1 and 2.  A value of -1 means to use the optimization\n    level of the current interpreter, as given by -O command line options.\n:param invalidation_mode:\n:param quiet: Return full output with False or 0, errors only with 1,\n    and no output with 2.\n\n:return: Path to the resulting byte compiled file.\n\nNote that it isn't necessary to byte-compile Python modules for\nexecution efficiency -- Python itself byte-compiles a module when\nit is loaded, and if it can, writes out the bytecode to the\ncorresponding .pyc file.\n\nHowever, if a Python installation is shared between users, it is a\ngood idea to byte-compile all modules upon installation, since\nother users may not be able to write in the source directories,\nand thus they won't be able to write the .pyc file, and then\nthey would be byte-compiling every module each time it is loaded.\nThis can slow down program start-up considerably.\n\nSee compileall.py for a script/module that uses this module to\nbyte-compile all installed files (or all files in selected\ndirectories).\n\nDo note that FileExistsError is raised if cfile ends up pointing at a\nnon-regular file or symlink. Because the compilation uses a file renaming,\nthe resulting file would be regular and thus not the same type of file as\nit was previously.\n", k_1, .str "{} is a symlink and will be changed into a regular file if import writes a byte-compiled file to it", .str "{} is a non-regular file and will be changed into a regular one if import writes a byte-compiled file to it", .str "<py_compile>", k_5, .str "\n", .str "mtime", .str "size"]
  names := #["_get_default_invalidation_mode", "importlib", "util", "cache_from_source", "os", "path", "islink", "FileExistsError", "format", "exists", "isfile", "machinery", "SourceFileLoader", "get_data", "source_to_code", "Exception", "PyCompileError", "__class__", "sys", "stderr", "write", "msg", "dirname", "makedirs", "PycInvalidationMode", "TIMESTAMP", "path_stats", "_bootstrap_external", "_code_to_timestamp_pyc", "source_hash", "_code_to_hash_pyc", "CHECKED_HASH", "_calc_mode", "_write_atomic"]
  localsplusnames := #["file", "cfile", "dfile", "doraise", "optimize", "invalidation_mode", "quiet", "optimization", "msg", "loader", "source_bytes", "code", "err", "py_exc", "dirname", "source_stats", "bytecode", "source_hash", "mode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 31 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST, arg := 9 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 162 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_ATTR, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 191 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_CONST, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .JUMP_FORWARD, arg := 81 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 18 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 67 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 109 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 12 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 194 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_FAST, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 13 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 13 }, { op := .LOAD_ATTR, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 12 }, { op := .DELETE_FAST, arg := 12 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 12 }, { op := .DELETE_FAST, arg := 12 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 112 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[197, 0, 29, 74, 3, 0, 197, 30, 61, 75, 61, 0, 202, 3, 11, 75, 58, 3, 202, 14, 65, 33, 75, 53, 3, 203, 53, 5, 75, 58, 3, 203, 61, 11, 76, 12, 3, 204, 11, 1, 76, 12, 3]
}

def w17am_Lib_py_compile_py_compile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_5 arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[5]? = some arg5 →
    (arg5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_get_default_invalidation_mode" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_5 arg5 arg1 arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (arg5 ≠ .none) →
    (arg1 = .none) →
    (∀ ctx, evalCompareOp om ctx 188 (arg4) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 22 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_5 arg5 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (arg5 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 103 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt18 rt22 rt24 rt26 : Rt) (k_1 k_5 arg5 g1 call3 arg1 g5 a8 m10 self11 call12 g16 m19 self20 call21 call23 ev25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (arg5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_get_default_invalidation_mode" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "path" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "islink" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "FileExistsError" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getMethod ctx (.str "{} is a symlink and will be changed into a regular file if import writes a byte-compiled file to it") "format" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [arg1]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (methodParts (g16) (rt22) = .ok none (rt22)) →
    (isFunction (g16) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [call21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call23) (Val.null) (rt24) = .error (.exc ev25) rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .error (.exc (ev25)) (excFinalRt P { f with instrPtr := 167 } (ev25) (rt26))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt18 rt20 rt22 : Rt) (k_1 k_5 arg5 arg1 g1 a4 m6 self7 call8 g12 m15 self16 call17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (arg5 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "islink" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "FileExistsError" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getMethod ctx (.str "{} is a symlink and will be changed into a regular file if import writes a byte-compiled file to it") "format" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g12) (rt18) = .ok none (rt18)) →
    (isFunction (g12) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 167 } (ev21) (rt22))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt13 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt29 rt31 rt35 rt37 rt39 rt40 rt44 rt46 rt48 : Rt) (k_1 k_5 arg5 g1 call3 arg1 g5 a8 m10 self11 call12 g16 a19 m21 self22 call23 g27 a30 m32 self33 call34 g38 m41 self42 call43 call45 ev47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (arg5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_get_default_invalidation_mode" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "path" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "islink" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "os" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "path" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "exists" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg1]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "os" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "path" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "isfile" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [arg1]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call34) (rt35) = .ok false rt37) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt37 → loadGlobal e "FileExistsError" r = .ok g38 { r with rt := rt39 }) →
    (∀ ctx, om.getMethod ctx (.str "{} is a non-regular file and will be changed into a regular one if import writes a byte-compiled file to it") "format" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [arg1]) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (methodParts (g38) (rt44) = .ok none (rt44)) →
    (isFunction (g38) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (g38) (withSelf (.null) [call43]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call45) (Val.null) (rt46) = .error (.exc ev47) rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .error (.exc (ev47)) (excFinalRt P { f with instrPtr := 269 } (ev47) (rt48))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt20 rt22 rt24 rt25 rt27 rt31 rt33 rt35 rt36 rt40 rt42 rt44 : Rt) (k_1 k_5 arg5 arg1 g1 a4 m6 self7 call8 g12 a15 m17 self18 call19 g23 a26 m28 self29 call30 g34 m37 self38 call39 call41 ev43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_py_compile_py_compile_code k_1 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[5]? = some arg5 →
    (arg5 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "islink" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "os" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (g12) "path" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "exists" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg1]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "os" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "path" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "isfile" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [arg1]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt31) = .ok false rt33) →
    (8 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "FileExistsError" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getMethod ctx (.str "{} is a non-regular file and will be changed into a regular one if import writes a byte-compiled file to it") "format" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [arg1]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (g34) (rt40) = .ok none (rt40)) →
    (isFunction (g34) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call41) (Val.null) (rt42) = .error (.exc ev43) rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev43)) (excFinalRt P { f with instrPtr := 269 } (ev43) (rt44)))

theorem w17am_Lib_py_compile_py_compile_wp : w17am_Lib_py_compile_py_compile_spec := by
  unfold w17am_Lib_py_compile_py_compile_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_replace_code (k_1 : Val) : Code :=
{
  name := "replace"
  qualname := "replace"
  flags := 67108871
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Do a series of global replacements on a string.", k_1]
  names := #["join", "split"]
  localsplusnames := #["text", "pairs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_replace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_replace_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_replace_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (arg0) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt12 rt14 rt16 rt18 rt20 : Rt) (k_1 arg1 res3 m6 self7 arg0 m9 self10 res11 call13 call15 res17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_replace_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 1) (rt2) = .ok res3 rt4) →
    (∀ ctx, om.getMethod ctx (res3) "join" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "split" (rt5) = .ok (m9, self10) rt8) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) (rt8) = .ok res11 rt12) →
    (methodParts (m9) (rt12) = .ok none (rt12)) →
    (isFunction (m9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [res11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m6) (rt14) = .ok none (rt14)) →
    (isFunction (m6) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_1) (rt16) = .ok res17 rt18) →
    (1 < f.fast.size) →
    ((rt18).pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (res17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call15) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_replace_wp : w17am_Lib_pydoc_py_replace_spec := by
  unfold w17am_Lib_pydoc_py_replace_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py__split_list_code : Code :=
{
  name := "_split_list"
  qualname := "_split_list"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Split sequence s via predicate, and return pair ([true], [false]).\n\nThe return value is a 2-tuple of lists,\n    ([x for x in s if predicate(x)],\n     [x for x in s if not predicate(x)])\n"]
  names := #["append"]
  localsplusnames := #["s", "predicate", "yes", "no", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py__split_list_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py__split_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (arg0 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py__split_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.ref (rt4).heap.size) { { rt4 with heap := (rt4).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ rt4 with heap := (rt4).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt11 rt15 rt16 : Rt) (arg0 it1 idx2 item4 idx5 arg1 call7 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py__split_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (4 < f.fast.size) →
    (methodParts (arg1) (rt6) = .ok none (rt6)) →
    (isFunction (arg1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [item4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [item4]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ((rt15).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt11 rt15 rt16 : Rt) (arg0 it1 idx2 item4 idx5 arg1 call7 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py__split_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with heap := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (4 < f.fast.size) →
    (methodParts (arg1) (rt6) = .ok none (rt6)) →
    (isFunction (arg1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [item4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (.ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size) "append" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [item4]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ((rt15).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, .ref ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py__split_list_wp : w17am_Lib_pydoc_py__split_list_spec := by
  unfold w17am_Lib_pydoc_py__split_list_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_ispackage_code (k_2 : Val) (k_4 : Val) : Code :=
{
  name := "ispackage"
  qualname := "ispackage"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Guess whether a path refers to a package directory.", .str "The pydoc.ispackage() function is deprecated", k_2, .str "__init__", k_4]
  names := #["warnings", "warn", "DeprecationWarning", "os", "path", "isdir", "isfile", "join"]
  localsplusnames := #["path", "ext"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 89 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 79 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_ispackage_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ispackage_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt12 rt14 rt18 rt20 rt23 rt24 : Rt) (k_2 k_4 g1 a4 g5 callkw8 g10 a13 m15 self16 arg0 call17 it21 idx22 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ispackage_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "warn" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "DeprecationWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "The pydoc.ispackage() function is deprecated", g5, Val.int 2]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e c, (getIterStack e c (k_4) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.bool false) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt12 rt14 rt18 rt20 : Rt) (k_2 k_4 g1 a4 g5 callkw8 g10 a13 m15 self16 arg0 call17 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ispackage_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "warn" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "DeprecationWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "The pydoc.ispackage() function is deprecated", g5, Val.int 2]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.bool false) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt12 rt14 rt18 rt20 rt23 rt26 rt28 rt29 rt31 rt35 rt36 rt38 rt42 rt44 rt46 rt48 : Rt) (k_2 k_4 g1 a4 g5 callkw8 g10 a13 m15 self16 arg0 call17 it21 idx22 item24 idx25 g27 a30 m32 self33 g34 a37 m39 self40 res41 call43 call45 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ispackage_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "warn" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "DeprecationWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "The pydoc.ispackage() function is deprecated", g5, Val.int 2]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e c, (getIterStack e c (k_4) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "os" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "path" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "isfile" (rt29) = .ok (m32, self33) rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "os" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (g34) "path" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "join" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.binaryOp ctx 0 (.str "__init__") (item24) (rt38) = .ok res41 rt42) →
    (methodParts (m39) (rt42) = .ok none (rt42)) →
    (isFunction (m39) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg0, res41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (methodParts (m32) (rt44) = .ok none (rt44)) →
    (isFunction (m32) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call43]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call45) (rt46) = .ok true rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.bool true) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt12 rt14 rt18 rt20 rt23 rt26 rt28 rt29 rt31 rt35 rt36 rt38 rt42 rt44 rt46 rt48 rt49 : Rt) (k_2 k_4 g1 a4 g5 callkw8 g10 a13 m15 self16 arg0 call17 it21 idx22 item24 idx25 g27 a30 m32 self33 g34 a37 m39 self40 res41 call43 call45 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ispackage_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "warnings" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "warn" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "DeprecationWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (a4) (rt6) = .ok none (rt6)) →
    (isFunction (a4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "The pydoc.ispackage() function is deprecated", g5, Val.int 2]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "isdir" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg0]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e c, (getIterStack e c (k_4) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "os" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "path" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "isfile" (rt29) = .ok (m32, self33) rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "os" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (g34) "path" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "join" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.binaryOp ctx 0 (.str "__init__") (item24) (rt38) = .ok res41 rt42) →
    (methodParts (m39) (rt42) = .ok none (rt42)) →
    (isFunction (m39) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg0, res41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (methodParts (m32) (rt44) = .ok none (rt44)) →
    (isFunction (m32) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call43]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call45) (rt46) = .ok false rt48) →
    ((rt48).pendingExc = .null) →
    (∀ e, (virtualNext e (it21) (idx25) : RM (Option (Val × Val))) (rt48) = .ok none rt49) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.bool false) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_ispackage_wp : w17am_Lib_pydoc_py_ispackage_spec := by
  unfold w17am_Lib_pydoc_py_ispackage_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_ErrorDuringImport___init___code : Code :=
{
  name := "__init__"
  qualname := "ErrorDuringImport.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "A tuple value for exc_info is deprecated, use an exception instance"]
  names := #["isinstance", "tuple", "BaseException", "type", "exc", "value", "__traceback__", "tb", "warnings", "warn", "DeprecationWarning", "filename"]
  localsplusnames := #["self", "filename", "exc_info"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 48 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_ErrorDuringImport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ErrorDuringImport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt20 rt21 rt22 rt23 rt24 : Rt) (g1 arg2 g3 call5 g9 a12 g13 call15 u17 u18 u19 arg0 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ErrorDuringImport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "warnings" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "warn" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "DeprecationWarning" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (a12) (rt14) = .ok none (rt14)) →
    (isFunction (a12) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [.str "A tuple value for exc_info is deprecated, use an exception instance", g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (arg2) 3 none : RM (List Val)) (rt16) = .ok [u17, u18, u19] rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "exc" (u17) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "value" (u18) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "tb" (u19) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg1) (rt23) = .ok () rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt22 rt23 rt25 rt26 : Rt) (g1 arg2 g3 call5 g9 g11 call13 g17 call19 arg0 a24 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ErrorDuringImport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "BaseException" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "type" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "exc" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "value" (arg2) (rt21) = .ok () rt22) →
    (∀ ctx, om.getAttr ctx (arg2) "__traceback__" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "tb" (a24) (rt23) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "filename" (arg1) (rt25) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg2 g3 call5 g9 g11 call13 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_ErrorDuringImport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "BaseException" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ ctx, doRaise om ctx (.cls "AssertionError") (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 47 } (ev17) (rt18)))

theorem w17am_Lib_pydoc_py_ErrorDuringImport___init___wp : w17am_Lib_pydoc_py_ErrorDuringImport___init___spec := by
  unfold w17am_Lib_pydoc_py_ErrorDuringImport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_Doc__get_version_code : Code :=
{
  name := "_get_version"
  qualname := "Doc._get_version"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "ignore", .str "__version__"]
  names := #["_is_stdlib_module", "warnings", "catch_warnings", "simplefilter", "DeprecationWarning", "getattr", "str"]
  localsplusnames := #["self", "object", "version"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 80 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 13 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_CHECK, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 33 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[182, 41, 66, 6, 5, 194, 6, 11, 66, 22, 9]
}

def w17am_Lib_pydoc_py_Doc__get_version_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_Doc__get_version_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_is_stdlib_module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt13 rt16 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt33 rt35 : Rt) (arg0 m2 self3 arg1 call4 g8 a11 call12 sm14 sself15 sm17 sself18 call20 g22 a25 g26 call28 g30 call32 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_Doc__get_version_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_is_stdlib_module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "warnings" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "catch_warnings" (rt9) = .ok a11 rt10) →
    (methodParts (a11) (rt10) = .ok none (rt10)) →
    (isFunction (a11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) []) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (call12) (specialName 1) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (∀ ctx, om.lookupSpecial ctx (call12) (specialName 0) (rt16) = .ok (some (sm17, sself18)) rt19) →
    (methodParts (sm17) (rt19) = .ok none (rt19)) →
    (isFunction (sm17) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (sm17) (withSelf (sself18) []) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "warnings" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "simplefilter" (rt23) = .ok a25 rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "DeprecationWarning" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (a25) (rt27) = .ok none (rt27)) →
    (isFunction (a25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a25) (withSelf (.null) [.str "ignore", g26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "getattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [arg1, .str "__version__", .none]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (methodParts (sm14) (rt33) = .ok none (rt33)) →
    (isFunction (sm14) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) [.none, .none, .none]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ((call32 == .null) = false) →
    (call32 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.str "") { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt13 rt16 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt33 rt35 rt37 rt39 : Rt) (arg0 m2 self3 arg1 call4 g8 a11 call12 sm14 sself15 sm17 sself18 call20 g22 a25 g26 call28 g30 call32 call34 g36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_Doc__get_version_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_is_stdlib_module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "warnings" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "catch_warnings" (rt9) = .ok a11 rt10) →
    (methodParts (a11) (rt10) = .ok none (rt10)) →
    (isFunction (a11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) []) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (call12) (specialName 1) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (∀ ctx, om.lookupSpecial ctx (call12) (specialName 0) (rt16) = .ok (some (sm17, sself18)) rt19) →
    (methodParts (sm17) (rt19) = .ok none (rt19)) →
    (isFunction (sm17) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (sm17) (withSelf (sself18) []) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "warnings" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "simplefilter" (rt23) = .ok a25 rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "DeprecationWarning" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (a25) (rt27) = .ok none (rt27)) →
    (isFunction (a25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a25) (withSelf (.null) [.str "ignore", g26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "getattr" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [arg1, .str "__version__", .none]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (methodParts (sm14) (rt33) = .ok none (rt33)) →
    (isFunction (sm14) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) [.none, .none, .none]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ((call32 == .null) = false) →
    (call32 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "str" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [call32]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (call38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 : Rt) (arg0 m2 self3 arg1 call4 g8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_Doc__get_version_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_is_stdlib_module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "getattr" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg1, .str "__version__", .none]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call10 == .null) = false) →
    (call10 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.str "") { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (arg0 m2 self3 arg1 call4 g8 call10 g12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_Doc__get_version_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_is_stdlib_module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "getattr" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg1, .str "__version__", .none]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call10 == .null) = false) →
    (call10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "str" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [call10]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_Doc__get_version_wp : w17am_Lib_pydoc_py_Doc__get_version_spec := by
  unfold w17am_Lib_pydoc_py_Doc__get_version_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLRepr_repr1_code : Code :=
{
  name := "repr1"
  qualname := "HTMLRepr.repr1"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "__name__", .str "repr_", .str "_"]
  names := #["hasattr", "type", "join", "__name__", "split", "getattr", "escape", "cram", "stripid", "repr", "maxother"]
  localsplusnames := #["self", "x", "level", "methodname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLRepr_repr1_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt21 rt23 rt24 rt27 rt29 : Rt) (g1 g3 arg1 call5 call7 arg0 m12 self13 g14 g16 g18 call20 call22 a25 call26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "escape" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "cram" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "stripid" r = .ok g16 { r with rt := rt17 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "repr" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [arg1]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (g16) (rt21) = .ok none (rt21)) →
    (isFunction (g16) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [call20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "maxother" (rt23) = .ok a25 rt24) →
    (methodParts (g14) (rt24) = .ok none (rt24)) →
    (isFunction (g14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call22, a25]) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m12) (rt27) = .ok none (rt27)) →
    (isFunction (m12) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 : Rt) (g1 g3 arg1 call5 call7 m12 self13 g14 call16 a19 m21 self22 call23 call25 res27 g29 arg0 call31 g35 call37 arg2 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.str "_") "join" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call16) "__name__" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "split" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m12) (rt24) = .ok none (rt24)) →
    (isFunction (m12) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "repr_") (call25) (rt26) = .ok res27 rt28) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg0, res27]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "getattr" r = .ok g35 { r with rt := rt36 }) →
    (methodParts (g35) (rt36) = .ok none (rt36)) →
    (isFunction (g35) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [arg0, res27]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (call37) (rt38) = .ok none (rt38)) →
    (isFunction (call37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (call37) (withSelf (.null) [arg1, arg2]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt35 rt39 rt41 rt43 rt45 rt47 rt48 rt51 rt53 : Rt) (g1 g3 arg1 call5 call7 m12 self13 g14 call16 a19 m21 self22 call23 call25 res27 g29 arg0 call31 m36 self37 g38 g40 g42 call44 call46 a49 call50 call52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.str "_") "join" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call16) "__name__" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "split" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m12) (rt24) = .ok none (rt24)) →
    (isFunction (m12) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "repr_") (call25) (rt26) = .ok res27 rt28) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg0, res27]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    (∀ ctx, om.getMethod ctx (arg0) "escape" (rt34) = .ok (m36, self37) rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "cram" r = .ok g38 { r with rt := rt39 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "stripid" r = .ok g40 { r with rt := rt41 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "repr" r = .ok g42 { r with rt := rt43 }) →
    (methodParts (g42) (rt43) = .ok none (rt43)) →
    (isFunction (g42) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (g42) (withSelf (.null) [arg1]) [] (rt43) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (methodParts (g40) (rt45) = .ok none (rt45)) →
    (isFunction (g40) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [call44]) [] (rt45) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "maxother" (rt47) = .ok a49 rt48) →
    (methodParts (g38) (rt48) = .ok none (rt48)) →
    (isFunction (g38) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (g38) (withSelf (.null) [call46, a49]) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (methodParts (m36) (rt51) = .ok none (rt51)) →
    (isFunction (m36) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call50]) [] (rt51) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call52) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLRepr_repr1_wp : w17am_Lib_pydoc_py_HTMLRepr_repr1_spec := by
  unfold w17am_Lib_pydoc_py_HTMLRepr_repr1_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLDoc_namelink_code : Code :=
{
  name := "namelink"
  qualname := "HTMLDoc.namelink"
  flags := 201326599
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Make a link for an identifier, given name-to-URL mappings.", .str "<a href=\"", .str "\">", .str "</a>"]
  names := #[]
  localsplusnames := #["self", "name", "dicts", "dict"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 5 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLDoc_namelink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_namelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (arg2 it1 idx2 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_namelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (arg1) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt12 rt14 : Rt) (arg2 it1 idx2 item4 idx5 arg1 res9 : Val) (cv11 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_namelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (item4) (arg1) (rt6) = .ok true rt8) →
    (∀ ctx, om.binaryOp ctx 26 (item4) (arg1) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.str ctx (res9) (rt10) = .ok (.str cv11) rt12) →
    (∀ ctx, om.str ctx (arg1) (rt12) = .ok (.str cv13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.str (String.join (([Val.str "<a href=\"", Val.str cv11, Val.str "\">", Val.str cv13, Val.str "</a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt9 : Rt) (arg2 it1 idx2 item4 idx5 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_namelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (item4) (arg1) (rt6) = .ok false rt8) →
    ((rt8).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (arg1) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLDoc_namelink_wp : w17am_Lib_pydoc_py_HTMLDoc_namelink_spec := by
  unfold w17am_Lib_pydoc_py_HTMLDoc_namelink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLDoc_classlink_code : Code :=
{
  name := "classlink"
  qualname := "HTMLDoc.classlink"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Make a link for a class.", .str "<a href=\"", .str ".html#", .str "\">", .str "</a>"]
  names := #["__name__", "sys", "modules", "get", "__module__", "hasattr", "getattr", "classname"]
  localsplusnames := #["self", "object", "modname", "name", "module"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 67 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLDoc_classlink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_classlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g20 arg2 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_classlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "classname" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1, arg2]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt33 rt35 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g20 call22 a25 g30 arg2 call32 : Val) (cv26 cv28 cv34 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_classlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok true rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call12, a2]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (((((if pyIs (rt23) (call22) (arg1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (call12) "__name__" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.str ctx (a25) (rt24) = .ok (.str cv26) rt27) →
    (∀ ctx, om.str ctx (a2) (rt27) = .ok (.str cv28) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "classname" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [arg1, arg2]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.str ctx (call32) (rt33) = .ok (.str cv34) rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.str (String.join (([Val.str "<a href=\"", Val.str cv26, Val.str ".html#", Val.str cv28, Val.str "\">", Val.str cv34, Val.str "</a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g20 call22 g24 arg2 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_classlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok true rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call12, a2]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (((((if pyIs (rt23) (call22) (arg1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "classname" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg1, arg2]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLDoc_classlink_wp : w17am_Lib_pydoc_py_HTMLDoc_classlink_spec := by
  unfold w17am_Lib_pydoc_py_HTMLDoc_classlink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLDoc_parentlink_code : Code :=
{
  name := "parentlink"
  qualname := "HTMLDoc.parentlink"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Make a link for the enclosing class or module.", .str ".", .str ".html#", .str "#%s", .str "%s.html", .str "<a href=\"", .str "\">", .str "</a>"]
  names := #["__name__", "sys", "modules", "get", "__module__", "hasattr", "getattr", "__qualname__", "rpartition", "parentname"]
  localsplusnames := #["self", "object", "modname", "link", "name", "module"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 84 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 84 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 150 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 84 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 135 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 82 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 46 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 36 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLDoc_parentlink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_parentlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g24 arg2 call26 : Val) (cv22 cv28 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_parentlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (∀ ctx, om.isTrue ctx (.none) (rt19) = .ok true rt21) →
    (∀ ctx, om.str ctx (.none) (rt21) = .ok (.str cv22) rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "parentname" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg1, arg2]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.str ctx (call26) (rt27) = .ok (.str cv28) rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.str (String.join (([Val.str "<a href=\"", Val.str cv22, Val.str "\">", Val.str cv28, Val.str "</a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt25 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g22 arg2 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_parentlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (∀ ctx, om.isTrue ctx (.none) (rt19) = .ok false rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "parentname" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [arg1, arg2]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt33 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g20 call22 g28 arg2 call30 : Val) (cv26 cv32 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_parentlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok true rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call12, a2]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (((((if pyIs (rt23) (call22) (arg1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.isTrue ctx (.none) (rt23) = .ok true rt25) →
    (∀ ctx, om.str ctx (.none) (rt25) = .ok (.str cv26) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "parentname" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1, arg2]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.str ctx (call30) (rt31) = .ok (.str cv32) rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.str (String.join (([Val.str "<a href=\"", Val.str cv26, Val.str "\">", Val.str cv32, Val.str "</a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 : Rt) (arg1 a2 g3 a6 m8 self9 a11 call12 g14 call16 g20 call22 g26 arg2 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_parentlink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "__module__" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (5 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "hasattr" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [call12, a2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok true rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call12, a2]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (((((if pyIs (rt23) (call22) (arg1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.isTrue ctx (.none) (rt23) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "parentname" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [arg1, arg2]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLDoc_parentlink_wp : w17am_Lib_pydoc_py_HTMLDoc_parentlink_spec := by
  unfold w17am_Lib_pydoc_py_HTMLDoc_parentlink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLDoc_filelink_code : Code :=
{
  name := "filelink"
  qualname := "HTMLDoc.filelink"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Make a link to source file.", .str "<a href=\"file:", .str "\">", .str "</a>"]
  names := #[]
  localsplusnames := #["self", "url", "path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLDoc_filelink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_filelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.str ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (arg1 arg2 : Val) (cv1 cv3 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_filelink_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.str ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (.str cv1) rt2) →
    (∀ ctx, om.str ctx (arg2) (rt2) = .ok (.str cv3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.str (String.join (([Val.str "<a href=\"file:", Val.str cv1, Val.str "\">", Val.str cv3, Val.str "</a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLDoc_filelink_wp : w17am_Lib_pydoc_py_HTMLDoc_filelink_spec := by
  unfold w17am_Lib_pydoc_py_HTMLDoc_filelink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_HTMLDoc_docdata_code : Code :=
{
  name := "docdata"
  qualname := "HTMLDoc.docdata"
  flags := 201326599
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Produce html documentation for a data descriptor.", .str "<dl><dt><strong>%s</strong></dt>\n", .str "<dd><span class=\"code\">%s</span></dd>\n", .str "</dl>\n"]
  names := #["append", "markup", "getdoc", "preformat", "join"]
  localsplusnames := #["self", "object", "name", "mod", "cl", "ignored", "results", "push", "doc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_HTMLDoc_docdata_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_docdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt27 rt28 rt32 : Rt) (a2 arg2 res5 call7 arg0 m10 self11 g12 arg1 call14 a17 call18 res22 call24 call26 m29 self30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_docdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (7 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt1) = .ok true rt4) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<dl><dt><strong>%s</strong></dt>\n") (arg2) (rt4) = .ok res5 rt6) →
    (methodParts (a2) (rt6) = .ok none (rt6)) →
    (isFunction (a2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [res5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "markup" (rt8) = .ok (m10, self11) rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "getdoc" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg1]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "preformat" (rt15) = .ok a17 rt16) →
    (methodParts (m10) (rt16) = .ok none (rt16)) →
    (isFunction (m10) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [call14, a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<dd><span class=\"code\">%s</span></dd>\n") (call18) (rt21) = .ok res22 rt23) →
    (methodParts (a2) (rt23) = .ok none (rt23)) →
    (isFunction (a2) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (a2) (rt25) = .ok none (rt25)) →
    (isFunction (a2) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [.str "</dl>\n"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt19 rt21 rt23 rt24 rt28 : Rt) (a2 arg2 res5 call7 arg0 m10 self11 g12 arg1 call14 a17 call18 call22 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_docdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (7 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt1) = .ok true rt4) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<dl><dt><strong>%s</strong></dt>\n") (arg2) (rt4) = .ok res5 rt6) →
    (methodParts (a2) (rt6) = .ok none (rt6)) →
    (isFunction (a2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [res5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "markup" (rt8) = .ok (m10, self11) rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "getdoc" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg1]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "preformat" (rt15) = .ok a17 rt16) →
    (methodParts (m10) (rt16) = .ok none (rt16)) →
    (isFunction (m10) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [call14, a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok false rt21) →
    (methodParts (a2) (rt21) = .ok none (rt21)) →
    (isFunction (a2) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [.str "</dl>\n"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt11 rt12 rt15 rt17 rt19 rt21 rt23 rt24 rt28 : Rt) (a2 arg2 arg0 m6 self7 g8 arg1 call10 a13 call14 res18 call20 call22 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_docdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (7 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "markup" (rt4) = .ok (m6, self7) rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "getdoc" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg1]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "preformat" (rt11) = .ok a13 rt12) →
    (methodParts (m6) (rt12) = .ok none (rt12)) →
    (isFunction (m6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call10, a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<dd><span class=\"code\">%s</span></dd>\n") (call14) (rt17) = .ok res18 rt19) →
    (methodParts (a2) (rt19) = .ok none (rt19)) →
    (isFunction (a2) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [res18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (a2) (rt21) = .ok none (rt21)) →
    (isFunction (a2) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [.str "</dl>\n"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt11 rt12 rt15 rt17 rt19 rt20 rt24 : Rt) (a2 arg2 arg0 m6 self7 g8 arg1 call10 a13 call14 call18 m21 self22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_HTMLDoc_docdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (7 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "markup" (rt4) = .ok (m6, self7) rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "getdoc" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg1]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "preformat" (rt11) = .ok a13 rt12) →
    (methodParts (m6) (rt12) = .ok none (rt12)) →
    (isFunction (m6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call10, a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (8 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    (methodParts (a2) (rt17) = .ok none (rt17)) →
    (isFunction (a2) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [.str "</dl>\n"]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_HTMLDoc_docdata_wp : w17am_Lib_pydoc_py_HTMLDoc_docdata_spec := by
  unfold w17am_Lib_pydoc_py_HTMLDoc_docdata_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_TextRepr_repr1_code : Code :=
{
  name := "repr1"
  qualname := "TextRepr.repr1"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "__name__", .str "repr_", .str "_"]
  names := #["hasattr", "type", "join", "__name__", "split", "getattr", "cram", "stripid", "repr", "maxother"]
  localsplusnames := #["self", "x", "level", "methodname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_TextRepr_repr1_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_TextRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt24 : Rt) (g1 g3 arg1 call5 call7 g11 g13 g15 call17 call19 arg0 a22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_TextRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "cram" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "stripid" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "repr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg1]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "maxother" (rt20) = .ok a22 rt21) →
    (methodParts (g11) (rt21) = .ok none (rt21)) →
    (isFunction (g11) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call19, a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 : Rt) (g1 g3 arg1 call5 call7 m12 self13 g14 call16 a19 m21 self22 call23 call25 res27 g29 arg0 call31 g35 call37 arg2 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_TextRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.str "_") "join" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call16) "__name__" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "split" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m12) (rt24) = .ok none (rt24)) →
    (isFunction (m12) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "repr_") (call25) (rt26) = .ok res27 rt28) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg0, res27]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "getattr" r = .ok g35 { r with rt := rt36 }) →
    (methodParts (g35) (rt36) = .ok none (rt36)) →
    (isFunction (g35) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [arg0, res27]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (call37) (rt38) = .ok none (rt38)) →
    (isFunction (call37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (call37) (withSelf (.null) [arg1, arg2]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt45 rt48 : Rt) (g1 g3 arg1 call5 call7 m12 self13 g14 call16 a19 m21 self22 call23 call25 res27 g29 arg0 call31 g35 g37 g39 call41 call43 a46 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_TextRepr_repr1_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call5, .str "__name__"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.str "_") "join" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call16) "__name__" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "split" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m12) (rt24) = .ok none (rt24)) →
    (isFunction (m12) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "repr_") (call25) (rt26) = .ok res27 rt28) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "hasattr" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [arg0, res27]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "cram" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "stripid" r = .ok g37 { r with rt := rt38 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "repr" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) [arg1]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (g37) (rt42) = .ok none (rt42)) →
    (isFunction (g37) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "maxother" (rt44) = .ok a46 rt45) →
    (methodParts (g35) (rt45) = .ok none (rt45)) →
    (isFunction (g35) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [call43, a46]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call47) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_TextRepr_repr1_wp : w17am_Lib_pydoc_py_TextRepr_repr1_spec := by
  unfold w17am_Lib_pydoc_py_TextRepr_repr1_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17am_Lib_pydoc_py_resolve_code : Code :=
{
  name := "resolve"
  qualname := "resolve"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Given an object or a path to an object, get the object and its name.", .str "No Python documentation found for %r.\nUse help() to get the interactive help utility.\nUse help(str) for help on the str class.", .str "__name__"]
  names := #["isinstance", "str", "locate", "ImportError", "getattr"]
  localsplusnames := #["thing", "forceload", "object", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17am_Lib_pydoc_py_resolve_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_resolve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg0 g3 call5 g9 arg1 call11 g13 res15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_resolve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "locate" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (call11 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "ImportError" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.binaryOp ctx 6 (.str "No Python documentation found for %r.\nUse help() to get the interactive help utility.\nUse help(str) for help on the str class.") (arg0) (rt14) = .ok res15 rt16) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [res15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 56 } (ev19) (rt20))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 g3 call5 g9 arg1 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_resolve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "locate" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (call11 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([call11, arg0] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call11, arg0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg0 g3 call5 g9 call11 g13 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_resolve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "__name__", .none]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "str" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call11, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.ref (rt20).heap.size) { { rt20 with heap := (rt20).heap.push (.tuple ([arg0, call11] : List Val).toArray) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.tuple ([arg0, call11] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg0 g3 call5 g9 call11 g13 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17am_Lib_pydoc_py_resolve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "__name__", .none]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "str" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call11, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.ref (rt20).heap.size) { { rt20 with heap := (rt20).heap.push (.tuple ([arg0, .none] : List Val).toArray) } with pyRecursionRemaining := ({ rt20 with heap := (rt20).heap.push (.tuple ([arg0, .none] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17am_Lib_pydoc_py_resolve_wp : w17am_Lib_pydoc_py_resolve_spec := by
  unfold w17am_Lib_pydoc_py_resolve_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17am-Lib-profiling-sampling-stack-collector-py-StackTraceCollector---init--"
    pyFile := "Lib/profiling/sampling/stack_collector.py"
    pyFns := ["StackTraceCollector.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/profiling/sampling/stack_collector.py:StackTraceCollector.__init__"
    status := .proven
    prop := ``w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___spec
    thm := some ``w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector___init___wp },
  { id := "bytecode-wp-w17am-Lib-profiling-sampling-stack-collector-py-StackTraceCollector-collect"
    pyFile := "Lib/profiling/sampling/stack_collector.py"
    pyFns := ["StackTraceCollector.collect"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 5 paths, sha256=142ffe55d8c8d653)."
    source := "Lib/profiling/sampling/stack_collector.py:StackTraceCollector.collect"
    status := .proven
    prop := ``w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_spec
    thm := some ``w17am_Lib_profiling_sampling_stack_collector_py_StackTraceCollector_collect_wp },
  { id := "bytecode-wp-w17am-Lib-profiling-sampling-stack-collector-py-FlamegraphCollector-set-stats"
    pyFile := "Lib/profiling/sampling/stack_collector.py"
    pyFns := ["FlamegraphCollector.set_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=d19150d13b6fb545)."
    source := "Lib/profiling/sampling/stack_collector.py:FlamegraphCollector.set_stats"
    status := .proven
    prop := ``w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_spec
    thm := some ``w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_stats_wp },
  { id := "bytecode-wp-w17am-Lib-profiling-sampling-stack-collector-py-FlamegraphCollector-set-replay-stats"
    pyFile := "Lib/profiling/sampling/stack_collector.py"
    pyFns := ["FlamegraphCollector.set_replay_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 4 paths, sha256=cd3c097748097b4b)."
    source := "Lib/profiling/sampling/stack_collector.py:FlamegraphCollector.set_replay_stats"
    status := .proven
    prop := ``w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_spec
    thm := some ``w17am_Lib_profiling_sampling_stack_collector_py_FlamegraphCollector_set_replay_stats_wp },
  { id := "bytecode-wp-w17am-Lib-profiling-sampling-stack-collector-py-DiffFlamegraphCollector--convert-to-flamegraph-format"
    pyFile := "Lib/profiling/sampling/stack_collector.py"
    pyFns := ["DiffFlamegraphCollector._convert_to_flamegraph_format"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 1 paths, sha256=e944aeb1f9647fc8)."
    source := "Lib/profiling/sampling/stack_collector.py:DiffFlamegraphCollector._convert_to_flamegraph_format"
    status := .proven
    prop := ``w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_spec
    thm := some ``w17am_Lib_profiling_sampling_stack_collector_py_DiffFlamegraphCollector__convert_to_flamegraph_format_wp },
  { id := "bytecode-wp-w17am-Lib-profiling-tracing---init---py-label"
    pyFile := "Lib/profiling/tracing/__init__.py"
    pyFns := ["label"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=edb63adc4252a2a9)."
    source := "Lib/profiling/tracing/__init__.py:label"
    status := .proven
    prop := ``w17am_Lib_profiling_tracing___init___py_label_spec
    thm := some ``w17am_Lib_profiling_tracing___init___py_label_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-Stats---init--"
    pyFile := "Lib/pstats.py"
    pyFns := ["Stats.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 5 paths, sha256=4814e13435e9bc0e)."
    source := "Lib/pstats.py:Stats.__init__"
    status := .proven
    prop := ``w17am_Lib_pstats_py_Stats___init___spec
    thm := some ``w17am_Lib_pstats_py_Stats___init___wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-Stats-get-top-level-stats"
    pyFile := "Lib/pstats.py"
    pyFns := ["Stats.get_top_level_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=0846a401d9831a92)."
    source := "Lib/pstats.py:Stats.get_top_level_stats"
    status := .proven
    prop := ``w17am_Lib_pstats_py_Stats_get_top_level_stats_spec
    thm := some ``w17am_Lib_pstats_py_Stats_get_top_level_stats_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-Stats-sort-stats"
    pyFile := "Lib/pstats.py"
    pyFns := ["Stats.sort_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (13/16 non-trivial mutants killed, 2 paths, sha256=10d44878bcf3d169)."
    source := "Lib/pstats.py:Stats.sort_stats"
    status := .proven
    prop := ``w17am_Lib_pstats_py_Stats_sort_stats_spec
    thm := some ``w17am_Lib_pstats_py_Stats_sort_stats_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-Stats-get-stats-profile"
    pyFile := "Lib/pstats.py"
    pyFns := ["Stats.get_stats_profile"]
    statement := "Certified bytecode WP with E37 blind external spec (13/14 non-trivial mutants killed, 5 paths, sha256=4baeb50c371ef35c)."
    source := "Lib/pstats.py:Stats.get_stats_profile"
    status := .proven
    prop := ``w17am_Lib_pstats_py_Stats_get_stats_profile_spec
    thm := some ``w17am_Lib_pstats_py_Stats_get_stats_profile_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-Stats-print-callees"
    pyFile := "Lib/pstats.py"
    pyFns := ["Stats.print_callees"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 5 paths, sha256=0e0d348775b7539f)."
    source := "Lib/pstats.py:Stats.print_callees"
    status := .proven
    prop := ``w17am_Lib_pstats_py_Stats_print_callees_spec
    thm := some ``w17am_Lib_pstats_py_Stats_print_callees_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-TupleComp-compare"
    pyFile := "Lib/pstats.py"
    pyFns := ["TupleComp.compare"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=15ba8bb74d961290)."
    source := "Lib/pstats.py:TupleComp.compare"
    status := .proven
    prop := ``w17am_Lib_pstats_py_TupleComp_compare_spec
    thm := some ``w17am_Lib_pstats_py_TupleComp_compare_wp },
  { id := "bytecode-wp-w17am-Lib-pstats-py-count-calls"
    pyFile := "Lib/pstats.py"
    pyFns := ["count_calls"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=5241d0c8f68a392b)."
    source := "Lib/pstats.py:count_calls"
    status := .proven
    prop := ``w17am_Lib_pstats_py_count_calls_spec
    thm := some ``w17am_Lib_pstats_py_count_calls_wp },
  { id := "bytecode-wp-w17am-Lib-pty-py--open-terminal"
    pyFile := "Lib/pty.py"
    pyFns := ["_open_terminal"]
    statement := "Certified bytecode WP with E37 blind external spec (10/10 non-trivial mutants killed, 4 paths, sha256=d2c8ab0d47e81304)."
    source := "Lib/pty.py:_open_terminal"
    status := .proven
    prop := ``w17am_Lib_pty_py__open_terminal_spec
    thm := some ``w17am_Lib_pty_py__open_terminal_wp },
  { id := "bytecode-wp-w17am-Lib-pty-py-fork"
    pyFile := "Lib/pty.py"
    pyFns := ["fork"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 1 paths, sha256=413e2468cec75724)."
    source := "Lib/pty.py:fork"
    status := .proven
    prop := ``w17am_Lib_pty_py_fork_spec
    thm := some ``w17am_Lib_pty_py_fork_wp },
  { id := "bytecode-wp-w17am-Lib-pty-py--copy"
    pyFile := "Lib/pty.py"
    pyFns := ["_copy"]
    statement := "Certified bytecode WP with E37 blind external spec (15/16 non-trivial mutants killed, 2 paths, sha256=44a097a971132f68)."
    source := "Lib/pty.py:_copy"
    status := .proven
    prop := ``w17am_Lib_pty_py__copy_spec
    thm := some ``w17am_Lib_pty_py__copy_wp },
  { id := "bytecode-wp-w17am-Lib-py-compile-py-compile"
    pyFile := "Lib/py_compile.py"
    pyFns := ["compile"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 7 paths, sha256=c81f431087d80890)."
    source := "Lib/py_compile.py:compile"
    status := .proven
    prop := ``w17am_Lib_py_compile_py_compile_spec
    thm := some ``w17am_Lib_py_compile_py_compile_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-replace"
    pyFile := "Lib/pydoc.py"
    pyFns := ["replace"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=3dbfd42d105df9b4)."
    source := "Lib/pydoc.py:replace"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_replace_spec
    thm := some ``w17am_Lib_pydoc_py_replace_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py--split-list"
    pyFile := "Lib/pydoc.py"
    pyFns := ["_split_list"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=86a3ce780705a44d)."
    source := "Lib/pydoc.py:_split_list"
    status := .proven
    prop := ``w17am_Lib_pydoc_py__split_list_spec
    thm := some ``w17am_Lib_pydoc_py__split_list_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-ispackage"
    pyFile := "Lib/pydoc.py"
    pyFns := ["ispackage"]
    statement := "Certified bytecode WP with E37 blind external spec (7/10 non-trivial mutants killed, 5 paths, sha256=92e070eaf0928b5b)."
    source := "Lib/pydoc.py:ispackage"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_ispackage_spec
    thm := some ``w17am_Lib_pydoc_py_ispackage_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-ErrorDuringImport---init--"
    pyFile := "Lib/pydoc.py"
    pyFns := ["ErrorDuringImport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 4 paths, sha256=d2e24ab8b9648a5d)."
    source := "Lib/pydoc.py:ErrorDuringImport.__init__"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_ErrorDuringImport___init___spec
    thm := some ``w17am_Lib_pydoc_py_ErrorDuringImport___init___wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-Doc--get-version"
    pyFile := "Lib/pydoc.py"
    pyFns := ["Doc._get_version"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 5 paths, sha256=3904bacc159988db)."
    source := "Lib/pydoc.py:Doc._get_version"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_Doc__get_version_spec
    thm := some ``w17am_Lib_pydoc_py_Doc__get_version_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLRepr-repr1"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLRepr.repr1"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 4 paths, sha256=d5d3afc0228a114b)."
    source := "Lib/pydoc.py:HTMLRepr.repr1"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLRepr_repr1_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLRepr_repr1_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLDoc-namelink"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLDoc.namelink"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=067f333dca98d927)."
    source := "Lib/pydoc.py:HTMLDoc.namelink"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLDoc_namelink_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLDoc_namelink_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLDoc-classlink"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLDoc.classlink"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=0bbadd1958e060cd)."
    source := "Lib/pydoc.py:HTMLDoc.classlink"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLDoc_classlink_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLDoc_classlink_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLDoc-parentlink"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLDoc.parentlink"]
    statement := "Certified bytecode WP with E37 blind external spec (10/16 non-trivial mutants killed, 5 paths, sha256=a7c18f9bb6885d48)."
    source := "Lib/pydoc.py:HTMLDoc.parentlink"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLDoc_parentlink_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLDoc_parentlink_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLDoc-filelink"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLDoc.filelink"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=e5b5dd0242c16689)."
    source := "Lib/pydoc.py:HTMLDoc.filelink"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLDoc_filelink_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLDoc_filelink_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-HTMLDoc-docdata"
    pyFile := "Lib/pydoc.py"
    pyFns := ["HTMLDoc.docdata"]
    statement := "Certified bytecode WP with E37 blind external spec (6/8 non-trivial mutants killed, 5 paths, sha256=479b789a275b74c3)."
    source := "Lib/pydoc.py:HTMLDoc.docdata"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_HTMLDoc_docdata_spec
    thm := some ``w17am_Lib_pydoc_py_HTMLDoc_docdata_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-TextRepr-repr1"
    pyFile := "Lib/pydoc.py"
    pyFns := ["TextRepr.repr1"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 4 paths, sha256=c55ddf1a711a60db)."
    source := "Lib/pydoc.py:TextRepr.repr1"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_TextRepr_repr1_spec
    thm := some ``w17am_Lib_pydoc_py_TextRepr_repr1_wp },
  { id := "bytecode-wp-w17am-Lib-pydoc-py-resolve"
    pyFile := "Lib/pydoc.py"
    pyFns := ["resolve"]
    statement := "Certified bytecode WP with E37 blind external spec (6/8 non-trivial mutants killed, 5 paths, sha256=b21c91eb9191be01)."
    source := "Lib/pydoc.py:resolve"
    status := .proven
    prop := ``w17am_Lib_pydoc_py_resolve_spec
    thm := some ``w17am_Lib_pydoc_py_resolve_wp }
]

end PyLean.Bytecode.Wave17am
