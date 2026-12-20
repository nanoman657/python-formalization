import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17al): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17al

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___code : Code :=
{
  name := "__init__"
  qualname := "_HtmlRenderer.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Initialize renderer with file index.\n\nArgs:\n    file_index: Mapping from filenames to HTML file names\n"]
  names := #["file_index", "heatmap_bar_height"]
  localsplusnames := #["self", "file_index"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 16 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file_index" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file_index" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "heatmap_bar_height" (Val.int 16) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___wp : w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___spec := by
  unfold w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_code : Code :=
{
  name := "set_stats"
  qualname := "HeatmapCollector.set_stats"
  flags := 201326603
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 17
  consts := #[.str "Set profiling statistics to include in heatmap output.\n\nArgs:\n    sample_interval_usec: Sampling interval in microseconds\n    duration_sec: Total profiling duration in seconds\n    sample_rate: Effective sampling rate\n    error_rate: Optional error rate during profiling\n    missed_samples: Optional percentage of missed samples\n    **kwargs: Additional statistics to include\n", .str "sample_interval_usec", .str "duration_sec", .str "sample_rate", .str "error_rate", .str "missed_samples", .str "python_version", .str "python_implementation", .str "platform"]
  names := #["sys", "version", "platform", "python_implementation", "stats", "update"]
  localsplusnames := #["self", "sample_interval_usec", "duration_sec", "sample_rate", "error_rate", "missed_samples", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg2 arg3 arg4 arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt13 rt16 rt18 rt19 rt20 rt21 rt23 rt27 : Rt) (arg1 arg2 arg3 arg4 arg5 g1 a4 g5 a8 call9 g11 a14 call15 mp17 arg0 a22 m24 self25 arg6 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "version" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "platform" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "python_implementation" (rt6) = .ok a8 rt7) →
    (methodParts (a8) (rt7) = .ok none (rt7)) →
    (isFunction (a8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) []) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "platform" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "platform" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) []) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (mkDict (rt16) = .ok mp17 rt18) →
    (∀ e, (dictFromItems e ([(.str "sample_interval_usec"), (arg1), (.str "duration_sec"), (arg2), (.str "sample_rate"), (arg3), (.str "error_rate"), (arg4), (.str "missed_samples"), (arg5), (.str "python_version"), (a4), (.str "python_implementation"), (call9), (.str "platform"), (call15)]) (mp17) : RM Unit) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "stats" (mp17) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "stats" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "update" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [arg6]) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_wp : w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_spec := by
  unfold w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code : Code :=
{
  name := "_record_line_sample"
  qualname := "HeatmapCollector._record_line_sample"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Record a sample for a specific line."]
  names := #["line_samples", "file_samples", "line_self_samples", "file_self_samples", "function_definitions", "line_to_function"]
  localsplusnames := #["self", "filename", "lineno", "funcname", "is_leaf", "count_cumulative", "weight"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COPY, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COPY, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COPY, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COPY, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt21 rt24 rt26 rt27 rt28 rt31 rt33 rt35 rt36 rt38 rt40 rt41 rt43 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 a22 res23 res25 a29 res30 res32 res34 arg3 a42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 13 (res23) (arg6) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.setItem ctx (a22) (.ref (rt21).heap.size) (res25) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 26 (a29) (arg1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.binaryOp ctx 26 (res30) (arg2) (rt31) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 13 (res32) (arg6) (rt33) = .ok res34 rt35) →
    (∀ ctx, om.setItem ctx (res30) (arg2) (res34) (rt35) = .ok () rt36) →
    (∀ ctx, om.isTrue ctx (arg3) (rt36) = .ok false rt38) →
    (∀ ctx, om.isTrue ctx (arg3) (rt38) = .ok true rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.setItem ctx (a42) (.ref (rt41).heap.size) (arg3) ({ rt41 with heap := (rt41).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 74) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt21 rt24 rt26 rt27 rt28 rt31 rt33 rt35 rt36 rt38 rt40 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 a22 res23 res25 a29 res30 res32 res34 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 13 (res23) (arg6) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.setItem ctx (a22) (.ref (rt21).heap.size) (res25) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 26 (a29) (arg1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.binaryOp ctx 26 (res30) (arg2) (rt31) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 13 (res32) (arg6) (rt33) = .ok res34 rt35) →
    (∀ ctx, om.setItem ctx (res30) (arg2) (res34) (rt35) = .ok () rt36) →
    (∀ ctx, om.isTrue ctx (arg3) (rt36) = .ok false rt38) →
    (∀ ctx, om.isTrue ctx (arg3) (rt38) = .ok false rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 68) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt22 rt24 rt25 rt27 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 arg3 a26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok false rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok false rt22) →
    (∀ ctx, om.isTrue ctx (arg3) (rt22) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.setItem ctx (a26) (.ref (rt25).heap.size) (arg3) ({ rt25 with heap := (rt25).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt22 rt24 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok false rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok false rt22) →
    (∀ ctx, om.isTrue ctx (arg3) (rt22) = .ok false rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt11 rt12 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 : Rt) (arg5 arg4 arg0 a6 arg1 arg2 res7 arg6 res9 a13 res14 res16 res18 arg3 a26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (.ref (rt5).heap.size) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (res7) (arg6) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.setItem ctx (a6) (.ref (rt5).heap.size) (res9) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (res14) (arg2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (res16) (arg6) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (res18) (rt19) = .ok () rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok false rt22) →
    (∀ ctx, om.isTrue ctx (arg3) (rt22) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.setItem ctx (a26) (.ref (rt25).heap.size) (arg3) ({ rt25 with heap := (rt25).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt11 rt12 rt15 rt17 rt19 rt20 rt22 rt24 : Rt) (arg5 arg4 arg0 a6 arg1 arg2 res7 arg6 res9 a13 res14 res16 res18 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (.ref (rt5).heap.size) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (res7) (arg6) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.setItem ctx (a6) (.ref (rt5).heap.size) (res9) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (res14) (arg2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (res16) (arg6) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (res18) (rt19) = .ok () rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok false rt22) →
    (∀ ctx, om.isTrue ctx (arg3) (rt22) = .ok false rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt21 rt24 rt26 rt27 rt28 rt31 rt33 rt35 rt36 rt38 rt39 rt42 rt44 rt45 rt47 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 a22 res23 res25 a29 res30 res32 res34 arg3 a40 a46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 13 (res23) (arg6) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.setItem ctx (a22) (.ref (rt21).heap.size) (res25) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 26 (a29) (arg1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.binaryOp ctx 26 (res30) (arg2) (rt31) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 13 (res32) (arg6) (rt33) = .ok res34 rt35) →
    (∀ ctx, om.setItem ctx (res30) (arg2) (res34) (rt35) = .ok () rt36) →
    (∀ ctx, om.isTrue ctx (arg3) (rt36) = .ok true rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt38 with heap := (rt38).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a40 rt39) →
    (∀ ctx, om.contains ctx (a40) (.ref (rt38).heap.size) (rt39) = .ok true rt42) →
    (∀ ctx, om.isTrue ctx (arg3) (rt42) = .ok true rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.setItem ctx (a46) (.ref (rt45).heap.size) (arg3) ({ rt45 with heap := (rt45).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt47) →
    ∀ fuel : Nat, evalFrame P om (fuel + 81) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt21 rt24 rt26 rt27 rt28 rt31 rt33 rt35 rt36 rt38 rt39 rt42 rt44 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 a22 res23 res25 a29 res30 res32 res34 arg3 a40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 13 (res23) (arg6) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.setItem ctx (a22) (.ref (rt21).heap.size) (res25) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 26 (a29) (arg1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.binaryOp ctx 26 (res30) (arg2) (rt31) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 13 (res32) (arg6) (rt33) = .ok res34 rt35) →
    (∀ ctx, om.setItem ctx (res30) (arg2) (res34) (rt35) = .ok () rt36) →
    (∀ ctx, om.isTrue ctx (arg3) (rt36) = .ok true rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt38 with heap := (rt38).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a40 rt39) →
    (∀ ctx, om.contains ctx (a40) (.ref (rt38).heap.size) (rt39) = .ok true rt42) →
    (∀ ctx, om.isTrue ctx (arg3) (rt42) = .ok false rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 75) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt22 rt23 rt26 rt28 rt29 rt31 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 arg3 a24 a30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok false rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt22 with heap := (rt22).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a24 rt23) →
    (∀ ctx, om.contains ctx (a24) (.ref (rt22).heap.size) (rt23) = .ok true rt26) →
    (∀ ctx, om.isTrue ctx (arg3) (rt26) = .ok true rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.setItem ctx (a30) (.ref (rt29).heap.size) (arg3) ({ rt29 with heap := (rt29).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 55) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt10 rt13 rt15 rt17 rt18 rt20 rt22 rt23 rt26 rt28 : Rt) (arg5 arg0 a4 arg1 arg2 res5 arg6 res7 a11 res12 res14 res16 arg4 arg3 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "line_samples" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 13 (res5) (arg6) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (a4) (.ref (rt3).heap.size) (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_samples" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg1) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (res12) (arg2) (rt13) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 13 (res14) (arg6) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res12) (arg2) (res16) (rt17) = .ok () rt18) →
    (∀ ctx, om.isTrue ctx (arg4) (rt18) = .ok false rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt22 with heap := (rt22).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a24 rt23) →
    (∀ ctx, om.contains ctx (a24) (.ref (rt22).heap.size) (rt23) = .ok true rt26) →
    (∀ ctx, om.isTrue ctx (arg3) (rt26) = .ok false rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt11 rt12 rt15 rt17 rt19 rt20 rt22 rt23 rt26 rt28 rt29 rt31 : Rt) (arg5 arg4 arg0 a6 arg1 arg2 res7 arg6 res9 a13 res14 res16 res18 arg3 a24 a30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (.ref (rt5).heap.size) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (res7) (arg6) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.setItem ctx (a6) (.ref (rt5).heap.size) (res9) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (res14) (arg2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (res16) (arg6) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (res18) (rt19) = .ok () rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt22 with heap := (rt22).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a24 rt23) →
    (∀ ctx, om.contains ctx (a24) (.ref (rt22).heap.size) (rt23) = .ok true rt26) →
    (∀ ctx, om.isTrue ctx (arg3) (rt26) = .ok true rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.setItem ctx (a30) (.ref (rt29).heap.size) (arg3) ({ rt29 with heap := (rt29).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 55) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt11 rt12 rt15 rt17 rt19 rt20 rt22 rt23 rt26 rt28 : Rt) (arg5 arg4 arg0 a6 arg1 arg2 res7 arg6 res9 a13 res14 res16 res18 arg3 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "line_self_samples" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (.ref (rt5).heap.size) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (res7) (arg6) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.setItem ctx (a6) (.ref (rt5).heap.size) (res9) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "file_self_samples" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (res14) (arg2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (res16) (arg6) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (res18) (rt19) = .ok () rt20) →
    (∀ ctx, om.isTrue ctx (arg3) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt22 with heap := (rt22).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a24 rt23) →
    (∀ ctx, om.contains ctx (a24) (.ref (rt22).heap.size) (rt23) = .ok true rt26) →
    (∀ ctx, om.isTrue ctx (arg3) (rt26) = .ok false rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt12 rt13 rt15 : Rt) (arg5 arg4 arg3 arg1 arg0 a8 a14 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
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
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a8 rt7) →
    (∀ ctx, om.contains ctx (a8) (.ref (rt6).heap.size) (rt7) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg3) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "line_to_function" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setItem ctx (a14) (.ref (rt13).heap.size) (arg3) ({ rt13 with heap := (rt13).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok () rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt12 : Rt) (arg5 arg4 arg3 arg1 arg0 a8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg4) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "function_definitions" ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1, arg3] : List Val).toArray) }) = .ok a8 rt7) →
    (∀ ctx, om.contains ctx (a8) (.ref (rt6).heap.size) (rt7) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg3) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_wp : w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_spec := by
  unfold w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_code : Code :=
{
  name := "_record_bytecode_sample"
  qualname := "HeatmapCollector._record_bytecode_sample"
  flags := 201326595
  argcount := 8
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 10
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Record a sample for a specific bytecode instruction.\n\nArgs:\n    filename: Source filename\n    lineno: Line number\n    opcode: Opcode number being executed\n    end_lineno: End line number (may be -1 if not available)\n    col_offset: Column offset in UTF-8 bytes (may be -1 if not available)\n    end_col_offset: End column offset in UTF-8 bytes (may be -1 if not available)\n    weight: Number of samples this represents (for batched RLE)\n", .str "count", .str "locations"]
  names := #["line_opcodes", "set", "add"]
  localsplusnames := #["self", "filename", "lineno", "opcode", "end_lineno", "col_offset", "end_col_offset", "weight", "key", "loc_key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COPY, arg := 2 }, { op := .COPY, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg2 arg3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (8 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 rt12 rt14 rt16 rt17 : Rt) (arg1 arg2 arg3 arg0 a2 res3 a8 res9 res11 res13 arg7 res15 arg5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    f.fast[7]? = some arg7 →
    (8 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok res3 rt4) →
    (∀ ctx, om.contains ctx (res3) (arg3) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.binaryOp ctx 26 (a8) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok res9 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (res9) (arg3) (rt10) = .ok res11 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (res11) (.str "count") (rt12) = .ok res13 rt14) →
    (∀ ctx, om.binaryOp ctx 13 (res13) (arg7) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.setItem ctx (res11) (.str "count") (res15) (rt16) = .ok () rt17) →
    (arg5 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt17 rt18 rt19 rt22 rt24 rt26 rt28 rt29 : Rt) (arg1 arg2 arg3 arg0 a2 res3 g7 call9 mp11 a15 res16 a20 res21 res23 res25 arg7 res27 arg5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    f.fast[7]? = some arg7 →
    (8 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok res3 rt4) →
    (∀ ctx, om.contains ctx (res3) (arg3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "set" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e ([(.str "count"), (Val.int 0), (.str "locations"), (call9)]) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.binaryOp ctx 26 (a15) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt14) = .ok res16 rt17) →
    (∀ ctx, om.setItem ctx (res16) (arg3) (mp11) (rt17) = .ok () rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "line_opcodes" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.binaryOp ctx 26 (res21) (arg3) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 26 (res23) (.str "count") (rt24) = .ok res25 rt26) →
    (∀ ctx, om.binaryOp ctx 13 (res25) (arg7) (rt26) = .ok res27 rt28) →
    (∀ ctx, om.setItem ctx (res23) (.str "count") (res27) (rt28) = .ok () rt29) →
    (arg5 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_wp : w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_spec := by
  unfold w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_code (k_2 : Val) : Code :=
{
  name := "export"
  qualname := "JsonlCollector.export"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 17
  consts := #[.str "w", .str "utf-8", k_2, .str "type", .str "string_table", .str "v", .str "run_id", .str "strings", .str "frame_table", .str "frames", .str "agg", .str "kind", .str "frame", .str "scope", .str "final", .str "samples_total", .str "entries", .str "JSONL profile written to "]
  names := #["open", "_write_message", "_build_meta_record", "_write_chunked_records", "_SCHEMA_VERSION", "run_id", "_strings", "_frames", "_samples_total", "_iter_final_agg_entries", "_build_end_record", "print"]
  localsplusnames := #["self", "filename", "output"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 3 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 10 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 6 }, { op := .LOAD_CONST, arg := 16 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 32 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[152, 67, 41, 68, 25, 5, 196, 25, 11, 68, 41, 9]
}

def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "open" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt11 rt13 rt14 rt17 rt21 rt23 rt24 rt28 rt29 rt32 rt33 rt34 rt37 rt38 rt42 rt43 rt46 rt47 rt48 rt51 rt52 rt56 rt57 rt59 rt62 rt63 rt64 rt68 rt70 rt71 rt74 rt78 rt80 rt82 rt84 rt86 rt88 : Rt) (k_2 g1 arg1 callkw4 sm6 sself7 sm9 sself10 call12 arg0 m15 self16 m18 self19 call20 call22 m25 self26 g27 a30 mp31 a35 call36 m39 self40 g41 a44 mp45 a49 call50 m53 self54 g55 a58 a60 mp61 m65 self66 call67 call69 m72 self73 m75 self76 call77 call79 call81 g83 fmt85 call87 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "open" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_2) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "w", .str "utf-8"]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (callkw4) (specialName 1) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (∀ ctx, om.lookupSpecial ctx (callkw4) (specialName 0) (rt8) = .ok (some (sm9, sself10)) rt11) →
    (methodParts (sm9) (rt11) = .ok none (rt11)) →
    (isFunction (sm9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sm9) (withSelf (sself10) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_message" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "_build_meta_record" (rt14) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (m15) (rt21) = .ok none (rt21)) →
    (isFunction (m15) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call12, call20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_chunked_records" (rt23) = .ok (m25, self26) rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_SCHEMA_VERSION" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt28) = .ok a30 rt29) →
    (mkDict (rt29) = .ok mp31 rt32) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "string_table"), (.str "v"), (g27), (.str "run_id"), (a30)]) (mp31) : RM Unit) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_strings" (rt33) = .ok a35 rt34) →
    (methodParts (m25) (rt34) = .ok none (rt34)) →
    (isFunction (m25) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [call12, mp31, .str "strings", a35]) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_chunked_records" (rt37) = .ok (m39, self40) rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_SCHEMA_VERSION" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt42) = .ok a44 rt43) →
    (mkDict (rt43) = .ok mp45 rt46) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "frame_table"), (.str "v"), (g41), (.str "run_id"), (a44)]) (mp45) : RM Unit) (rt46) = .ok () rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "_frames" (rt47) = .ok a49 rt48) →
    (methodParts (m39) (rt48) = .ok none (rt48)) →
    (isFunction (m39) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [call12, mp45, .str "frames", a49]) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_chunked_records" (rt51) = .ok (m53, self54) rt52) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "_SCHEMA_VERSION" r = .ok g55 { r with rt := rt56 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getAttr ctx (arg0) "_samples_total" (rt57) = .ok a60 rt59) →
    (mkDict (rt59) = .ok mp61 rt62) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "agg"), (.str "v"), (g55), (.str "run_id"), (a58), (.str "kind"), (.str "frame"), (.str "scope"), (.str "final"), (.str "samples_total"), (a60)]) (mp61) : RM Unit) (rt62) = .ok () rt63) →
    (∀ ctx, om.getMethod ctx (arg0) "_iter_final_agg_entries" (rt63) = .ok (m65, self66) rt64) →
    (methodParts (m65) (rt64) = .ok none (rt64)) →
    (isFunction (m65) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m65) (withSelf (self66) []) [] (rt64) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    (methodParts (m53) (rt68) = .ok none (rt68)) →
    (isFunction (m53) (rt68) = .ok false (rt68)) →
    (∀ ctx, om.call ctx (m53) (withSelf (self54) [call12, mp61, .str "entries", call67]) [] (rt68) = .ok call69 rt70) →
    (rt70.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_message" (rt70) = .ok (m72, self73) rt71) →
    (∀ ctx, om.getMethod ctx (arg0) "_build_end_record" (rt71) = .ok (m75, self76) rt74) →
    (methodParts (m75) (rt74) = .ok none (rt74)) →
    (isFunction (m75) (rt74) = .ok false (rt74)) →
    (∀ ctx, om.call ctx (m75) (withSelf (self76) []) [] (rt74) = .ok call77 rt78) →
    (rt78.pendingExc = .null) →
    (methodParts (m72) (rt78) = .ok none (rt78)) →
    (isFunction (m72) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (m72) (withSelf (self73) [call12, call77]) [] (rt78) = .ok call79 rt80) →
    (rt80.pendingExc = .null) →
    (methodParts (sm6) (rt80) = .ok none (rt80)) →
    (isFunction (sm6) (rt80) = .ok false (rt80)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) [.none, .none, .none]) [] (rt80) = .ok call81 rt82) →
    (rt82.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt82 → loadGlobal e "print" r = .ok g83 { r with rt := rt84 }) →
    (∀ sv, (arg1) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt84) = .ok fmt85 rt86) →
    (methodParts (g83) (rt86) = .ok none (rt86)) →
    (isFunction (g83) (rt86) = .ok false (rt86)) →
    (∀ ctx, om.call ctx (g83) (withSelf (.null) [.str (String.join (([Val.str "JSONL profile written to ", fmt85] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt86) = .ok call87 rt88) →
    (rt88.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 99) f none rt = .ok (.bool true) { rt88 with pyRecursionRemaining := (rt88).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_wp : w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_spec := by
  unfold w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_code : Code :=
{
  name := "_build_meta_record"
  qualname := "JsonlCollector._build_meta_record"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "type", .str "meta", .str "v", .str "run_id", .str "sample_interval_usec", .str "mode"]
  names := #["_SCHEMA_VERSION", "run_id", "sample_interval_usec", "_mode", "PROFILING_MODE_NAMES", "get", "str"]
  localsplusnames := #["self", "record"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SCHEMA_VERSION" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt9 rt10 : Rt) (g1 arg0 a4 a6 mp7 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SCHEMA_VERSION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "sample_interval_usec" (rt3) = .ok a6 rt5) →
    (mkDict (rt5) = .ok mp7 rt8) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "meta"), (.str "v"), (g1), (.str "run_id"), (a4), (.str "sample_interval_usec"), (a6)]) (mp7) : RM Unit) (rt8) = .ok () rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" (rt9) = .ok a11 rt10) →
    (a11 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (mp7) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt9 rt10 rt13 rt14 rt16 rt19 rt20 rt23 rt25 rt26 : Rt) (g1 arg0 a4 a6 mp7 a11 g12 a15 a17 g18 a21 call22 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SCHEMA_VERSION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "sample_interval_usec" (rt3) = .ok a6 rt5) →
    (mkDict (rt5) = .ok mp7 rt8) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "meta"), (.str "v"), (g1), (.str "run_id"), (a4), (.str "sample_interval_usec"), (a6)]) (mp7) : RM Unit) (rt8) = .ok () rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" (rt9) = .ok a11 rt10) →
    (a11 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "PROFILING_MODE_NAMES" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (g12) "get" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" (rt14) = .ok a17 rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" (rt19) = .ok a21 rt20) →
    (methodParts (g18) (rt20) = .ok none (rt20)) →
    (isFunction (g18) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [a21]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (methodParts (a15) (rt23) = .ok none (rt23)) →
    (isFunction (a15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a15) (withSelf (.null) [a17, call22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (mp7) (.str "mode") (call24) (rt25) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (mp7) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_wp : w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_spec := by
  unfold w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_code : Code :=
{
  name := "_build_end_record"
  qualname := "JsonlCollector._build_end_record"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "type", .str "end", .str "v", .str "run_id", .str "samples_total"]
  names := #["_SCHEMA_VERSION", "run_id", "_samples_total"]
  localsplusnames := #["self", "record"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SCHEMA_VERSION" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt9 : Rt) (g1 arg0 a4 a6 mp7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_SCHEMA_VERSION" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "run_id" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_samples_total" (rt3) = .ok a6 rt5) →
    (mkDict (rt5) = .ok mp7 rt8) →
    (∀ e, (dictFromItems e ([(.str "type"), (.str "end"), (.str "v"), (g1), (.str "run_id"), (a4), (.str "samples_total"), (a6)]) (mp7) : RM Unit) (rt8) = .ok () rt9) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (mp7) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_wp : w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_spec := by
  unfold w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_code : Code :=
{
  name := "_intern_string"
  qualname := "JsonlCollector._intern_string"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "str_id", .str "value"]
  names := #["str", "_string_to_id", "get", "len", "_strings", "append"]
  localsplusnames := #["self", "value", "string_id"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_MAP, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "str" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt18 rt20 rt21 rt23 rt27 rt28 rt30 : Rt) (g1 arg1 call3 arg0 a6 m8 self9 call10 g12 a15 call16 a19 a22 m24 self25 mp26 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "str" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_string_to_id" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [call3]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (call10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "len" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_strings" (rt13) = .ok a15 rt14) →
    (methodParts (g12) (rt14) = .ok none (rt14)) →
    (isFunction (g12) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [a15]) [] (rt14) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_string_to_id" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.setItem ctx (a19) (call3) (call16) (rt18) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_strings" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (mkDict (rt23) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e ([(.str "str_id"), (call16), (.str "value"), (call3)]) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (methodParts (m24) (rt28) = .ok none (rt28)) →
    (isFunction (m24) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [mp26]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call16) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 : Rt) (g1 arg1 call3 arg0 a6 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "str" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_string_to_id" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [call3]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (call10 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_wp : w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_spec := by
  unfold w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_code : Code :=
{
  name := "as_status_dict"
  qualname := "ThreadData.as_status_dict"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "Return status counts as a dict for compatibility.", .str "has_gil", .str "on_cpu", .str "gil_requested", .str "unknown", .str "has_exception", .str "total"]
  names := #["has_gil", "on_cpu", "gil_requested", "unknown", "has_exception", "total"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "has_gil" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt14 rt15 : Rt) (arg0 a2 a4 a6 a8 a10 a12 mp13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "has_gil" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "on_cpu" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "gil_requested" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "unknown" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "has_exception" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "total" (rt9) = .ok a12 rt11) →
    (mkDict (rt11) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e ([(.str "has_gil"), (a2), (.str "on_cpu"), (a4), (.str "gil_requested"), (a6), (.str "unknown"), (a8), (.str "has_exception"), (a10), (.str "total"), (a12)]) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (mp13) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_code (k_1 : Val) : Code :=
{
  name := "_get_or_create_thread_data"
  qualname := "LiveStatsCollector._get_or_create_thread_data"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Get or create ThreadData for a thread ID.", k_1]
  names := #["per_thread_data", "ThreadData"]
  localsplusnames := #["self", "thread_id"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (k_1 arg1 arg0 a2 a6 res7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (arg1) (rt5) = .ok res7 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (res7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt12 rt13 rt16 : Rt) (k_1 arg1 arg0 a2 g5 callkw8 a11 a14 res15 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "ThreadData" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_1) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setItem ctx (a11) (arg1) (callkw8) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.binaryOp ctx 26 (a14) (arg1) (rt13) = .ok res15 rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (res15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_code (k_1 : Val) : Code :=
{
  name := "_initialize_widgets"
  qualname := "LiveStatsCollector._initialize_widgets"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Initialize widgets with display and colors.", k_1]
  names := #["header_widget", "_trend_tracker", "TrendTracker", "HeaderWidget", "display", "TableWidget", "table_widget", "FooterWidget", "footer_widget", "HelpWidget", "help_widget", "OpcodePanel", "opcode_panel"]
  localsplusnames := #["self", "colors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 170 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 rt12 rt13 rt16 rt17 rt19 rt20 rt23 rt24 rt26 rt27 rt30 rt31 rt33 rt34 rt37 rt38 rt40 rt41 rt44 rt45 : Rt) (k_1 arg0 a2 a4 g5 arg1 callkw8 g11 a14 call15 g18 a21 call22 g25 a28 call29 g32 a35 call36 g39 a42 call43 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_trend_tracker" (rt1) = .ok a4 rt3) →
    (a4 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "TrendTracker" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_1) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, .bool true]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_trend_tracker" (callkw8) (rt9) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "HeaderWidget" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt12) = .ok a14 rt13) →
    (methodParts (g11) (rt13) = .ok none (rt13)) →
    (isFunction (g11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14, arg1, arg0]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "header_widget" (call15) (rt16) = .ok () rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "TableWidget" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt19) = .ok a21 rt20) →
    (methodParts (g18) (rt20) = .ok none (rt20)) →
    (isFunction (g18) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [a21, arg1, arg0]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "table_widget" (call22) (rt23) = .ok () rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "FooterWidget" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt26) = .ok a28 rt27) →
    (methodParts (g25) (rt27) = .ok none (rt27)) →
    (isFunction (g25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [a28, arg1, arg0]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "footer_widget" (call29) (rt30) = .ok () rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "HelpWidget" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt33) = .ok a35 rt34) →
    (methodParts (g32) (rt34) = .ok none (rt34)) →
    (isFunction (g32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [a35, arg1]) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "help_widget" (call36) (rt37) = .ok () rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "OpcodePanel" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt40) = .ok a42 rt41) →
    (methodParts (g39) (rt41) = .ok none (rt41)) →
    (isFunction (g39) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) [a42, arg1, arg0]) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "opcode_panel" (call43) (rt44) = .ok () rt45) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt13 rt14 rt17 rt18 rt20 rt21 rt24 rt25 rt27 rt28 rt31 rt32 rt34 rt35 rt38 rt39 : Rt) (k_1 arg0 a2 a4 g5 a8 arg1 call9 g12 a15 call16 g19 a22 call23 g26 a29 call30 g33 a36 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_trend_tracker" (rt1) = .ok a4 rt3) →
    (a4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "HeaderWidget" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt6) = .ok a8 rt7) →
    (methodParts (g5) (rt7) = .ok none (rt7)) →
    (isFunction (g5) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [a8, arg1, arg0]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "header_widget" (call9) (rt10) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "TableWidget" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt13) = .ok a15 rt14) →
    (methodParts (g12) (rt14) = .ok none (rt14)) →
    (isFunction (g12) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [a15, arg1, arg0]) [] (rt14) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "table_widget" (call16) (rt17) = .ok () rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "FooterWidget" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt20) = .ok a22 rt21) →
    (methodParts (g19) (rt21) = .ok none (rt21)) →
    (isFunction (g19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [a22, arg1, arg0]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "footer_widget" (call23) (rt24) = .ok () rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "HelpWidget" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt27) = .ok a29 rt28) →
    (methodParts (g26) (rt28) = .ok none (rt28)) →
    (isFunction (g26) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [a29, arg1]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "help_widget" (call30) (rt31) = .ok () rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "OpcodePanel" r = .ok g33 { r with rt := rt34 }) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt34) = .ok a36 rt35) →
    (methodParts (g33) (rt35) = .ok none (rt35)) →
    (isFunction (g33) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [a36, arg1, arg0]) [] (rt35) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "opcode_panel" (call37) (rt38) = .ok () rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "_render_display_sections"
  qualname := "LiveStatsCollector._render_display_sections"
  flags := 201326595
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Render all display sections to the screen.", k_1, k_2]
  names := #["_initialize_widgets", "header_widget", "render", "table_widget", "show_opcodes", "opcode_panel", "curses", "error"]
  localsplusnames := #["self", "height", "width", "elapsed", "stats_list", "colors", "line"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 98 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 98 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 98 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[133, 65, 58, 66, 3, 0, 194, 3, 21, 66, 28, 3, 194, 27, 1, 66, 28, 3]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt13 rt14 rt16 rt21 rt22 rt25 rt26 rt28 rt33 : Rt) (k_1 k_2 arg0 m2 self3 arg5 call4 a7 m9 self10 arg2 arg3 arg4 callkw12 a15 m17 self18 arg1 callkw20 a23 a27 m29 self30 callkw32 : Val) (kw11 kw19 kw31 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_code k_1 k_2) →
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
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_initialize_widgets" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg5]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "render" (rt6) = .ok (m9, self10) rt8) →
    (kwNames (k_1) (rt8) = .ok kw11 (rt8)) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [Val.int 0, arg2, arg3, arg4]) kw11 (rt8) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "table_widget" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "render" (rt14) = .ok (m17, self18) rt16) →
    (kwNames (k_2) (rt16) = .ok kw19 (rt16)) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [callkw12, arg2, arg1, arg4]) kw19 (rt16) = .ok callkw20 rt21) →
    (rt21.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "show_opcodes" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "opcode_panel" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "render" (rt26) = .ok (m29, self30) rt28) →
    (kwNames (k_2) (rt28) = .ok kw31 (rt28)) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [callkw20, arg2, arg1, arg4]) kw31 (rt28) = .ok callkw32 rt33) →
    (rt33.pendingExc = .null) →
    (6 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt13 rt14 rt16 rt21 rt22 rt25 : Rt) (k_1 k_2 arg0 m2 self3 arg5 call4 a7 m9 self10 arg2 arg3 arg4 callkw12 a15 m17 self18 arg1 callkw20 a23 : Val) (kw11 kw19 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_code k_1 k_2) →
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
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_initialize_widgets" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg5]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "header_widget" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "render" (rt6) = .ok (m9, self10) rt8) →
    (kwNames (k_1) (rt8) = .ok kw11 (rt8)) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [Val.int 0, arg2, arg3, arg4]) kw11 (rt8) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "table_widget" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "render" (rt14) = .ok (m17, self18) rt16) →
    (kwNames (k_2) (rt16) = .ok kw19 (rt16)) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [callkw12, arg2, arg1, arg4]) kw19 (rt16) = .ok callkw20 rt21) →
    (rt21.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "show_opcodes" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (k_1 k_2 arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_initialize_widgets" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)) → loadGlobal e "curses" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "error" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (k_1 k_2 arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_initialize_widgets" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)) → loadGlobal e "curses" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "error" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_code (k_1 : Val) : Code :=
{
  name := "_update_display"
  qualname := "LiveStatsCollector._update_display"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Update the display with current stats.", k_1]
  names := #["display", "clear", "get_dimensions", "MIN_TERMINAL_WIDTH", "MIN_TERMINAL_HEIGHT", "_show_terminal_too_small", "refresh", "_setup_colors", "_initialize_widgets", "show_help", "help_widget", "render", "_prepare_display_data", "_render_display_sections", "footer_widget", "filter_input_mode", "render_filter_input_prompt", "redraw", "Exception"]
  localsplusnames := #["self", "height", "width", "colors", "elapsed", "stats_list"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 65, 55, 70, 28, 0, 193, 60, 65, 42, 70, 28, 0, 195, 40, 66, 50, 70, 28, 0, 198, 28, 11, 70, 43, 3, 198, 42, 1, 70, 43, 3]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_1 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "display" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_1 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "display" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_code : Code :=
{
  name := "reset_stats"
  qualname := "LiveStatsCollector.reset_stats"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "Reset all collected statistics.", .str "ALL", .str "has_gil", .str "on_cpu", .str "gil_requested", .str "unknown", .str "has_exception", .str "total"]
  names := #["result", "clear", "opcode_stats", "per_thread_data", "thread_ids", "view_mode", "current_thread_index", "total_samples", "successful_samples", "failed_samples", "max_sample_rate", "thread_status_counts", "gc_frame_samples", "_trend_tracker", "finished", "finish_timestamp", "finish_wall_time", "time", "perf_counter", "start_time", "_last_display_update"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_MAP, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "result" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt37 rt38 rt39 rt40 rt42 rt43 rt44 rt46 rt47 rt50 rt51 rt52 rt54 : Rt) (arg0 a2 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 a23 m25 self26 call27 mp35 a41 g45 a48 call49 a53 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "result" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "clear" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "opcode_stats" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "clear" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "clear" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_ids" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "clear" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "view_mode" (.str "ALL") (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "current_thread_index" (Val.int 0) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "total_samples" (Val.int 0) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "successful_samples" (Val.int 0) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "failed_samples" (Val.int 0) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "max_sample_rate" (Val.int 0) (rt33) = .ok () rt34) →
    (mkDict (rt34) = .ok mp35 rt36) →
    (∀ e, (dictFromItems e ([(.str "has_gil"), (Val.int 0), (.str "on_cpu"), (Val.int 0), (.str "gil_requested"), (Val.int 0), (.str "unknown"), (Val.int 0), (.str "has_exception"), (Val.int 0), (.str "total"), (Val.int 0)]) (mp35) : RM Unit) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "thread_status_counts" (mp35) (rt37) = .ok () rt38) →
    (∀ ctx, om.setAttr ctx (arg0) "gc_frame_samples" (Val.int 0) (rt38) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "_trend_tracker" (rt39) = .ok a41 rt40) →
    (a41 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (.bool false) (rt40) = .ok () rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_timestamp" (.none) (rt42) = .ok () rt43) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_wall_time" (.none) (rt43) = .ok () rt44) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt44 → loadGlobal e "time" r = .ok g45 { r with rt := rt46 }) →
    (∀ ctx, om.getAttr ctx (g45) "perf_counter" (rt46) = .ok a48 rt47) →
    (methodParts (a48) (rt47) = .ok none (rt47)) →
    (isFunction (a48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (a48) (withSelf (.null) []) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "start_time" (call49) (rt50) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "start_time" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg0) "_last_display_update" (a53) (rt52) = .ok () rt54) →
    ∀ fuel : Nat, evalFrame P om (fuel + 82) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt37 rt38 rt39 rt40 rt42 rt44 rt48 rt49 rt50 rt51 rt53 rt54 rt57 rt58 rt59 rt61 : Rt) (arg0 a2 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 a23 m25 self26 call27 mp35 a41 a43 m45 self46 call47 g52 a55 call56 a60 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "result" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "clear" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "opcode_stats" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "clear" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "per_thread_data" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "clear" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "thread_ids" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "clear" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "view_mode" (.str "ALL") (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "current_thread_index" (Val.int 0) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "total_samples" (Val.int 0) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "successful_samples" (Val.int 0) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "failed_samples" (Val.int 0) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "max_sample_rate" (Val.int 0) (rt33) = .ok () rt34) →
    (mkDict (rt34) = .ok mp35 rt36) →
    (∀ e, (dictFromItems e ([(.str "has_gil"), (Val.int 0), (.str "on_cpu"), (Val.int 0), (.str "gil_requested"), (Val.int 0), (.str "unknown"), (Val.int 0), (.str "has_exception"), (Val.int 0), (.str "total"), (Val.int 0)]) (mp35) : RM Unit) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "thread_status_counts" (mp35) (rt37) = .ok () rt38) →
    (∀ ctx, om.setAttr ctx (arg0) "gc_frame_samples" (Val.int 0) (rt38) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "_trend_tracker" (rt39) = .ok a41 rt40) →
    (a41 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_trend_tracker" (rt40) = .ok a43 rt42) →
    (∀ ctx, om.getMethod ctx (a43) "clear" (rt42) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (.bool false) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_timestamp" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_wall_time" (.none) (rt50) = .ok () rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "time" r = .ok g52 { r with rt := rt53 }) →
    (∀ ctx, om.getAttr ctx (g52) "perf_counter" (rt53) = .ok a55 rt54) →
    (methodParts (a55) (rt54) = .ok none (rt54)) →
    (isFunction (a55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (a55) (withSelf (.null) []) [] (rt54) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "start_time" (call56) (rt57) = .ok () rt58) →
    (∀ ctx, om.getAttr ctx (arg0) "start_time" (rt58) = .ok a60 rt59) →
    (∀ ctx, om.setAttr ctx (arg0) "_last_display_update" (a60) (rt59) = .ok () rt61) →
    ∀ fuel : Nat, evalFrame P om (fuel + 88) f none rt = .ok (.none) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_code : Code :=
{
  name := "mark_finished"
  qualname := "LiveStatsCollector.mark_finished"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Mark the profiling session as finished."]
  names := #["finished", "time", "perf_counter", "finish_timestamp", "finish_wall_time", "display", "_update_display"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt14 rt15 rt16 : Rt) (arg0 g2 a5 call6 g9 a12 call13 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "time" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "perf_counter" (rt3) = .ok a5 rt4) →
    (methodParts (a5) (rt4) = .ok none (rt4)) →
    (isFunction (a5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (a5) (withSelf (.null) []) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_timestamp" (call6) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "time" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "time" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) []) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_wall_time" (call13) (rt14) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt15) = .ok a17 rt16) →
    (a17 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt14 rt15 rt16 rt18 rt22 : Rt) (arg0 g2 a5 call6 g9 a12 call13 a17 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "finished" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "time" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "perf_counter" (rt3) = .ok a5 rt4) →
    (methodParts (a5) (rt4) = .ok none (rt4)) →
    (isFunction (a5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (a5) (withSelf (.null) []) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_timestamp" (call6) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "time" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "time" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) []) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "finish_wall_time" (call13) (rt14) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "display" (rt15) = .ok a17 rt16) →
    (a17 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_update_display" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_code : Code :=
{
  name := "init_curses"
  qualname := "LiveStatsCollector.init_curses"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Initialize curses display and suppress stdout/stderr.", .str "w"]
  names := #["stdscr", "CursesDisplay", "display", "get_dimensions", "MIN_TERMINAL_WIDTH", "MIN_TERMINAL_HEIGHT", "_show_terminal_size_warning_and_wait", "curses", "curs_set", "nodelay", "scrollok", "idlok", "leaveok", "has_colors", "start_color", "use_default_colors", "sys", "stdout", "_saved_stdout", "stderr", "_saved_stderr", "open", "os", "devnull", "_devnull", "Exception", "clear", "refresh"]
  localsplusnames := #["self", "stdscr", "height", "width"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[196, 37, 65, 9, 70, 36, 0, 198, 36, 55, 71, 27, 3]
}

def w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stdscr" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_wp : w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_spec
  intros
  bytecode_wp


def w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_code : Code :=
{
  name := "add_str"
  qualname := "CursesDisplay.add_str"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (0)]
  names := #["get_dimensions", "len", "stdscr", "addstr", "curses", "error"]
  localsplusnames := #["self", "line", "col", "text", "attr", "height", "width", "max_len"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 86 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 98 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 35, 66, 1, 0, 168, 17, 66, 1, 0, 187, 65, 0, 66, 1, 0, 194, 1, 21, 66, 26, 3, 194, 25, 1, 66, 26, 3]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_dimensions" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "curses" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "error" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_dimensions" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "curses" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "error" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_wp : w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_code : Code :=
{
  name := "get_input"
  qualname := "CursesDisplay.get_input"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (1)]
  names := #["stdscr", "getch", "KeyError", "curses", "error"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 25, 29, 0, 157, 29, 61, 3, 188, 1, 61, 3]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stdscr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getch" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt11 : Rt) (arg0 ev1 g3 g5 a8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stdscr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "curses" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "error" (rt6) = .ok a8 rt7) →
    (checkExceptTypeValid (.ref (rt7).heap.size) ({ rt7 with heap := (rt7).heap.push (.tuple ([g3, a8] : List Val).toArray) }) = .ok () rt9) →
    (givenMatches (ev1) 8 (.ref (rt7).heap.size) (rt9) = .ok true rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.int (-1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt11 : Rt) (arg0 ev1 g3 g5 a8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stdscr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "curses" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "error" (rt6) = .ok a8 rt7) →
    (checkExceptTypeValid (.ref (rt7).heap.size) ({ rt7 with heap := (rt7).heap.push (.tuple ([g3, a8] : List Val).toArray) }) = .ok () rt9) →
    (givenMatches (ev1) 8 (.ref (rt7).heap.size) (rt9) = .ok false rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_wp : w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___code : Code :=
{
  name := "__init__"
  qualname := "MockDisplay.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool false]
  names := #["height", "width", "buffer", "cleared", "refreshed", "redrawn", "input_queue", "nodelay_flag", "colors_supported", "color_pairs"]
  localsplusnames := #["self", "height", "width"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "height" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt14 rt15 rt16 : Rt) (arg1 arg0 arg2 mp3 mp13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "height" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "width" (arg2) (rt1) = .ok () rt2) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (mp3) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "cleared" (.bool false) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "refreshed" (.bool false) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "redrawn" (.bool false) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "input_queue" (.ref (rt9).heap.size) ({ rt9 with heap := (rt9).heap.push (.list ([] : List Val).toArray) }) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "nodelay_flag" (.bool true) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "colors_supported" (.bool true) (rt11) = .ok () rt12) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "color_pairs" (mp13) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___wp : w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_code : Code :=
{
  name := "refresh"
  qualname := "MockDisplay.refresh"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool true]
  names := #["refreshed"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "refreshed" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "refreshed" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_wp : w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_code : Code :=
{
  name := "redraw"
  qualname := "MockDisplay.redraw"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool true]
  names := #["redrawn"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "redrawn" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "redrawn" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_wp : w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_code : Code :=
{
  name := "get_attr"
  qualname := "MockDisplay.get_attr"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "A_NORMAL", .str "A_BOLD", .str "A_REVERSE", .str "A_UNDERLINE", .str "A_DIM", .int (65536), .int (131072), .int (262144), .int (524288)]
  names := #["get"]
  localsplusnames := #["self", "name", "attrs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 8 }, { op := .BUILD_MAP, arg := 5 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "A_NORMAL"), (Val.int 0), (.str "A_BOLD"), (.int (65536)), (.str "A_REVERSE"), (.int (131072)), (.str "A_UNDERLINE"), (.int (262144)), (.str "A_DIM"), (.int (524288))]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mp1) "get" (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 15 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 : Rt) (mp1 m5 self6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e ([(.str "A_NORMAL"), (Val.int 0), (.str "A_BOLD"), (.int (65536)), (.str "A_REVERSE"), (.int (131072)), (.str "A_UNDERLINE"), (.int (262144)), (.str "A_DIM"), (.int (524288))]) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mp1) "get" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1, Val.int 0]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_wp : w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_code : Code :=
{
  name := "find_text"
  qualname := "MockDisplay.find_text"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Find text matching pattern in buffer (for testing). Returns (line, col) or None."]
  names := #["buffer", "items"]
  localsplusnames := #["self", "pattern", "line", "col", "text", "_"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt11 : Rt) (arg0 a2 m4 self5 call6 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt13 rt16 rt19 rt22 rt24 : Rt) (arg0 a2 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 u17 u18 u20 u21 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (∀ ctx, (unpackIterable om ctx (u14) 2 none : RM (List Val)) (rt16) = .ok [u17, u18] rt19) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, (unpackIterable om ctx (u15) 2 none : RM (List Val)) (rt19) = .ok [u20, u21] rt22) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (u20) (arg1) (rt22) = .ok true rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.ref (rt24).heap.size) { { rt24 with heap := (rt24).heap.push (.tuple ([u17, u18] : List Val).toArray) } with pyRecursionRemaining := ({ rt24 with heap := (rt24).heap.push (.tuple ([u17, u18] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt13 rt16 rt19 rt22 rt24 rt25 : Rt) (arg0 a2 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 u17 u18 u20 u21 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (∀ ctx, (unpackIterable om ctx (u14) 2 none : RM (List Val)) (rt16) = .ok [u17, u18] rt19) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, (unpackIterable om ctx (u15) 2 none : RM (List Val)) (rt19) = .ok [u20, u21] rt22) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (u20) (arg1) (rt22) = .ok false rt24) →
    ((rt24).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_wp : w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___code : Code :=
{
  name := "__init__"
  qualname := "TrendTracker.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "\nInitialize the trend tracker.\n\nArgs:\n    colors: Dictionary containing color attributes including\n           'trend_up', 'trend_down', 'trend_stable'\n    enabled: Whether trend tracking is initially enabled\n"]
  names := #["_previous_values", "_enabled", "_colors"]
  localsplusnames := #["self", "colors", "enabled"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_previous_values" (mp1) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 : Rt) (mp1 arg0 arg2 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_previous_values" (mp1) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_enabled" (arg2) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_colors" (arg1) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___wp : w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_code : Code :=
{
  name := "_add_percentage_stat"
  qualname := "HeaderWidget._add_percentage_stat"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Add a percentage stat to the display.\n\nArgs:\n    line: Line number\n    col: Starting column\n    value: Percentage value\n    label: Label text\n    color: Color attribute\n    add_separator: Whether to add separator before the stat\n\nReturns:\n    Updated column position\n", .str " │ ", .str ">4.1f", .str "% "]
  names := #["add_str", "curses", "A_DIM", "A_NORMAL", "len"]
  localsplusnames := #["self", "line", "col", "value", "label", "color", "add_separator"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg6 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.isTrue ctx (arg6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt13 rt14 rt18 rt20 rt22 rt23 rt27 rt29 rt30 rt33 rt35 rt37 rt39 rt41 : Rt) (arg6 arg0 m4 self5 arg1 arg2 g6 a9 call10 res12 m15 self16 arg3 fmt17 arg5 call19 res21 m24 self25 arg4 fmt26 g28 a31 call32 g34 call36 res38 res40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_code) →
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
    (∀ ctx, om.isTrue ctx (arg6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "add_str" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "curses" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "A_DIM" (rt7) = .ok a9 rt8) →
    (methodParts (m4) (rt8) = .ok none (rt8)) →
    (isFunction (m4) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, .str " │ ", a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (arg2) (Val.int 3) (rt11) = .ok res12 rt13) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "add_str" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.format ctx (arg3) (.str ">4.1f") (rt14) = .ok fmt17 rt18) →
    (methodParts (m15) (rt18) = .ok none (rt18)) →
    (isFunction (m15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, res12, fmt17, arg5]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (res12) (Val.int 4) (rt20) = .ok res21 rt22) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "add_str" (rt22) = .ok (m24, self25) rt23) →
    (∀ sv, (arg4) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg4) .null (rt23) = .ok fmt26 rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "curses" r = .ok g28 { r with rt := rt29 }) →
    (∀ ctx, om.getAttr ctx (g28) "A_NORMAL" (rt29) = .ok a31 rt30) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [arg1, res21, .str (String.join (([Val.str "% ", fmt26] : List Val).map fun | Val.str sv => sv | _ => "")), a31]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "len" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [arg4]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call36) (Val.int 2) (rt37) = .ok res38 rt39) →
    (∀ ctx, om.binaryOp ctx 13 (res21) (res38) (rt39) = .ok res40 rt41) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (res40) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt12 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt30 : Rt) (arg6 arg0 m4 self5 arg1 arg2 arg3 fmt6 arg5 call8 res10 m13 self14 arg4 fmt15 g17 a20 call21 g23 call25 res27 res29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_code) →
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
    (∀ ctx, om.isTrue ctx (arg6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "add_str" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.format ctx (arg3) (.str ">4.1f") (rt3) = .ok fmt6 rt7) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, fmt6, arg5]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (arg2) (Val.int 4) (rt9) = .ok res10 rt11) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "add_str" (rt11) = .ok (m13, self14) rt12) →
    (∀ sv, (arg4) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg4) .null (rt12) = .ok fmt15 rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "curses" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "A_NORMAL" (rt18) = .ok a20 rt19) →
    (methodParts (m13) (rt19) = .ok none (rt19)) →
    (isFunction (m13) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1, res10, .str (String.join (([Val.str "% ", fmt15] : List Val).map fun | Val.str sv => sv | _ => "")), a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "len" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg4]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call25) (Val.int 2) (rt26) = .ok res27 rt28) →
    (∀ ctx, om.binaryOp ctx 13 (res10) (res27) (rt28) = .ok res29 rt30) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (res29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_wp : w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_spec := by
  unfold w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_code : Code :=
{
  name := "get_opcode_info"
  qualname := "get_opcode_info"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get opcode name and specialization info from an opcode number.\n\nArgs:\n    opcode_num: The opcode number (0-255 or higher for specialized)\n\nReturns:\n    A dict with keys:\n    - 'opname': The opcode name (e.g., 'LOAD_ATTR_INSTANCE_VALUE')\n    - 'base_opname': The base opcode name (e.g., 'LOAD_ATTR')\n    - 'is_specialized': True if this is a specialized instruction\n", .str "opname", .str "<", .str ">", .str "base_opname", .str "is_specialized"]
  names := #["_OPCODE_NAMES", "get", "_DEOPT_MAP"]
  localsplusnames := #["opcode_num", "opname", "base_opcode", "base_opname"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .BUILD_MAP, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BUILD_MAP, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .BUILD_MAP, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt14 : Rt) (g1 m4 self5 arg0 call6 fmt8 fmt10 mp12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (call6 = .none) →
    (∀ sv, (arg0) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg0) .null (rt7) = .ok fmt8 rt9) →
    (∀ sv, (arg0) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg0) .null (rt9) = .ok fmt10 rt11) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (∀ e, (dictFromItems e ([(.str "opname"), (.str (String.join (([Val.str "<", fmt8, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))), (.str "base_opname"), (.str (String.join (([Val.str "<", fmt10, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))), (.str "is_specialized"), (.bool false)]) (mp12) : RM Unit) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (mp12) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt14 rt16 rt17 : Rt) (g1 m4 self5 arg0 call6 g8 m11 self12 call13 mp15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (call6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_DEOPT_MAP" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getMethod ctx (g8) "get" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg0]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (call13 = .none) →
    (mkDict (rt14) = .ok mp15 rt16) →
    (∀ e, (dictFromItems e ([(.str "opname"), (call6), (.str "base_opname"), (call6), (.str "is_specialized"), (.bool false)]) (mp15) : RM Unit) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (mp15) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt25 rt26 : Rt) (g1 m4 self5 arg0 call6 g8 m11 self12 call13 g15 m18 self19 fmt20 call22 mp24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (call6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_DEOPT_MAP" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getMethod ctx (g8) "get" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg0]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (call13 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_OPCODE_NAMES" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getMethod ctx (g15) "get" (rt16) = .ok (m18, self19) rt17) →
    (∀ sv, (call13) ≠ .str sv) →
    (∀ ctx, om.format ctx (call13) .null (rt17) = .ok fmt20 rt21) →
    (methodParts (m18) (rt21) = .ok none (rt21)) →
    (isFunction (m18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call13, .str (String.join (([Val.str "<", fmt20, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (3 < f.fast.size) →
    (mkDict (rt23) = .ok mp24 rt25) →
    (∀ e, (dictFromItems e ([(.str "opname"), (call6), (.str "base_opname"), (call22), (.str "is_specialized"), (.bool true)]) (mp24) : RM Unit) (rt25) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (mp24) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_wp : w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_spec := by
  unfold w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_code : Code :=
{
  name := "get_opcode_mapping"
  qualname := "get_opcode_mapping"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Get opcode name and deopt mappings for JavaScript consumption.\n\nReturns:\n    A dict with keys:\n    - 'names': Dict mapping opcode numbers to opcode names\n    - 'deopt': Dict mapping specialized opcode numbers to base opcode numbers\n", .str "names", .str "deopt"]
  names := #["_OPCODE_NAMES", "_DEOPT_MAP"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 : Rt) (g1 g3 mp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_OPCODE_NAMES" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_DEOPT_MAP" r = .ok g3 { r with rt := rt4 }) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (∀ e, (dictFromItems e ([(.str "names"), (g1), (.str "deopt"), (g3)]) (mp5) : RM Unit) (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (mp5) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_wp : w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_spec := by
  unfold w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "collect"
  qualname := "PstatsCollector.collect"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (1), k_1, k_2]
  names := #["len", "_iter_stacks", "skip_idle", "_process_frames"]
  localsplusnames := #["self", "stack_frames", "timestamps_us", "weight", "frames", "_"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code k_1 k_2) →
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
    P[f.code]? = some (w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code k_1 k_2) →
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
    P[f.code]? = some (w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code k_1 k_2) →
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
    P[f.code]? = some (w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code k_1 k_2) →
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
    (∀ ctx, om.getMethod ctx (arg0) "_process_frames" (rt23) = .ok (m25, self26) rt24) →
    (kwNames (k_2) (rt24) = .ok kw27 (rt24)) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [u21, call5]) kw27 (rt24) = .ok callkw28 rt29) →
    (rt29.pendingExc = .null) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it15) (idx19) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt10 rt13 rt16 rt19 rt20 rt25 rt26 : Rt) (k_1 k_2 arg2 arg0 m4 self5 arg1 a7 callkw9 it11 idx12 item14 idx15 u17 u18 m21 self22 callkw24 : Val) (kw8 kw23 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_code k_1 k_2) →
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
    (∀ ctx, om.getMethod ctx (arg0) "_process_frames" (rt19) = .ok (m21, self22) rt20) →
    (kwNames (k_2) (rt20) = .ok kw23 (rt20)) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [u17, Val.int 1]) kw23 (rt20) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it11) (idx15) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_wp : w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_spec := by
  unfold w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_sample_py__pause_threads_code : Code :=
{
  name := "helper"
  qualname := "_pause_threads"
  flags := 31
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["_GeneratorContextManager"]
  localsplusnames := #["args", "kwds", "func"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17al_Lib_profiling_sampling_sample_py__pause_threads_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_sample_py__pause_threads_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 : Rt) (cf2 g3 dv5 arg0 arg1 call7 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_sample_py__pause_threads_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [dv5, arg0, arg1]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_sample_py__pause_threads_wp : w17al_Lib_profiling_sampling_sample_py__pause_threads_spec := by
  unfold w17al_Lib_profiling_sampling_sample_py__pause_threads_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_code : Code :=
{
  name := "_print_binary_stats"
  qualname := "SampleProfiler._print_binary_stats"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 19
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "Print binary I/O encoding statistics.", .str "  ", .str "Binary Encoding:", .str "repeat_records", .str "repeat_samples", .str "full_records", .str "suffix_records", .str "pop_push_records", .str "total_records", .str "    Records:          ", .str ",", .str "      RLE repeat:     ", .str " (", .str ".1f", .str "%", .str ") [", .str " samples]", .str "      Full stack:     ", .str "%)", .str "      Suffix match:   ", .str "      Pop-push:       ", .str "total_frames_written", .str "frames_saved", .str "frame_compression_pct", .str "Frame Efficiency:", .str "    Frames written:   ", .str "    Frames saved:     ", .str ")", .str "bytes_written", .int (1024), .str " MB", .str " KB", .str " B", .str "    Bytes (pre-zstd): ", .int (1048576)]
  names := #["get_stats", "ValueError", "RuntimeError", "get_colors", "print", "CYAN", "RESET", "get", "GREEN"]
  localsplusnames := #["self", "collector", "stats", "ANSIColors", "repeat_records", "repeat_samples", "full_records", "suffix_records", "pop_push_records", "total_records", "repeat_pct", "full_pct", "suffix_pct", "pop_push_pct", "frames_written", "frames_saved", "compression_pct", "bytes_written", "bytes_str"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 73 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 105 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 121 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 137 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 13 }, { op := .JUMP_FORWARD, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST, arg := 10 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST, arg := 11 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_STORE_FAST, arg := 205 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 16 }, { op := .BUILD_STRING, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 19 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 20 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 21 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 22 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 23 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 24 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 25 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 26 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_CONST, arg := 10 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 27 }, { op := .BUILD_STRING, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 28 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_CONST, arg := 34 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_CONST, arg := 34 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 30 }, { op := .BUILD_STRING, arg := 2 }, { op := .STORE_FAST, arg := 18 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_CONST, arg := 29 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_CONST, arg := 29 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 13 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 31 }, { op := .BUILD_STRING, arg := 2 }, { op := .STORE_FAST, arg := 18 }, { op := .JUMP_FORWARD, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 32 }, { op := .BUILD_STRING, arg := 2 }, { op := .STORE_FAST, arg := 18 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 33 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 16, 73, 29, 0, 201, 29, 17, 73, 50, 3, 201, 49, 1, 73, 50, 3]
}

def w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 : Rt) (arg1 ev1 g3 g5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get_stats" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "RuntimeError" r = .ok g5 { r with rt := rt6 }) →
    (checkExceptTypeValid (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (rt6).heap.size) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 : Rt) (arg1 ev1 g3 g5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "get_stats" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "RuntimeError" r = .ok g5 { r with rt := rt6 }) →
    (checkExceptTypeValid (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (rt6).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 })

theorem w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_wp : w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_spec := by
  unfold w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-heatmap-collector-py--HtmlRenderer---init--"
    pyFile := "Lib/profiling/sampling/heatmap_collector.py"
    pyFns := ["_HtmlRenderer.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=e4aa171ed8fb6302)."
    source := "Lib/profiling/sampling/heatmap_collector.py:_HtmlRenderer.__init__"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___spec
    thm := some ``w17al_Lib_profiling_sampling_heatmap_collector_py__HtmlRenderer___init___wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-heatmap-collector-py-HeatmapCollector-set-stats"
    pyFile := "Lib/profiling/sampling/heatmap_collector.py"
    pyFns := ["HeatmapCollector.set_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 2 paths, sha256=1f9029e458443929)."
    source := "Lib/profiling/sampling/heatmap_collector.py:HeatmapCollector.set_stats"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_spec
    thm := some ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_set_stats_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-heatmap-collector-py-HeatmapCollector--record-line-sample"
    pyFile := "Lib/profiling/sampling/heatmap_collector.py"
    pyFns := ["HeatmapCollector._record_line_sample"]
    statement := "Certified bytecode WP with E37 blind external spec (5/8 non-trivial mutants killed, 15 paths, sha256=c521316fa6eecda7)."
    source := "Lib/profiling/sampling/heatmap_collector.py:HeatmapCollector._record_line_sample"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_spec
    thm := some ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_line_sample_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-heatmap-collector-py-HeatmapCollector--record-bytecode-sample"
    pyFile := "Lib/profiling/sampling/heatmap_collector.py"
    pyFns := ["HeatmapCollector._record_bytecode_sample"]
    statement := "Certified bytecode WP with E37 blind external spec (11/12 non-trivial mutants killed, 3 paths, sha256=3c75276f0aef58ef)."
    source := "Lib/profiling/sampling/heatmap_collector.py:HeatmapCollector._record_bytecode_sample"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_spec
    thm := some ``w17al_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__record_bytecode_sample_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-jsonl-collector-py-JsonlCollector-export"
    pyFile := "Lib/profiling/sampling/jsonl_collector.py"
    pyFns := ["JsonlCollector.export"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 2 paths, sha256=4416876fb1ab4e81)."
    source := "Lib/profiling/sampling/jsonl_collector.py:JsonlCollector.export"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_spec
    thm := some ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_export_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-jsonl-collector-py-JsonlCollector--build-meta-record"
    pyFile := "Lib/profiling/sampling/jsonl_collector.py"
    pyFns := ["JsonlCollector._build_meta_record"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 3 paths, sha256=84dd862a10c958ea)."
    source := "Lib/profiling/sampling/jsonl_collector.py:JsonlCollector._build_meta_record"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_spec
    thm := some ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_meta_record_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-jsonl-collector-py-JsonlCollector--build-end-record"
    pyFile := "Lib/profiling/sampling/jsonl_collector.py"
    pyFns := ["JsonlCollector._build_end_record"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=bb77a115468b6ffb)."
    source := "Lib/profiling/sampling/jsonl_collector.py:JsonlCollector._build_end_record"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_spec
    thm := some ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__build_end_record_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-jsonl-collector-py-JsonlCollector--intern-string"
    pyFile := "Lib/profiling/sampling/jsonl_collector.py"
    pyFns := ["JsonlCollector._intern_string"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=6aec1faa8979a201)."
    source := "Lib/profiling/sampling/jsonl_collector.py:JsonlCollector._intern_string"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_spec
    thm := some ``w17al_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__intern_string_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-ThreadData-as-status-dict"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["ThreadData.as_status_dict"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=b987aa0b4819e43b)."
    source := "Lib/profiling/sampling/live_collector/collector.py:ThreadData.as_status_dict"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_ThreadData_as_status_dict_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector--get-or-create-thread-data"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector._get_or_create_thread_data"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=5871505e3d2a5515)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector._get_or_create_thread_data"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_or_create_thread_data_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector--initialize-widgets"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector._initialize_widgets"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 4 paths, sha256=d1114f6f942173f5)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector._initialize_widgets"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__initialize_widgets_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector--render-display-sections"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector._render_display_sections"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 4 paths, sha256=5826c4ef22b950aa)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector._render_display_sections"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__render_display_sections_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector--update-display"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector._update_display"]
    statement := "Certified bytecode WP with E37 blind external spec (7/10 non-trivial mutants killed, 2 paths, sha256=c9be7e6f82dc44f6)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector._update_display"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__update_display_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector-reset-stats"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector.reset_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 3 paths, sha256=a105b3b1e4d13662)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector.reset_stats"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_reset_stats_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector-mark-finished"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector.mark_finished"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=fa1c2579dd3b6d7d)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector.mark_finished"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_mark_finished_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-collector-py-LiveStatsCollector-init-curses"
    pyFile := "Lib/profiling/sampling/live_collector/collector.py"
    pyFns := ["LiveStatsCollector.init_curses"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 1 paths, sha256=eaf5b6d8f601a0a8)."
    source := "Lib/profiling/sampling/live_collector/collector.py:LiveStatsCollector.init_curses"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-CursesDisplay-add-str"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["CursesDisplay.add_str"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 2 paths, sha256=dbf1c99be5b35fca)."
    source := "Lib/profiling/sampling/live_collector/display.py:CursesDisplay.add_str"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_add_str_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-CursesDisplay-get-input"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["CursesDisplay.get_input"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=c699642cf8563044)."
    source := "Lib/profiling/sampling/live_collector/display.py:CursesDisplay.get_input"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_CursesDisplay_get_input_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-MockDisplay---init--"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["MockDisplay.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=d19cad05bc8fecfc)."
    source := "Lib/profiling/sampling/live_collector/display.py:MockDisplay.__init__"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay___init___wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-MockDisplay-refresh"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["MockDisplay.refresh"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=de78cb2ca3600f32)."
    source := "Lib/profiling/sampling/live_collector/display.py:MockDisplay.refresh"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_refresh_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-MockDisplay-redraw"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["MockDisplay.redraw"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=de78cb2ca3600f32)."
    source := "Lib/profiling/sampling/live_collector/display.py:MockDisplay.redraw"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_redraw_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-MockDisplay-get-attr"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["MockDisplay.get_attr"]
    statement := "Certified bytecode WP with E37 blind external spec (15/16 non-trivial mutants killed, 2 paths, sha256=991f27e690f98248)."
    source := "Lib/profiling/sampling/live_collector/display.py:MockDisplay.get_attr"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_get_attr_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-display-py-MockDisplay-find-text"
    pyFile := "Lib/profiling/sampling/live_collector/display.py"
    pyFns := ["MockDisplay.find_text"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=67f4a64349f08ad9)."
    source := "Lib/profiling/sampling/live_collector/display.py:MockDisplay.find_text"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_display_py_MockDisplay_find_text_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-trend-tracker-py-TrendTracker---init--"
    pyFile := "Lib/profiling/sampling/live_collector/trend_tracker.py"
    pyFns := ["TrendTracker.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f714a58957b950c5)."
    source := "Lib/profiling/sampling/live_collector/trend_tracker.py:TrendTracker.__init__"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker___init___wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-live-collector-widgets-py-HeaderWidget--add-percentage-stat"
    pyFile := "Lib/profiling/sampling/live_collector/widgets.py"
    pyFns := ["HeaderWidget._add_percentage_stat"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 3 paths, sha256=d803d7e9c4a044f2)."
    source := "Lib/profiling/sampling/live_collector/widgets.py:HeaderWidget._add_percentage_stat"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_spec
    thm := some ``w17al_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget__add_percentage_stat_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-opcode-utils-py-get-opcode-info"
    pyFile := "Lib/profiling/sampling/opcode_utils.py"
    pyFns := ["get_opcode_info"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 4 paths, sha256=667a55a0b92363dd)."
    source := "Lib/profiling/sampling/opcode_utils.py:get_opcode_info"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_spec
    thm := some ``w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_info_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-opcode-utils-py-get-opcode-mapping"
    pyFile := "Lib/profiling/sampling/opcode_utils.py"
    pyFns := ["get_opcode_mapping"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=d280de007ecdee18)."
    source := "Lib/profiling/sampling/opcode_utils.py:get_opcode_mapping"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_spec
    thm := some ``w17al_Lib_profiling_sampling_opcode_utils_py_get_opcode_mapping_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-pstats-collector-py-PstatsCollector-collect"
    pyFile := "Lib/profiling/sampling/pstats_collector.py"
    pyFns := ["PstatsCollector.collect"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 5 paths, sha256=1062de556fe9eb69)."
    source := "Lib/profiling/sampling/pstats_collector.py:PstatsCollector.collect"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_spec
    thm := some ``w17al_Lib_profiling_sampling_pstats_collector_py_PstatsCollector_collect_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-sample-py--pause-threads"
    pyFile := "Lib/profiling/sampling/sample.py"
    pyFns := ["_pause_threads"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=79d123485ba00ed7)."
    source := "Lib/profiling/sampling/sample.py:_pause_threads"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_sample_py__pause_threads_spec
    thm := some ``w17al_Lib_profiling_sampling_sample_py__pause_threads_wp },
  { id := "bytecode-wp-w17al-Lib-profiling-sampling-sample-py-SampleProfiler--print-binary-stats"
    pyFile := "Lib/profiling/sampling/sample.py"
    pyFns := ["SampleProfiler._print_binary_stats"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 2 paths, sha256=de27b0bb03b90366)."
    source := "Lib/profiling/sampling/sample.py:SampleProfiler._print_binary_stats"
    status := .proven
    prop := ``w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_spec
    thm := some ``w17al_Lib_profiling_sampling_sample_py_SampleProfiler__print_binary_stats_wp }
]

end PyLean.Bytecode.Wave17al
