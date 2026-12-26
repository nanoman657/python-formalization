import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave19l
import PyLean.Bytecode.Wave19m
import PyLean.Bytecode.Wave19n

/-!
PyLean.Tier2.LibBridgesExt112 — Auto-generated ConcreteBridgeExt2 Shards (Shard 112, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt112

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_threading_py_Thread_run_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_target" (a2)) →
    ((a2 : Val) = Val.none) →
    (ConcreteExtDelAttr ext (arg0) "_target" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3)) →
    (ConcreteExtDelAttr ext (arg0) "_args" (rt3) (rt4)) →
    (ConcreteExtDelAttr ext (arg0) "_kwargs" (rt4) (rt5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt3 rt4 rt5 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hda_3 hda_4 hda_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_threading_py_Thread_run_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt5 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_3) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_4) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_5)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (a7 : Val) (call8 : Val) (a11 : Val) (m13 : Val) (call15 : Val) (a20 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_threading_py_Timer_run_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "finished" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "wait" (m4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interval" (a7)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "finished" (a11)) →
    (ConcreteMethodRead (rt9) (a11) "is_set" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (ConcreteAttrRead2 (rt16) (arg0) "finished" (a20)) →
    (ConcreteMethodRead (rt16) (a20) "set" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt16) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt9 rt16 rt25 arg0 a2 m4 a7 call8 a11 m13 call15 a20 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hga_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 htr_14 hga_15 hgm_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt10 := rt9
  let rt12 := rt10
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_threading_py_Timer_run_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt9 rt10 rt12 rt16 rt18 rt19 rt21 rt25 arg0 a2 m4 .null a7 call8 a11 m13 .null call15 a20 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_4 : Val) (mod1 : Val) (mod3 : Val) (arg0 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_timeit_py_Timer_print_exc_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "linecache" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "traceback" (.none) (Val.int 0) (rt2) (rt4) (mod3)) →
    (4 < f.fast.size) →
    (ConcreteAttrErr (rt4) (rt6) (arg0) "src" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 11 } (ev5) (rt6))
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt2 rt4 rt6 k_4 mod1 mod3 arg0 ev5 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 him_3 hp_4 hgae_5
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_timeit_py_Timer_print_exc_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_4 mod1 mod3 arg0 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 (fun ctx => concreteOMExt2_getAttr_of_err P ext ctx _ _ _ _ _ hgae_5)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_trace_py_Trace_runfunc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (4 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "donothing" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_trace_py_Trace_runfunc_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_trace_py__Ignore___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_trace_py__Ignore___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (k_3 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg7 : Val) (arg8 : Val) (arg9 : Val) (arg3 : Val) (arg10 : Val) (m8 : Val) (call10 : Val) (arg6 : Val) (arg4 : Val) (arg5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_FrameSummary___init___code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    (f.fast[10]? = some arg10) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "filename" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "lineno" (arg2)) →
    ((arg7 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "end_lineno" (arg7)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "colno" (arg8)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "end_colno" (arg9)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "name" (arg3)) →
    (ConcreteMethodRead (rt6) (arg10) "get" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "_code"])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_code" (call10)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_lines" (arg6)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_lines_dedented" (.none)) →
    (ConcreteTruthy (rt14) (arg4) false) →
    (ConcreteTruthy (rt14) (arg5) false) →
    (ConcreteAttrWrite (rt14) (rt19) (arg0) "locals" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt11 rt12 rt13 rt14 rt19 k_3 arg1 arg0 arg2 arg7 arg8 arg9 arg3 arg10 m8 call10 arg6 arg4 arg5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hsa_11 hsa_12 hp_13 hsa_14 hsa_15 hsa_16 hsa_17 hgm_18 hcall_0 hp_22 hsa_23 hsa_24 hsa_25 htr_26 htr_27 hsa_28
  let rt7 := rt6
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_FrameSummary___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt11 rt12 rt13 rt14 rt16 rt18 rt19 k_3 arg1 arg0 arg2 arg7 arg8 arg9 arg3 arg10 m8 .null call10 arg6 arg4 arg5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_25) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt8 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (fn1 : Val) (arg0 : Val) (m5 : Val) (call7 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (callkw10 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_StackSummary_extract_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt3) (arg0) "_extract_from_extended_frame_gen" (m5)) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (.null) [])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (kwNames (k_2) (rt8) = .ok kw9 (rt8)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [call7, arg2, arg3, arg4])) (kw9) (rt8) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt2 rt3 rt8 rt11 k_1 k_2 arg1 fn1 arg0 m5 call7 arg2 arg3 arg4 callkw10 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hgm_9 hcall_0 hp_13 hp_14 hcall_1 hp_18
  let rt4 := rt3
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_StackSummary_extract_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt8 rt11 k_1 k_2 arg1 fn1 arg0 m5 .null call7 arg2 arg3 arg4 callkw10 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_StackSummary_from_list_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "StackSummary" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_StackSummary_from_list_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py__display_width_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_wlen" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt4 arg1 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py__display_width_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 arg1 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py__get_cross_language_hint_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CROSS_LANGUAGE_HINTS" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call6 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt7 g1 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hp_7 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py__get_cross_language_hint_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 g1 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_print_exc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "print_exception" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_traceback_py_print_exc_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_0 : Val) (arg0 : Val) (dv1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Filter__match_traceback_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteAttrErr (rt2) (rt4) (dv1) "all_frames" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 rt4 k_0 arg0 dv1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Filter__match_traceback_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_0 arg0 dv1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (k_1 : Val) (arg3 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Snapshot__filter_trace_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }) (arg1) false) →
    (ConcreteTruthy ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.bool true) { { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } with pyRecursionRemaining := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt k_0 k_1 arg3 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 htr_5
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Snapshot__filter_trace_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_0 k_1 arg3 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (k_0 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (a12 : Val) (res13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Traceback___getitem___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "slice" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "Frame" (g9)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_frames" (a12)) →
    (ConcreteBinOp2 (rt6) 26 (a12) (arg1) (res13)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [res13])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt6 rt16 k_0 g1 arg1 g3 call5 g9 arg0 a12 res13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hbo_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py_Traceback___getitem___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 k_0 g1 arg1 g3 call5 g9 arg0 a12 res13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt16 : Rt) (k_0 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (arg0 : Val) (a12 : Val) (res13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py__Traces___getitem___code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "slice" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "Trace" (g9)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_traces" (a12)) →
    (ConcreteBinOp2 (rt6) 26 (a12) (arg1) (res13)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [res13])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt6 rt16 k_0 g1 arg1 g3 call5 g9 arg0 a12 res13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hga_10 hbo_11 hcall_1 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_tracemalloc_py__Traces___getitem___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 k_0 g1 arg1 g3 call5 g9 arg0 a12 res13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (k_2 : Val) (m2 : Val) (g4 : Val) (arg0 : Val) (a7 : Val) (call8 : Val) (m11 : Val) (fn13 : Val) (a16 : Val) (call17 : Val) (call19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__AnnotatedAlias___repr___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "typing.Annotated[{}, {}]") "format" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_type_repr" (g4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__origin__" (a7)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (.str ", ") "join" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt9) = .ok fn13 rt14) →
    (ConcreteAttrRead2 (rt14) (arg0) "__metadata__" (a16)) →
    (ConcreteExtCall2 ext (fn13) ((withSelf (a16) [])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call8, call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 rt14 rt18 rt20 rt22 k_2 m2 g4 arg0 a7 call8 m11 fn13 a16 call17 call19 call21 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hga_3 hcall_0 hp_7 hgm_8 hp_9 hga_10 hcall_1 hp_14 hcall_2 hp_18 hcall_3 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt6 := rt5
  let rt10 := rt9
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__AnnotatedAlias___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt14 rt15 rt18 rt20 rt22 k_2 m2 .null g4 arg0 a7 call8 m11 .null fn13 a16 call17 call19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__BaseGenericAlias___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_inst" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__BaseGenericAlias___call___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__BaseGenericAlias___dir___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "list" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__BaseGenericAlias___dir___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__ProtocolMeta___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__ProtocolMeta___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__TypedCacheSpecialForm___getitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__TypedCacheSpecialForm___getitem___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__make_forward_ref_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "annotationlib" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 64 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__make_forward_ref_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__no_init_or_replace_init_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__no_init_or_replace_init_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (k_0 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__paramspec_subst_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "list" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "_is_param_expr" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (arg1) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt8 rt14 k_0 g1 arg1 g3 g5 call7 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hcall_1 hp_13 htr_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave19l.w19l_Lib_typing_py__paramspec_subst_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 k_0 g1 arg1 g3 g5 call7 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_1 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_shutil_py_ignore_patterns_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 rt3 k_1 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_shutil_py_ignore_patterns_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_1 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_ssl_py__ASN1Object_fromnid_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_ssl_py__ASN1Object_fromnid_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_traceback_py_TracebackException_from_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_traceback_py_TracebackException_from_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (a10 : Val) (a12 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_typing_py_get_args_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_AnnotatedAlias" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg0) "__origin__" (a10)) →
    (ConcreteAttrRead2 ({ rt6 with heap := (rt6).heap.push (.tuple ([a10] : List Val).toArray) }) (arg0) "__metadata__" (a12)) →
    (ConcreteBinOp2 ({ rt6 with heap := (rt6).heap.push (.tuple ([a10] : List Val).toArray) }) 0 (.ref (rt6).heap.size) (a12) (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (res13) { { rt6 with heap := (rt6).heap.push (.tuple ([a10] : List Val).toArray) } with pyRecursionRemaining := ({ rt6 with heap := (rt6).heap.push (.tuple ([a10] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 k_1 g1 arg0 g3 call5 a10 a12 res13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hga_8 hga_9 hbo_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := { rt9 with heap := (rt9).heap.push (.tuple ([a10] : List Val).toArray) }
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_typing_py_get_args_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt14 k_1 g1 arg0 g3 call5 a10 a12 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callAsync_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_asyncioRunner" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callAsync_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callCleanup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_callMaybeAsync" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callCleanup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callMaybeAsync_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_asyncioRunner" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase__callMaybeAsync_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase_addAsyncCleanup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "addCleanup" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_async_case_py_IsolatedAsyncioTestCase_addAsyncCleanup_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg0 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase___init_subclass___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg0) "_classSetupFailed" (.bool false) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt4 cf2 arg0 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hsae_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase___init_subclass___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg0 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_4)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt15 : Rt) (g1 : Val) (arg2 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (m12 : Val) (arg1 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_assertNotRegex_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteMethodRead (rt8) (arg2) "search" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt15) (call14) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt8 rt15 g1 arg2 g3 g5 call7 m12 arg1 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 hp_15 htr_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_assertNotRegex_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 g1 arg2 g3 g5 call7 m12 .null arg1 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt18 : Rt) (rt25 : Rt) (rt30 : Rt) (rt35 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g15 : Val) (call17 : Val) (m22 : Val) (call24 : Val) (m27 : Val) (call29 : Val) (m32 : Val) (call34 : Val) (a37 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_debug_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_testMethodName" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "getattr" (g7)) →
    (ConcreteAttrRead2 (rt6) (arg0) "__class__" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10, .str "__unittest_skip__", .bool false])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteTruthy (rt12) (call11) false) →
    (ConcreteGlobalRead (rt12) f "getattr" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call5, .str "__unittest_skip__", .bool false])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteMethodRead (rt18) (arg0) "_callSetUp" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (arg0) "_callTestMethod" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [call5])) ([]) (rt25) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteMethodRead (rt30) (arg0) "_callTearDown" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteAttrRead2 (rt35) (arg0) "_cleanups" (a37)) →
    (ConcreteTruthy (rt35) (a37) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt12 rt18 rt25 rt30 rt35 g1 arg0 a4 call5 g7 a10 call11 g15 call17 m22 call24 m27 call29 m32 call34 a37 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 htr_14 hlg_15 hcall_2 hp_19 htr_20 hgm_21 hcall_3 hp_25 hgm_26 hcall_4 hp_30 hgm_31 hcall_5 hp_35 hga_36 htr_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt25
  let rt31 := rt30
  let rt36 := rt35
  let rt39 := rt36
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_debug_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt25 rt26 rt30 rt31 rt35 rt36 rt39 g1 arg0 a4 call5 g7 a10 call11 g15 call17 m22 .null call24 m27 .null call29 m32 .null call34 a37
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_doCleanups_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_outcome" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cleanups" (a6)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "success" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (a10) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt arg0 a2 a6 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hp_3 hga_4 htr_5 hga_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_TestCase_doCleanups_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 arg0 a2 a6 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (k_0 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py__is_subtype_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) f "tuple" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "type" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt6 rt14 k_0 arg1 g1 arg0 g3 call5 g9 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py__is_subtype_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 k_0 arg1 g1 arg0 g3 call5 g9 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_doModuleCleanups_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "_module_cleanups" (g1)) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (g1) false) →
    (ConcreteTruthy ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt g1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 htr_2 htr_3
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_doModuleCleanups_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt7 : Rt) (rt13 : Rt) (k_1 : Val) (arg0 : Val) (fn1 : Val) (g4 : Val) (dv6 : Val) (g8 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_skip_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "isinstance" (g4)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt3) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteGlobalRead (rt7) f "types" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "FunctionType" (a11)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [dv6, a11])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (fn1) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt2 rt3 rt7 rt13 k_1 arg0 fn1 g4 dv6 g8 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hlg_8 hga_9 hcall_0 hp_13 htr_14
  let rt5 := rt3
  let rt9 := rt7
  let rt10 := rt9
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_case_py_skip_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt9 rt10 rt13 rt15 k_1 arg0 fn1 g4 dv6 g8 a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_loader_py__make_skipped_test_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "case" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 k_0 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_loader_py__make_skipped_test_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_CallableMixin__execute_mock_call_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "side_effect" (a2)) →
    (3 < f.fast.size) →
    ((a2 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mock_return_value" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEFAULT" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) (g5) then 1 else 0) ^^^ 1) != 0)) = true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "return_value" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (a8) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt arg0 a2 a4 g5 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3 hga_4 hlg_5 hp_6 hga_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_CallableMixin__execute_mock_call_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt7 arg0 a2 a4 g5 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_NonCallableMock__get_call_signature_from_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_spec_signature" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_NonCallableMock__get_call_signature_from_name_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_NonCallableMock_configure_mock_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "sorted" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 k_1 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py_NonCallableMock_configure_mock_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__check_and_set_parent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_extract_mock" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_is_instance_mock" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call3])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.bool false) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt4 rt8 g1 arg1 call3 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11 htr_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__check_and_set_parent_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg1 call3 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (k_1 : Val) (arg5 : Val) (g1 : Val) (arg0 : Val) (arg3 : Val) (arg2 : Val) (call3 : Val) (dv6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__check_signature_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[5]? = some arg5) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }) f "_get_signature_object" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg3, arg2])) ([]) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call3) (rt4) = .ok () rt5) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    ((dv6 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt4 rt5 rt7 k_1 arg5 g1 arg0 arg3 arg2 call3 dv6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hp_10 hp_11 hp_12 hp_13
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg5)) }
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__check_signature_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 k_1 arg5 g1 arg0 arg3 arg2 call3 dv6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 hp_12 hp_13

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt12 : Rt) (rt14 : Rt) (rt15 : Rt) (rt19 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (res8 : Val) (fn10 : Val) (fn13 : Val) (g16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__delegating_property_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_allowed_names" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "add" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteBinOp2 (rt7) 0 (.str "_mock_") (arg0) (res8)) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt7 with heap := (rt7).heap.push (.tuple ([arg0, res8] : List Val).toArray) }) = .ok fn10 rt11) →
    ((setFuncAttrBody 1 (.ref (rt7).heap.size) (fn10) : RM Unit) (rt11) = .ok () rt12) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt12 with heap := (rt12).heap.push (.tuple ([arg0, res8] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 1 (.ref (rt12).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "property" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [fn10, fn13])) ([]) (rt15) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 rt11 rt12 rt14 rt15 rt19 k_1 k_2 g1 m4 arg0 call6 res8 fn10 fn13 g16 call18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hbo_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlg_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__delegating_property_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt12 rt14 rt15 rt17 rt19 k_1 k_2 g1 m4 .null arg0 call6 res8 fn10 fn13 g16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_0 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_async_iter_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 rt3 k_0 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_async_iter_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_0 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_0 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_eq_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 rt3 k_0 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_eq_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_0 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_0 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_iter_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 rt3 k_0 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_iter_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_0 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_0 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_ne_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 rt3 k_0 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__get_ne_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_0 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt10 : Rt) (rt11 : Rt) (rt16 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (g1 : Val) (dv3 : Val) (call5 : Val) (g7 : Val) (fn9 : Val) (g12 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg9 : Val) (arg8 : Val) (callkw15 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__patch_object_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) f "type" (g1)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [dv3])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "str" (g7)) →
    (((((if pyIs (rt6) (call5) (g7) then 1 else 0) ^^^ 0) != 0)) = false) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "_patch" (g12)) →
    (kwNames (k_3) (rt11) = .ok kw14 (rt11)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [fn9, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg9, arg8])) (kw14) (rt11) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (callkw15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt4 rt6 rt10 rt11 rt16 k_2 k_3 arg0 g1 dv3 call5 g7 fn9 g12 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg9 arg8 callkw15 kw14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hlg_11 hp_12 hp_13 hcall_0 hp_17 hlg_18 hp_19 hp_20 hp_21 hp_22 hlg_23 hp_24 hcall_1 hp_28
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }
  let rt8 := rt6
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__patch_object_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 k_2 k_3 arg0 g1 dv3 call5 g7 fn9 g12 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg9 arg8 callkw15 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 hp_13 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 hp_20 hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_28

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (k_1 : Val) (arg11 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (arg2 : Val) (call9 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__set_signature_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[11]? = some arg11) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) }) f "type" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "_get_signature_object" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg1, arg2, call5])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    ((call9 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (arg0) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt6 rt10 k_1 arg11 g1 arg1 g3 call5 g7 arg2 call9 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 hp_11 hlg_12 hcall_1 hp_16 hp_17 hp_18
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg11)) }
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__set_signature_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 k_1 arg11 g1 arg1 g3 call5 g7 arg2 call9 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 hp_18

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__setup_async_mock_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (rt2) f "asyncio" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19m.w19m_Lib_unittest_mock_py__setup_async_mock_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_AsyncMockMixin_reset_mock_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_AsyncMockMixin_reset_mock_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_CallableMixin___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_mock_check_sig" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_CallableMixin___call___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg1 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_MagicMock_reset_mock_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg1) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt4 cf2 arg1 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htre_4
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_MagicMock_reset_mock_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg1 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_4)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin_reset_mock_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin_reset_mock_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_1 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (callkw9 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin_wait_until_called_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_timeout_unset" (g1)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (g1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_mock_event" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "wait" (m6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (callkw9) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt10 k_1 arg1 g1 arg0 a4 m6 callkw9 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hga_4 hgm_5 hp_6 hcall_0 hp_10 htr_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_mock_py_ThreadingMixin_wait_until_called_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt10 rt12 k_1 arg1 g1 arg0 a4 m6 .null callkw9 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_TestResult_addError_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "getattr" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_TestResult_addError_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_TestResult_addFailure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "getattr" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_TestResult_addFailure_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (k_0 : Val) (arg0 : Val) (g1 : Val) (dv3 : Val) (call5 : Val) (fn7 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_failfast_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) f "wraps" (g1)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [dv3])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (ConcreteExtCall2 ext (call5) ((withSelf (fn7) [])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt4 rt6 rt8 rt9 rt11 k_0 arg0 g1 dv3 call5 fn7 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hp_3 hp_4 hcall_0 hp_8 hp_9 hp_10 hcall_1 hp_14 hp_15
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_result_py_failfast_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 k_0 arg0 g1 dv3 call5 fn7 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (dv1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_signals_py_removeHandler_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    ((dv1 : Val) = Val.none) →
    (ConcreteGlobalRead (rt2) f "_interrupt_handler" (g3)) →
    ((g3 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 k_1 arg0 dv1 g3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_unittest_signals_py_removeHandler_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_1 arg0 dv1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt15 : Rt) (rt16 : Rt) (rt18 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (res5 : Val) (arg0 : Val) (m12 : Val) (arg2 : Val) (call14 : Val) (intr17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_urllib_request_py_HTTPPasswordMgr__reduce_uri_with_scheme_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "urlsplit" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 26 (call3) (Val.int 1) (res5)) →
    (ConcreteTruthy (rt4) (res5) false) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt4) (.none) true) →
    (ConcreteMethodRead ({ rt4 with heap := (rt4).heap.push (.list ([.none] : List Val).toArray) }) (arg0) "reduce_uri" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt4 with heap := (rt4).heap.push (.list ([.none] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtListExtend ext (.ref (rt4).heap.size) (call14) (rt15) (rt16)) →
    (∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr (6) (.ref (rt4).heap.size) (rt16) (rt18) (intr17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (intr17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt4 rt15 rt16 rt18 g1 arg1 call3 res5 arg0 m12 arg2 call14 intr17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hbo_9 htr_10 hp_11 htr_12 hgm_13 hcall_1 hp_17 hle_18 hin_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := { rt10 with heap := (rt10).heap.push (.list ([.none] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_urllib_request_py_HTTPPasswordMgr__reduce_uri_with_scheme_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt16 rt18 g1 arg1 call3 res5 arg0 m12 .null arg2 call14 intr17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_18) (fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx (hin_19 fr))

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_urllib_request_py_ProxyHandler___init___code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 16 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 k_4 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_urllib_request_py_ProxyHandler___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers___delitem___code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_convert_string_type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers___delitem___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (.str "\r\n") "join" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hgme_0
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers___str___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_0)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers_get_all_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_convert_string_type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_headers_py_Headers_get_all_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_1 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_validate_py_validator_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 rt3 k_1 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_wsgiref_validate_py_validator_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_1 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (rt15 : Rt) (rt22 : Rt) (rt26 : Rt) (k_1 : Val) (k_4 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (res3 : Val) (call5 : Val) (fn7 : Val) (g10 : Val) (res12 : Val) (call14 : Val) (g18 : Val) (arg2 : Val) (callkw21 : Val) (g23 : Val) (call25 : Val) (kw20 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minicompat_py_defproperty_code k_1 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "_get_") (arg1) (res3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, res3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 1 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "hasattr" (g10)) →
    (ConcreteBinOp2 (rt9) 0 (.str "_set_") (arg1) (res12)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, res12])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    (ConcreteGlobalRead (rt15) f "property" (g18)) →
    (kwNames (k_4) (rt15) = .ok kw20 (rt15)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [call5, fn7, arg2])) (kw20) (rt15) (rt22) (callkw21)) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "setattr" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [arg0, arg1, callkw21])) ([]) (rt22) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt6 rt8 rt9 rt15 rt22 rt26 k_1 k_4 g1 arg0 arg1 res3 call5 fn7 g10 res12 call14 g18 arg2 callkw21 g23 call25 kw20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hbo_4 hcall_0 hp_8 hp_9 hp_10 hp_11 hp_12 hlg_13 hbo_14 hcall_1 hp_18 htr_19 hlg_20 hp_21 hcall_2 hp_25 hp_26 hlg_27 hcall_3 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt11 := rt9
  let rt13 := rt11
  let rt17 := rt15
  let rt19 := rt17
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minicompat_py_defproperty_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt13 rt15 rt17 rt19 rt22 rt24 rt26 k_1 k_4 g1 arg0 arg1 res3 call5 fn7 g10 res12 call14 g18 arg2 callkw21 g23 call25 kw20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minidom_py_Document_writexml_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[5]? = some arg5) →
    (7 < f.fast.size) →
    (ConcreteTruthyErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg5) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg5 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 htre_2
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minidom_py_Document_writexml_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg5 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_2)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minidom_py_Node_setUserData_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_user_data" (a2)) →
    (5 < f.fast.size) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) false) →
    ((arg2 : Val) = Val.none) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt arg0 a2 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hp_5 hct_6 hp_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_dom_minidom_py_Node_setUserData_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg0 a2 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6) hp_7 hp_8

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementPath_py_prepare_parent_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (fn1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 k_0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementPath_py_prepare_parent_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementTree_py_XMLID_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementTree_py_XMLID_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementTree_py_canonicalize_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    ((arg0 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "ValueError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 k_2 k_3 arg0 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xml_etree_ElementTree_py_canonicalize_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 arg0 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19n.w19n_Lib_xmlrpc_client_py_ExpatParser_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_parser" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 rt5 rt7 arg0 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hgae_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave19n.w19n_Lib_xmlrpc_client_py_ExpatParser_close_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg0 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard112_bridge_count : Nat := 75
def shard112_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard112_bridge_thm : shard112_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-112"
    pyFile := "Lib/threading.py"
    pyFns := ["libBridgesExt_shard_112"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (39 ok, 36 err; 50 pure, 25 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt112.lean"
    status := .proven
    prop := ``shard112_bridge_spec
    thm := some ``shard112_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt112
