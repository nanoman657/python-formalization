import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave17s
import PyLean.Bytecode.Wave17t
import PyLean.Bytecode.Wave17u
import PyLean.Bytecode.Wave17v
import PyLean.Bytecode.Wave17w

/-!
PyLean.Tier2.LibBridgesExt42 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 42, 72 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt42

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport___del___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pipe" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixReadPipeTransport___del___wp.2.1) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport___del___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pipe" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt k_2 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport___del___wp.2.1) P (concreteOM P) f rt rt1 k_2 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt15 : Rt) (rt22 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport__fatal_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "OSError" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead (rt6) (arg0) "_loop" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get_debug" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [])) ([]) (rt6) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) false) →
    (ConcreteMethodRead (rt15) (arg0) "_close" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [arg1])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt6 rt15 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 call14 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hcall_1 hp_14 htr_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport__fatal_error_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 k_1 g1 arg1 g3 call5 arg0 a10 m12 .null call14 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (rt18 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (g13 : Val) (g15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport_write_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytearray" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteGlobalRead (rt10) f "isinstance" (g13)) →
    (ConcreteGlobalRead (rt10) f "bytearray" (g15)) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [arg1, g15])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteTruthy (rt18) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt10 rt18 g1 arg1 g3 g5 g7 call9 g13 g15 call17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hlg_11 hcall_1 hp_15 htr_16 htr_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_asyncio_unix_events_py__UnixWritePipeTransport_write_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 g1 arg1 g3 g5 g7 call9 g13 g15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_clear_all_breaks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "breaks" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.str "There are no breakpoints") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_clear_all_breaks_wp.2.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (m11 : Val) (call13 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_dispatch_call_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "botframe" (a2)) →
    (a2 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stop_here" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteMethodRead (rt7) (arg0) "break_anywhere" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [arg1])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteMethodRead (rt14) (arg0) "disable_current_event" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt7 rt14 rt21 arg0 a2 m4 arg1 call6 m11 call13 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hcall_0 hp_8 htr_9 hgm_10 hcall_1 hp_14 htr_15 hgm_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_dispatch_call_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 arg0 a2 m4 .null arg1 call6 m11 .null call13 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a9 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_dispatch_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stop_here" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) false) →
    (ConcreteAttrRead (rt5) (arg0) "stopframe" (a9)) →
    (ConcreteTruthy (rt5) (a9) false) →
    (ConcreteAttrRead (rt5) (arg0) "trace_dispatch" (a13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (a13) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 a9 a13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 htr_7 hga_8 htr_9 hga_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_dispatch_exception_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 arg0 m2 .null arg1 call4 a9 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_is_skipped_module_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_is_skipped_module_wp.1) P (concreteOM P) f rt arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_set_trace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "enterframe" (a2)) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_set_trace_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (a5 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_set_until_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg2 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_set_stopinfo" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "f_lineno" (a5)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg1, arg2, arg1, a5])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt8 k_1 arg2 arg0 m2 arg1 a5 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hga_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py_Bdb_set_until_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt8 k_1 arg2 arg0 m2 .null arg1 a5 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_exception_callback_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "f_trace" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt arg1 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave17s.w17s_Lib_bdb_py__MonitoringTracer_exception_callback_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg1 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (k_1 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (callkw9 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_bpprint_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bpformat" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (kwNames (k_1) (rt7) = .ok kw8 (rt7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call6, arg1])) (kw8) (rt7) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt7 rt10 k_1 arg1 g1 arg0 m4 call6 callkw9 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8 hp_9 hcall_1 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_bdb_py_Breakpoint_bpprint_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt10 k_1 arg1 g1 arg0 m4 .null call6 callkw9 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_3 : Val) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_cmd_py_Cmd_parseline_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "strip" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt5) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.ref (rt5).heap.size) { { rt5 with heap := (rt5).heap.push (.tuple ([.none, .none, call4] : List Val).toArray) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.tuple ([.none, .none, call4] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt5 k_3 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_cmd_py_Cmd_parseline_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 k_3 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt20 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (m9 : Val) (a12 : Val) (call13 : Val) (arg2 : Val) (m16 : Val) (arg3 : Val) (callkw19 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveConsole_push_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (.str "\n") "join" (m9)) →
    (ConcreteAttrRead (rt7) (arg0) "buffer" (a12)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [a12])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 ≠ .none) →
    (ConcreteMethodRead (rt14) (arg0) "runsource" (m16)) →
    (kwNames (k_2) (rt14) = .ok kw18 (rt14)) →
    (ConcreteExtCall ext (m16) ((withSelf (.null) [call13, arg2, arg3])) (kw18) (rt14) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt20) (callkw19) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 28) f none rt = .ok (callkw19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 rt14 rt20 k_2 arg0 a2 m4 arg1 call6 m9 a12 call13 arg2 m16 arg3 callkw19 kw18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hgm_10 hga_11 hcall_1 hp_15 hp_16 hp_17 hgm_18 hp_19 hcall_2 hp_23 hp_24 htr_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt15 := rt14
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveConsole_push_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt11 rt14 rt15 rt20 rt22 k_2 arg0 a2 m4 .null arg1 call6 m9 .null a12 call13 arg2 m16 .null arg3 callkw19 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_25)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveInterpreter_runsource_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "compile" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.bool true) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 k_1 arg0 m2 arg1 arg2 arg3 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_code_py_InteractiveInterpreter_runsource_wp.1) P (concreteOMExt P ext) f rt rt1 rt5 k_1 arg0 m2 .null arg1 arg2 arg3 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt21 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (a14 : Val) (m18 : Val) (call20 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (ConcreteExtCall ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead (rt8) (sup7) "add_exception" (sa9)) →
    (ConcreteExtCall ext (sa9) ((withSelf (.null) [arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead (rt12) (arg0) "stop_on_exception" (a14)) →
    (ConcreteTruthy (rt12) (a14) false) →
    (ConcreteMethodRead (rt12) (arg0) "_decrement_pending_calls" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [])) ([]) (rt12) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt6 rt8 rt12 rt21 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 m18 call20 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13 hga_14 htr_15 hgm_16 hcall_2 hp_20
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures__base_py__AllCompletedWaiter_add_exception_wp.2.2) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt21 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a14 m18 .null call20 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_processes" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt k_1 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py_ProcessPoolExecutor__adjust_process_count_wp.2.1) P (concreteOM P) f rt rt1 k_1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt16 : Rt) (rt20 : Rt) (cf2 : Val) (g3 : Val) (arg2 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (dv13 : Val) (arg0 : Val) (sup15 : Val) (sa17 : Val) (arg1 : Val) (call19 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_CallItem" (g5)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg2, g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "super" (g11)) →
    (cellGet (cf2) (rt8) = .ok dv13 rt14) →
    (dv13 ≠ .null) →
    (ConcreteExtCall ext (g11) ((if (69 &&& 2 != 0) || (g11 == .cls "super") then [dv13, arg0] else [])) ([]) (rt14) (rt16) (sup15)) →
    (ConcreteAttrRead (rt16) (sup15) "_on_queue_feeder_error" (sa17)) →
    (ConcreteExtCall ext (sa17) ((withSelf (.null) [arg1, arg2])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt8 rt14 rt16 rt20 cf2 g3 arg2 g5 call7 g11 dv13 arg0 sup15 sa17 arg1 call19 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hlg_7 hcall_0 hp_11 htr_12 hlg_13 hp_14 hp_15 hcall_1 hga_17 hcall_2 hp_21
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_process_py__SafeQueue__on_queue_feeder_error_wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 cf2 g3 arg2 g5 call7 g11 dv13 arg0 sup15 sa17 arg1 call19 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 hp_15 (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_17) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_21

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (k_2 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_code k_1 k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_idle_semaphore" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "acquire" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [Val.int 0])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (callkw7) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt8 k_1 k_2 k_4 arg0 a2 m4 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hp_3 hcall_0 hp_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17t.w17t_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__adjust_thread_count_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt8 rt10 k_1 k_2 k_4 arg0 a2 m4 .null callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (arg1 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_Interpreter_exec_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_interpreters" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "exec" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_id" (a6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [a6, arg1, .bool true])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (callkw8 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt9 k_1 g1 a4 arg0 a6 arg1 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hga_4 hp_5 hcall_0 hp_9 hp_10 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters___init___py_Interpreter_exec_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 k_1 g1 a4 arg0 a6 arg1 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__crossinterp_py_resolve_unbound_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_UNBOUND_FLAG_TO_CONSTANT" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((g1)) ((arg0)) (res3)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNBOUND_REMOVE" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNBOUND_ERROR" (g7)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) (g7) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNBOUND" (g9)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) (g9) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNBOUND" (g11)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 22) f none rt = .ok (g11) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P f rt g1 arg0 res3 g5 g7 g9 g11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hlg_4 hp_5 hlg_6 hp_7 hlg_8 hp_9 hlg_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__crossinterp_py_resolve_unbound_wp.2.2.2.2.1) P (concreteOM P) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 arg0 res3 g5 g7 g9 g11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g1 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__crossinterp_py_serialize_unbound_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_UNBOUND_CONSTANT_TO_FLAG" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((g1)) ((arg0)) (res3)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res3] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([res3] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P f rt arg0 g1 res3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 hp_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__crossinterp_py_serialize_unbound_wp.1) P (concreteOM P) f rt rt2 rt4 arg0 g1 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_3) hp_4

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (cf2 : Val) (g3 : Val) (arg1 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (call13 : Val) (g15 : Val) (res17 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_Queue___new___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g5)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [arg1, g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "int" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [arg1])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "_known_queues" (g15)) →
    (ConcreteBinOp (rt14) 26 ((g15)) ((call13)) (res17)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (res17) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt8 rt14 cf2 g3 arg1 g5 call7 g11 call13 g15 res17 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hlg_11 hcall_1 hp_15 hp_16 hlg_17 hbo_18 hp_19
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_Queue___new___wp.2.1) P (concreteOMExt P ext) f rt rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 cf2 g3 arg1 g5 call7 g11 call13 g15 res17 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) hp_19

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (m4 : Val) (arg1 : Val) (arg4 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_Queue_put_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "put_nowait" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, arg4])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (callkw7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt8 k_1 arg2 arg0 m4 arg1 arg4 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hgm_5 hp_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_concurrent_interpreters__queues_py_Queue_put_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt8 k_1 arg2 arg0 m4 .null arg1 arg4 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) hp_6 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_5 : Val) (arg0 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_POINTER_code k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "c_void_p" (g1)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (g1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P f rt k_2 k_5 arg0 g1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_POINTER_wp.2.1) P (concreteOM P) f rt rt2 k_2 k_5 arg0 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt22 : Rt) (rt28 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (g23 : Val) (res25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_create_string_buffer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "int" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteGlobalRead (rt14) f "_sys" (g17)) →
    (ConcreteAttrRead (rt14) (g17) "audit" (a20)) →
    (ConcreteExtCall ext (a20) ((withSelf (.null) [.str "ctypes.create_string_buffer", .none, arg0])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "c_char" (g23)) →
    (ConcreteBinOp (rt22) 5 ((g23)) ((arg0)) (res25)) →
    (2 < f.fast.size) →
    (ConcreteExtCall ext (res25) ((withSelf (.null) [])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 33) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 rt14 rt22 rt28 g1 arg0 g3 call5 g9 g11 call13 g17 a20 call21 g23 res25 call27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15 hga_16 hcall_2 hp_20 hlg_21 hbo_22 hp_23 hcall_3 hp_27 hp_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_create_string_buffer_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 g1 arg0 g3 call5 g9 g11 call13 g17 a20 call21 g23 res25 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 hp_28

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt22 : Rt) (rt28 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (a20 : Val) (call21 : Val) (g23 : Val) (res25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_create_unicode_buffer_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "int" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteGlobalRead (rt14) f "_sys" (g17)) →
    (ConcreteAttrRead (rt14) (g17) "audit" (a20)) →
    (ConcreteExtCall ext (a20) ((withSelf (.null) [.str "ctypes.create_unicode_buffer", .none, arg0])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "c_wchar" (g23)) →
    (ConcreteBinOp (rt22) 5 ((g23)) ((arg0)) (res25)) →
    (2 < f.fast.size) →
    (ConcreteExtCall ext (res25) ((withSelf (.null) [])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 33) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 rt14 rt22 rt28 k_1 g1 arg0 g3 call5 g9 g11 call13 g17 a20 call21 g23 res25 call27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13 htr_14 hlg_15 hga_16 hcall_2 hp_20 hlg_21 hbo_22 hp_23 hcall_3 hp_27 hp_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt19 := rt18
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes___init___py_create_unicode_buffer_wp.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 k_1 g1 arg0 g3 call5 g9 g11 call13 g17 a20 call21 g23 res25 call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) hp_23 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_27 hp_28

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__endian_py__other_endian_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_OTHER_ENDIAN" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "getattr" (g9)) →
    (ConcreteGlobalRead (rt6) f "_OTHER_ENDIAN" (g11)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt6 rt14 g1 arg0 g3 call5 g9 g11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hlg_9 hcall_1 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes__endian_py__other_endian_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 g1 arg0 g3 call5 g9 g11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (callkw4 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_macholib_dyld_py_framework_find_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dyld_find" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1, arg2])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (callkw4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt5 k_1 g1 arg0 arg1 arg2 callkw4 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hp_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_ctypes_macholib_dyld_py_framework_find_wp.1) P (concreteOMExt P ext) f rt rt2 rt5 k_1 g1 arg0 arg1 arg2 callkw4 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17u.w17u_Lib_dis_py__try_compile_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "compile" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg1, .str "eval"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt4 g1 arg0 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave17u.w17u_Lib_dis_py__try_compile_wp.1) P (concreteOMExt P ext) f rt rt2 rt4 g1 arg0 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (k_1 : Val) (arg1 : Val) (a2 : Val) (arg0 : Val) (a6 : Val) (a8 : Val) (a10 : Val) (arg2 : Val) (arg3 : Val) (callkw12 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Bytecode_from_traceback_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tb_next" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tb_frame" (a6)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "f_code" (a8)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tb_lasti" (a10)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw11 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (arg0) ((withSelf (.null) [a8, a10, arg2, arg3])) (kw11) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt13 k_1 arg1 a2 arg0 a6 a8 a10 arg2 arg3 callkw12 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 htr_5 hga_6 hga_7 hga_8 hp_9 hcall_0 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Bytecode_from_traceback_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt9 rt13 k_1 arg1 a2 arg0 a6 a8 a10 arg2 arg3 callkw12 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Formatter_print_instruction_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "print_instruction_line" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead (rt5) (arg0) "show_caches" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 arg2 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hga_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py_Formatter_print_instruction_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 arg0 m2 .null arg1 arg2 call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_1 : Val) (k_2 : Val) (arg8 : Val) (arg7 : Val) (g1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (arg6 : Val) (callkw4 : Val) (g6 : Val) (arg4 : Val) (arg1 : Val) (callkw9 : Val) (kw3 : List String) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__disassemble_bytes_code k_1 k_2)) →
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
    (arg8 ≠ .none) →
    (arg7 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_instructions_bytes" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, arg2, arg3, arg5, arg6, arg7])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "print_instructions" (g6)) →
    (kwNames (k_2) (rt5) = .ok kw8 (rt5)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [callkw4, arg4, arg8, arg1])) (kw8) (rt5) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt5 rt10 k_1 k_2 arg8 arg7 g1 arg0 arg2 arg3 arg5 arg6 callkw4 g6 arg4 arg1 callkw9 kw3 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hlg_11 hp_12 hcall_0 hp_16 hp_17 hlg_18 hp_19 hcall_1 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__disassemble_bytes_wp.2.2.2) P (concreteOMExt P ext) f rt rt2 rt5 rt7 rt10 k_1 k_2 arg8 arg7 g1 arg0 arg2 arg3 arg5 arg6 callkw4 g6 arg4 arg1 callkw9 kw3 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) hp_19 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_23

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__get_code_array_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "co_code" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hga_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__get_code_array_wp.2.1) P (concreteOM P) f rt rt2 rt3 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__get_lineno_width_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (Val.int 0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt k_1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_dis_py__get_lineno_width_wp.1) P (concreteOM P) f rt k_1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestCase___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "type" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 1) != 0)) = true) →
    (ConcreteGlobalRead (rt8) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (g9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt8 g1 arg0 call3 g5 arg1 call7 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hcall_1 hp_11 hp_12 hlg_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestCase___eq___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 call3 g5 arg1 call7 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestFinder__from_module_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTestFinder__from_module_wp.1) P (concreteOM P) f rt arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTest___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "type" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 1) != 0)) = true) →
    (ConcreteGlobalRead (rt8) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (g9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt4 rt8 g1 arg0 call3 g5 arg1 call7 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hcall_1 hp_11 hp_12 hlg_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTest___eq___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 call3 g5 arg1 call7 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTest___lt___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DocTest" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (g9) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 g9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_DocTest___lt___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg1 g3 call5 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (g9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_Example___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "type" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 1) != 0)) = true) →
    (ConcreteGlobalRead (rt8) f "NotImplemented" (g9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (g9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt4 rt8 g1 arg0 call3 g5 arg1 call7 g9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hlg_7 hcall_1 hp_11 hp_12 hlg_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_Example___eq___wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 call3 g5 arg1 call7 g9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg3 : Val) (g1 : Val) (g3 : Val) (res5 : Val) (g7 : Val) (res9 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_OutputChecker__do_a_fancy_diff_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "REPORT_UDIFF" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "REPORT_CDIFF" (g3)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 7 ((g1)) ((g3)) (res5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "REPORT_NDIFF" (g7)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 7 ((res5)) ((g7)) (res9)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((arg3)) ((res9)) (res11)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 14) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt arg3 g1 g3 res5 g7 res9 res11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hbo_3 hlg_4 hbo_5 hbo_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py_OutputChecker__do_a_fancy_diff_wp.2.1) P (concreteOM P) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 arg3 g1 g3 res5 g7 res9 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_7)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (rt26 : Rt) (rt29 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg2 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (a12 : Val) (g13 : Val) (a16 : Val) (a18 : Val) (a20 : Val) (callkw22 : Val) (callkw25 : Val) (arg1 : Val) (callkw28 : Val) (kw21 : List String) (kw24 : List String) (kw27 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner__add_traceback_code k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "lineno" (a2)) →
    (a2 = .none) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "types" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "SimpleNamespace" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "types" (g7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "SimpleNamespace" (a10)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "globs" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "types" (g13)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "SimpleNamespace" (a16)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "filename" (a18)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) "name" (a20)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a16) ((withSelf (.null) [a18, a20])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (kwNames (k_2) (rt23) = .ok kw24 (rt23)) →
    (ConcreteExtCall ext (a10) ((withSelf (.null) [a12, callkw22])) (kw24) (rt23) (rt26) (callkw25)) →
    (rt26.pendingExc = .null) →
    (kwNames (k_3) (rt26) = .ok kw27 (rt26)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [callkw25, arg1, .int (-1), .none])) (kw27) (rt26) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 33) f none rt = .ok (callkw28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt23 rt26 rt29 k_1 k_2 k_3 arg2 a2 g3 a6 g7 a10 a12 g13 a16 a18 a20 callkw22 callkw25 arg1 callkw28 kw21 kw24 kw27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hp_4 hlg_5 hga_6 hlg_7 hga_8 hga_9 hlg_10 hga_11 hga_12 hga_13 hp_14 hcall_0 hp_18 hp_19 hcall_1 hp_23 hp_24 hcall_2 hp_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt15 := rt14
  let rt17 := rt15
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner__add_traceback_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt14 rt15 rt17 rt19 rt23 rt26 rt29 k_1 k_2 k_3 arg2 a2 g3 a6 g7 a10 a12 g13 a16 a18 a20 callkw22 callkw25 arg1 callkw28 kw21 kw24 kw27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_18 hp_19 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_23 hp_24 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_28

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt22 : Rt) (rt31 : Rt) (rt36 : Rt) (rt40 : Rt) (rt52 : Rt) (rt54 : Rt) (g1 : Val) (arg3 : Val) (a4 : Val) (call5 : Val) (res7 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (arg4 : Val) (a15 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (res23 : Val) (a26 : Val) (m28 : Val) (call30 : Val) (m33 : Val) (arg2 : Val) (call35 : Val) (g37 : Val) (call39 : Val) (a42 : Val) (m44 : Val) (a47 : Val) (m49 : Val) (call51 : Val) (call53 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner_report_failure_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_indent" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) "source" (a4)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteBinOp (rt6) 0 ((.str "Failed example:\n")) ((call5)) (res7)) →
    (ConcreteAttrRead (rt6) (arg0) "_checker" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "output_difference" (m12)) →
    (ConcreteAttrRead (rt6) (arg0) "optionflags" (a15)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [arg3, arg4, a15])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteMethodRead (rt17) (call16) "rstrip" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [.str "\n"])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp (rt22) 0 ((res7)) ((call21)) (res23)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead (rt22) (arg0) "_test_case" (a26)) →
    (ConcreteMethodRead (rt22) (a26) "failureException" (m28)) →
    (ConcreteExtCall ext (m28) ((withSelf (.null) [res23])) ([]) (rt22) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt31) (arg0) "_add_traceback" (m33)) →
    (ConcreteExtCall ext (m33) ((withSelf (.null) [.none, arg2, arg3])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt36) f "type" (g37)) →
    (ConcreteExtCall ext (g37) ((withSelf (.null) [call30])) ([]) (rt36) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteAttrRead ({ rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }) (arg0) "_test_result" (a42)) →
    (ConcreteMethodRead ({ rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }) (a42) "addSubTest" (m44)) →
    (ConcreteAttrRead ({ rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }) (arg0) "_test_case" (a47)) →
    (ConcreteMethodRead ({ rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }) (arg0) "_subTest" (m49)) →
    (ConcreteExtCall ext (m49) ((withSelf (.null) [])) ([]) ({ rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteExtCall ext (m44) ((withSelf (.null) [a47, call51, .ref (rt40).heap.size])) ([]) (rt52) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 51) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt6 rt17 rt22 rt31 rt36 rt40 rt52 rt54 g1 arg3 a4 call5 res7 arg0 a10 m12 arg4 a15 call16 m19 call21 res23 a26 m28 call30 m33 arg2 call35 g37 call39 a42 m44 a47 m49 call51 call53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hbo_10 hga_11 hgm_12 hga_13 hcall_1 hp_17 hgm_18 hcall_2 hp_22 hbo_23 hp_24 hga_25 hgm_26 hcall_3 hp_30 hp_31 hgm_32 hcall_4 hp_36 hp_37 hlg_38 hcall_5 hp_42 hp_43 hga_44 hgm_45 hga_46 hgm_47 hcall_6 hp_51 hcall_7 hp_55
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt18 := rt17
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt32 := rt31
  let rt38 := rt36
  let rt41 := { rt40 with heap := (rt40).heap.push (.tuple ([call39, call30, call35] : List Val).toArray) }
  let rt43 := rt41
  let rt46 := rt43
  let rt48 := rt46
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__DocTestCaseRunner_report_failure_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt11 rt14 rt17 rt18 rt22 rt24 rt25 rt27 rt31 rt32 rt36 rt38 rt40 rt41 rt43 rt46 rt48 rt52 rt54 g1 arg3 a4 call5 res7 arg0 a10 m12 .null arg4 a15 call16 m19 .null call21 res23 a26 m28 .null call30 m33 .null arg2 call35 g37 call39 a42 m44 .null a47 m49 .null call51 call53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) hp_24 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_36 hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall_methodParts hcall_5 _) (concreteExtCall_isFunction hcall_5 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_47) (concreteExtCall_methodParts hcall_6 _) (concreteExtCall_isFunction hcall_6 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_6) hp_51 (concreteExtCall_methodParts hcall_7 _) (concreteExtCall_isFunction hcall_7 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_7) hp_55

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__normalize_module_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "inspect" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "ismodule" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17v.w17v_Lib_doctest_py__normalize_module_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt19 : Rt) (k_3 : Val) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (m10 : Val) (call12 : Val) (g16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings___init___py_normalize_encoding_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bytes" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteMethodRead (rt6) (arg0) "isascii" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteGlobalRead (rt13) f "_normalize_encoding" (g16)) →
    (ConcreteExtCall ext (g16) ((withSelf (.null) [arg0])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt6 rt13 rt19 k_3 g1 arg0 g3 call5 m10 call12 g16 call18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hgm_8 hcall_1 hp_12 htr_13 hlg_14 hcall_2 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt13
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings___init___py_normalize_encoding_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt19 k_3 g1 arg0 g3 call5 m10 .null call12 g16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (k_3 : Val) (k_9 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (g6 : Val) (call8 : Val) (g10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings___init___py_search_function_code k_3 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_cache" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get" (m4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_unknown" (g6)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, g6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "_unknown" (g10)) →
    (((((if pyIs (rt9) (call8) (g10) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt9 k_3 k_9 g1 m4 arg0 g6 call8 g10 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings___init___py_search_function_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt9 rt11 k_3 k_9 g1 m4 .null arg0 g6 call8 g10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (callkw22 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_ascii_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "encode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "decode" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g19)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "ascii", a8, a12, g13, g15, g17, g19])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hlg_7 hlg_8 hlg_9 hp_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_ascii_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_base64_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "base64_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "base64_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "base64", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_base64_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_big5_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "big5", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_big5_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_big5hkscs_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "big5hkscs", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_big5hkscs_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_bz2_codec_py_IncrementalDecoder_decode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "decompressobj" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "decompress" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_bz2_codec_py_IncrementalDecoder_decode_wp.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_bz2_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bz2_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bz2_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "bz2", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_bz2_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt23 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (g13 : Val) (g15 : Val) (g17 : Val) (g19 : Val) (callkw22 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_charmap_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "encode" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g9)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "decode" (a12)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g15)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g19)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw21 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "charmap", a8, a12, g13, g15, g17, g19])) (kw21) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (callkw22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hga_3 hlg_4 hga_5 hlg_6 hlg_7 hlg_8 hlg_9 hp_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_charmap_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt23 k_1 g1 a4 g5 a8 g9 a12 g13 g15 g17 g19 callkw22 kw21
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp932_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "cp932", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp932_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp949_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "cp949", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp949_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp950_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "cp950", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_cp950_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jis_2004_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "euc_jis_2004", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jis_2004_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jisx0213_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "euc_jisx0213", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jisx0213_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jp_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "euc_jp", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_jp_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_kr_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "euc_kr", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_euc_kr_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gb18030_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "gb18030", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gb18030_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gb2312_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "gb2312", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gb2312_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gbk_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "gbk", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_gbk_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt19 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (g13 : Val) (g15 : Val) (callkw18 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_hex_codec_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hex_encode" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hex_decode" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalEncoder" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "IncrementalDecoder" (g11)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamWriter" (g13)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "StreamReader" (g15)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw17 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "hex", g5, g7, g9, g11, g13, g15, .bool false])) (kw17) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (callkw18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hlg_3 hlg_4 hlg_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_hex_codec_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt19 k_1 g1 a4 g5 g7 g9 g11 g13 g15 callkw18 kw17
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_12

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_hz_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "hz", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_hz_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_idna_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "idna", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_idna_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_1_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp_1", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_1_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_2004_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp_2004", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_2004_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_2_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp_2", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_2_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_3_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp_3", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_3_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_ext_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp_ext", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_ext_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt27 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a10 : Val) (g11 : Val) (call13 : Val) (a16 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (g23 : Val) (callkw26 : Val) (kw25 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_py_getregentry_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "codecs" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "CodecInfo" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Codec" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead (rt8) (call7) "encode" (a10)) →
    (ConcreteGlobalRead (rt8) f "Codec" (g11)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead (rt14) (call13) "decode" (a16)) →
    (ConcreteGlobalRead (rt14) f "IncrementalEncoder" (g17)) →
    (ConcreteGlobalRead (rt14) f "IncrementalDecoder" (g19)) →
    (ConcreteGlobalRead (rt14) f "StreamReader" (g21)) →
    (ConcreteGlobalRead (rt14) f "StreamWriter" (g23)) →
    (kwNames (k_1) (rt14) = .ok kw25 (rt14)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "iso2022_jp", a10, a16, g17, g19, g21, g23])) (kw25) (rt14) (rt27) (callkw26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt8 rt14 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hlg_2 hcall_0 hp_6 hga_7 hlg_8 hcall_1 hp_12 hga_13 hlg_14 hlg_15 hlg_16 hlg_17 hp_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt8
  let rt12 := rt9
  let rt15 := rt14
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave17w.w17w_Lib_encodings_iso2022_jp_py_getregentry_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt27 k_1 g1 a4 g5 call7 a10 g11 call13 a16 g17 g19 g21 g23 callkw26 kw25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) hp_18 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_22

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec)))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, b_71_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard42_bridge_count : Nat := 72
def shard42_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard42_bridge_thm : shard42_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-42"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["libBridgesExt_shard_42"]
    statement := "Concrete ObjModel bridges for 72 real Lib functions (14 pure concreteOM, 58 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt42.lean"
    status := .proven
    prop := ``shard42_bridge_spec
    thm := some ``shard42_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt42
