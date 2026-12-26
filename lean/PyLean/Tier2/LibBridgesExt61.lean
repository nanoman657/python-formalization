import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave10f
import PyLean.Bytecode.Wave10g
import PyLean.Bytecode.Wave10h
import PyLean.Bytecode.Wave10i
import PyLean.Bytecode.Wave10j

/-!
PyLean.Tier2.LibBridgesExt61 — Auto-generated ConcreteBridgeExt2 Shards (Shard 61, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt61

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__add_to_breaks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "breaks" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "setdefault" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteContains (rt7) (call6) (arg2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hct_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__add_to_breaks_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 arg0 a2 m4 .null arg1 call6 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__lineno_in_frame_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) "f_code" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 k_1 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__lineno_in_frame_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__set_trace_opcodes_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "trace_opcodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb__set_trace_opcodes_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_disable_current_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "backend" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_disable_current_event_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_break_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "canonic" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_break_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_breaks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "canonic" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_breaks_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (a7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_file_breaks_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "canonic" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "breaks" (a7)) →
    (ConcreteContains (rt5) (a7) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.ref (rt5).heap.size) { { rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 a7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hct_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_get_file_breaks_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 arg0 m2 .null arg1 call4 a7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_restart_events_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "backend" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_restart_events_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt15 : Rt) (rt20 : Rt) (arg2 : Val) (arg3 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (call13 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_runeval_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (arg2 ≠ .none) →
    (arg3 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reset" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "start_trace" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "eval" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1, arg2, arg3])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "quitting" (.bool true)) →
    (ConcreteMethodRead (rt15) (arg0) "stop_trace" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call13) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt5 rt10 rt14 rt15 rt20 arg2 arg3 arg0 m2 call4 m7 call9 g11 arg1 call13 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15 hlg_16 hcall_2 hp_20 hsa_21 hgm_22 hcall_3 hp_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_runeval_wp.2.2.2.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt15 rt16 rt20 arg2 arg3 arg0 m2 .null call4 m7 .null call9 g11 arg1 call13 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_set_quit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "botframe" (a2)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "stopframe" (a2)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "returnframe" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "quitting" (.bool true)) →
    (ConcreteMethodRead (rt5) (arg0) "stop_trace" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt3 rt4 rt5 rt10 arg0 a2 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hsa_2 hsa_3 hsa_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_set_quit_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt5 rt6 rt10 arg0 a2 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt19 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (sm6 : Val) (sself7 : Val) (sm9 : Val) (sself10 : Val) (call12 : Val) (a15 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_trace_dispatch_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "set_enterframe" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 1) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtLookupSpecial ext (call4) (specialName 0) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg0) "quitting" (a15)) →
    (ConcreteTruthy (rt13) (a15) true) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [.none, .none, .none])) ([]) (rt13) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt5 rt8 rt11 rt13 rt19 arg0 m2 arg1 call4 sm6 sself7 sm9 sself10 call12 a15 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hga_13 htr_14 hcall_2 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt14 := rt13
  let rt17 := rt14
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Bdb_trace_dispatch_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt11 rt13 rt14 rt17 rt19 arg0 m2 .null arg1 call4 sm6 sself7 sm9 sself10 call12 a15 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (cv3 : String) (cv7 : String) (cv11 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Breakpoint___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "number" (a2)) →
    (ConcreteExtStr ext (a2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (ConcreteAttrRead2 (rt4) (arg0) "file" (a6)) →
    (ConcreteExtStr ext (a6) (rt4) (rt8) (.str cv7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "line" (a10)) →
    (ConcreteExtStr ext (a10) (rt8) (rt12) (.str cv11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.str (String.join (([Val.str "breakpoint ", Val.str cv3, Val.str " at ", Val.str cv7, Val.str ":", Val.str cv11] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 rt8 rt12 arg0 a2 a6 a10 cv3 cv7 cv11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hst_2 hga_3 hst_4 hga_5 hst_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_Breakpoint___str___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 arg0 a2 a6 a10 cv3 cv7 cv11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_6)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_bar_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.str "bar(", arg0, .str ")"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteBinOp2 (rt4) 11 (arg0) (Val.int 2) (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (res5) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt4 g1 arg0 call3 res5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hbo_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_bar_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 call3 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_checkfuncname_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "funcname" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_bdb_py_checkfuncname_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10f.w10f_Lib_cmd_py_Cmd_onecmd_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "parseline" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10f.w10f_Lib_cmd_py_Cmd_onecmd_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (res6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_cmd_py_Cmd_default_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stdout" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "write" (m4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "*** Unknown syntax: %s\n") (arg1) (res6)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [res6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt9 arg0 a2 m4 arg1 res6 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hbo_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt3
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_cmd_py_Cmd_default_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 arg0 a2 m4 .null arg1 res6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt14 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (arg2 : Val) (arg3 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_InteractiveConsole___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "InteractiveInterpreter" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "__init__" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "filename" (arg2)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "local_exit" (arg3)) →
    (ConcreteMethodRead (rt9) (arg0) "resetbuffer" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt7 rt8 rt9 rt14 g1 m4 arg0 arg1 call6 arg2 arg3 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hsa_10 hsa_11 hgm_12 hcall_1 hp_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_InteractiveConsole___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt9 rt10 rt14 g1 m4 .null arg0 arg1 call6 arg2 arg3 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_Quitter___call___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "SystemExit" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_Quitter___call___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (arg0 : Val) (a2 : Val) (fmt3 : Val) (a6 : Val) (fmt7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_Quitter___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a2)) →
    (∀ sv, (a2) ≠ .str sv) →
    (ConcreteExtFormat ext (a2) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteAttrRead2 (rt4) (arg0) "eof" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.str (String.join (([Val.str "Use ", fmt3, Val.str " or ", fmt7, Val.str " to exit"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt4 rt8 arg0 a2 fmt3 a6 fmt7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hfm_3 hga_4 hp_5 hfm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_code_py_Quitter___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 arg0 a2 fmt3 a6 fmt7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (g1 : Val) (g3 : Val) (res5 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_codeop_py_Compile___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PyCF_DONT_IMPLY_DEDENT" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PyCF_ALLOW_INCOMPLETE_INPUT" (g3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 7 (g1) (g3) (res5)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "flags" (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt7 g1 g3 res5 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hbo_3 hsa_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_codeop_py_Compile___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 g1 g3 res5 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_6 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_codeop_py__maybe_compile_code k_5 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 k_5 k_6 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_codeop_py__maybe_compile_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_6 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_compression__common__streams_py_DecompressReader_read_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 k_3 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_compression__common__streams_py_DecompressReader_read_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_compression__common__streams_py_DecompressReader_seek_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "io" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_compression__common__streams_py_DecompressReader_seek_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_condition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future___repr___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_cancelled_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_condition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_cancelled_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_done_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_condition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_done_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (g13 : Val) (cmp15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_running_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_condition" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_state" (a12)) →
    (ConcreteGlobalRead (rt10) f "RUNNING" (g13)) →
    (ConcreteCompare 72 (a12) (g13) (cmp15)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt10) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (cmp15) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt8 rt10 rt18 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 cmp15 call17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 hlg_9 hcm_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_running_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt18 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g13 cmp15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_set_running_or_notify_cancel_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_condition" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_Future_set_running_or_notify_cancel_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt21 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (res13 : Val) (a17 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py__AllCompletedWaiter__decrement_pending_calls_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "num_pending_calls" (a12)) →
    (ConcreteBinOp2 (rt10) 23 (a12) (Val.int 1) (res13)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "num_pending_calls" (res13)) →
    (ConcreteAttrRead2 (rt15) (arg0) "num_pending_calls" (a17)) →
    (ConcreteTruthy (rt15) (a17) true) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt15) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt5 rt8 rt10 rt15 rt21 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 res13 a17 call20 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 hbo_9 hsa_10 hga_11 htr_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt15
  let rt19 := rt16
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py__AllCompletedWaiter__decrement_pending_calls_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt15 rt16 rt19 rt21 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 res13 a17 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_1 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py__create_and_install_waiters_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_AS_COMPLETED" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 k_0 k_1 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py__create_and_install_waiters_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_1 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_wait_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10g.w10g_Lib_concurrent_futures__base_py_wait_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures__base_py_Future__get_snapshot_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_state" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures__base_py_Future__get_snapshot_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt9 : Rt) (rt15 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g10 : Val) (a13 : Val) (call14 : Val) (a18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_interpreter_py_WorkerContext_initialize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "interp" (a2)) →
    (a2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "interpreters" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "create" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "interp" (call7)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "interpreters" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "create_queue" (a13)) →
    (ConcreteExtCall2 ext (a13) ((withSelf (.null) [Val.int 0])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "results" (call14)) →
    (ConcreteAttrRead2 (rt16) (arg0) "initdata" (a18)) →
    (ConcreteTruthy (rt16) (a18) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt8 rt9 rt15 rt16 arg0 a2 g3 a6 call7 g10 a13 call14 a18 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hga_4 hcall_0 hp_8 hsa_9 hp_10 hlg_11 hga_12 hcall_1 hp_16 hsa_17 hga_18 htr_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt11 := rt9
  let rt12 := rt11
  let rt17 := rt16
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_interpreter_py_WorkerContext_initialize_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt12 rt15 rt16 rt17 rt20 arg0 a2 g3 a6 call7 g10 a13 call14 a18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (k_11 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py_ProcessPoolExecutor___init___code k_5 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_check_system_limits" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 k_5 k_11 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py_ProcessPoolExecutor___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 k_11 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt17 : Rt) (rt20 : Rt) (m2 : Val) (g4 : Val) (g6 : Val) (arg1 : Val) (call8 : Val) (arg2 : Val) (call10 : Val) (call12 : Val) (arg0 : Val) (a16 : Val) (res18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ExceptionWithTraceback___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "format_exception" (g4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [call8, arg1, arg2])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "exc" (arg1)) →
    (ConcreteAttrRead2 (rt14) (arg0) "exc" (a16)) →
    (ConcreteAttrWrite (rt14) (rt17) (a16) "__traceback__" (.none)) →
    (ConcreteBinOp2 (rt17) 6 (.str "\n\"\"\"\n%s\"\"\"") (call12) (res18)) →
    (ConcreteAttrWrite (rt17) (rt20) (arg0) "tb" (res18)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt9 rt11 rt13 rt14 rt17 rt20 m2 g4 g6 arg1 call8 arg2 call10 call12 arg0 a16 res18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hlg_4 hlg_5 hcall_0 hp_9 hcall_1 hp_13 hcall_2 hp_17 hp_18 hsa_19 hga_20 hsa_21 hbo_22 hsa_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt7 := rt5
  let rt15 := rt14
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ExceptionWithTraceback___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 rt19 rt20 m2 .null g4 g6 arg1 call8 arg2 call10 call12 arg0 a16 res18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ExecutorManagerThread_shutdown_workers_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "get_n_children_alive" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ExecutorManagerThread_shutdown_workers_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ThreadWakeup_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_closed" (a12)) →
    (ConcreteTruthy (rt10) (a12) true) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt5 rt8 rt10 rt16 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 htr_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ThreadWakeup_close_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt16 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (a12 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ThreadWakeup_wakeup_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lock" (a2)) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (a2) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg0) "_closed" (a12)) →
    (ConcreteTruthy (rt10) (a12) true) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt5 rt8 rt10 rt16 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hga_8 htr_9 hcall_1 hp_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__ThreadWakeup_wakeup_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt11 rt14 rt16 arg0 a2 sm3 sself4 sm6 sself7 call9 a12 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__check_system_limits_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_system_limits_checked" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_process_py__check_system_limits_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_thread_py_ThreadPoolExecutor___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "min" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_thread_py_ThreadPoolExecutor___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__initializer_failed_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_shutdown_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_futures_thread_py_ThreadPoolExecutor__initializer_failed_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (fmt7 : Val) (a10 : Val) (fmt11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters___init___py_Interpreter___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (call3) "__name__" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "id" (a10)) →
    (∀ sv, (a10) ≠ .str sv) →
    (ConcreteExtFormat ext (a10) (.null) (rt8) (rt12) (fmt11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([fmt7, Val.str "(", fmt11, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt4 rt8 rt12 g1 arg0 call3 a6 fmt7 a10 fmt11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hp_7 hfm_8 hga_9 hp_10 hfm_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters___init___py_Interpreter___repr___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt12 g1 arg0 call3 a6 fmt7 a10 fmt11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters___init___py_get_main_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_interpreters" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters___init___py_get_main_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_UnboundItem___new___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Exception" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_UnboundItem___new___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (arg0 : Val) (a2 : Val) (fmt3 : Val) (a6 : Val) (fmt7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_UnboundItem___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_MODULE" (a2)) →
    (∀ sv, (a2) ≠ .str sv) →
    (ConcreteExtFormat ext (a2) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteAttrRead2 (rt4) (arg0) "_NAME" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.str (String.join (([fmt3, Val.str ".", fmt7] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt4 rt8 arg0 a2 fmt3 a6 fmt7 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hfm_3 hga_4 hp_5 hfm_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_UnboundItem___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 arg0 a2 fmt3 a6 fmt7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg0 : Val) (a2 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_classonly___set_name___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a2)) →
    (a2 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "name" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt3 arg0 a2 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hsa_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave10h.w10h_Lib_concurrent_interpreters__crossinterp_py_classonly___set_name___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (a6 : Val) (fmt7 : Val) (a10 : Val) (fmt11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_concurrent_interpreters__queues_py_Queue___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteAttrRead2 (rt4) (call3) "__name__" (a6)) →
    (∀ sv, (a6) ≠ .str sv) →
    (ConcreteExtFormat ext (a6) (.null) (rt4) (rt8) (fmt7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "id" (a10)) →
    (∀ sv, (a10) ≠ .str sv) →
    (ConcreteExtFormat ext (a10) (.null) (rt8) (rt12) (fmt11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([fmt7, Val.str "(", fmt11, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt4 rt8 rt12 g1 arg0 call3 a6 fmt7 a10 fmt11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hga_6 hp_7 hfm_8 hga_9 hp_10 hfm_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_concurrent_interpreters__queues_py_Queue___repr___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt12 g1 arg0 call3 a6 fmt7 a10 fmt11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (arg2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_concurrent_interpreters__queues_py_Queue__set_unbound_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_unbound"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (arg2 ≠ .none) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite ({ rt4 with heap := (rt4).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt7) (arg0) "_unbound" (.ref (rt4).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.ref (rt4).heap.size) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt4 rt7 g1 arg0 call3 arg2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 htr_8 hp_9 hp_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_concurrent_interpreters__queues_py_Queue__set_unbound_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 g1 arg0 call3 arg2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py__reduce_ex_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py__reduce_ex_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_add_extension_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_add_extension_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g7 : Val) (arg0 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_pickle_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "callable" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    (ConcreteGlobalRead (rt4) f "dispatch_table" (g7)) →
    (ConcreteSetItem (rt4) (rt9) (g7) (arg0) (arg1)) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt4 rt9 g1 arg1 call3 g7 arg0 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hsi_10 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_pickle_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 g1 arg1 call3 g7 arg0 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10) hp_11

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_remove_extension_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (3 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (rt2) f "_extension_registry" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 arg0 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_copyreg_py_remove_extension_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (g9 : Val) (a12 : Val) (res13 : Val) (res15 : Val) (res17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (a26 : Val) (res27 : Val) (res29 : Val) (res31 : Val) (res33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_CDLL___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_handle" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sys" (g9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g9) "maxsize" (a12)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (a12) (Val.int 2) (res13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res13) (Val.int 1) (res15)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (a8) (res15) (res17)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "id" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteGlobalRead (rt22) f "_sys" (g23)) →
    (ConcreteAttrRead2 (rt22) (g23) "maxsize" (a26)) →
    (ConcreteBinOp2 (rt22) 5 (a26) (Val.int 2) (res27)) →
    (ConcreteBinOp2 (rt22) 0 (res27) (Val.int 1) (res29)) →
    (ConcreteBinOp2 (rt22) 1 (call21) (res29) (res31)) →
    (ConcreteBinOp2 ({ rt22 with heap := (rt22).heap.push (.tuple ([a4, a6, res17, res31] : List Val).toArray) }) 6 (.str "<%s '%s', handle %x at %#x>") (.ref (rt22).heap.size) (res33)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (res33) { { rt22 with heap := (rt22).heap.push (.tuple ([a4, a6, res17, res31] : List Val).toArray) } with pyRecursionRemaining := ({ rt22 with heap := (rt22).heap.push (.tuple ([a4, a6, res17, res31] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt22 arg0 a2 a4 a6 a8 g9 a12 res13 res15 res17 g19 call21 g23 a26 res27 res29 res31 res33 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3 hga_4 hlg_5 hga_6 hbo_7 hbo_8 hbo_9 hlg_10 hcall_0 hp_14 hlg_15 hga_16 hbo_17 hbo_18 hbo_19 hbo_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt25 := rt24
  let rt28 := rt25
  let rt30 := rt28
  let rt32 := rt30
  let rt34 := { rt32 with heap := (rt32).heap.push (.tuple ([a4, a6, res17, res31] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_CDLL___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt32 rt34 arg0 a2 a4 a6 a8 g9 a12 res13 res15 res17 g19 call21 g23 a26 res27 res29 res31 res33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_LibraryLoader___getattr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_LibraryLoader___getattr___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (k_2 : Val) (k_3 : Val) (mod1 : Val) (m4 : Val) (callkw7 : Val) (arg1 : Val) (a10 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache___getitem___code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "_deprecated" (m4)) →
    (kwNames (k_2) (rt2) = .ok kw6 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "ctypes._pointer_type_cache", k_3])) (kw6) (rt2) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg1) "__pointer_type__" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (a10) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt8 k_2 k_3 mod1 m4 callkw7 arg1 a10 kw6 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hp_4 hcall_0 hp_8 hga_9
  let rt3 := rt2
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache___getitem___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt9 k_2 k_3 mod1 m4 .null callkw7 arg1 a10 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt9 : Rt) (k_2 : Val) (k_3 : Val) (mod1 : Val) (m4 : Val) (callkw7 : Val) (arg2 : Val) (arg1 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache___setitem___code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "_deprecated" (m4)) →
    (kwNames (k_2) (rt2) = .ok kw6 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "ctypes._pointer_type_cache", k_3])) (kw6) (rt2) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrWrite (rt8) (rt9) (arg1) "__pointer_type__" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt2 rt8 rt9 k_2 k_3 mod1 m4 callkw7 arg2 arg1 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgm_4 hp_5 hcall_0 hp_9 hsa_10
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache___setitem___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt9 k_2 k_3 mod1 m4 .null callkw7 arg2 arg1 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (k_2 : Val) (k_3 : Val) (mod1 : Val) (m4 : Val) (callkw7 : Val) (arg1 : Val) (a10 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache_get_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "_deprecated" (m4)) →
    (kwNames (k_2) (rt2) = .ok kw6 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "ctypes._pointer_type_cache", k_3])) (kw6) (rt2) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    (ConcreteAttrRead2 (rt8) (arg1) "__pointer_type__" (a10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (a10) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt2 rt8 k_2 k_3 mod1 m4 callkw7 arg1 a10 kw6 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hp_4 hcall_0 hp_8 hga_9
  let rt3 := rt2
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__PointerTypeCache_get_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt8 rt9 k_2 k_3 mod1 m4 .null callkw7 arg1 a10 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__reset_cache_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_pointer_type_cache_fallback" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py__reset_cache_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g7 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (cv5 : String) (cv16 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_c_char_p___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteGlobalRead (rt6) f "c_void_p" (g7)) →
    (ConcreteMethodRead (rt6) (g7) "from_buffer" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (call12) "value" (a15)) →
    (ConcreteExtStr ext (a15) (rt13) (rt17) (.str cv16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv16, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt6 rt13 rt17 arg0 a2 a4 g7 m10 call12 a15 cv5 cv16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hlg_4 hgm_5 hcall_0 hp_9 hga_10 hst_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_c_char_p___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt9 rt13 rt14 rt17 arg0 a2 a4 g7 m10 .null call12 a15 cv5 cv16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_11)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g7 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (cv5 : String) (cv16 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_c_wchar_p___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteGlobalRead (rt6) f "c_void_p" (g7)) →
    (ConcreteMethodRead (rt6) (g7) "from_buffer" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (call12) "value" (a15)) →
    (ConcreteExtStr ext (a15) (rt13) (rt17) (.str cv16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv16, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt6 rt13 rt17 arg0 a2 a4 g7 m10 call12 a15 cv5 cv16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hlg_4 hgm_5 hcall_0 hp_9 hga_10 hst_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes___init___py_c_wchar_p___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt9 rt13 rt14 rt17 arg0 a2 a4 g7 m10 .null call12 a15 cv5 cv16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_11)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes__aix_py_get_legacy_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "AIX_ABI" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes__aix_py_get_legacy_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes__layout_py_round_down_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 188 (arg0) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10i.w10i_Lib_ctypes__layout_py_round_down_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes__layout_py_padding_spec_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 58 (arg0) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes__layout_py_padding_spec_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes__layout_py_round_up_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 188 (arg0) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes__layout_py_round_up_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_19 : Val) (mod1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_util_py__findSoname_ldconfig_code k_19)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "struct" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt4) (mod1) "calcsize" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 7) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt2 rt4 k_19 mod1 ev3 h0 hc hip hst hown hrec hexc him_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_util_py__findSoname_ldconfig_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 k_19 mod1 ev3
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_2)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (k_14 : Val) (mod1 : Val) (impv3 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_util_py_test_code k_1 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "ctypes" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "cdll" (rt2) (rt4) (impv3)) →
    (0 < f.fast.size) →
    (ConcreteGlobalMiss (rt4) (rt6) f "os" (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 8 } (ev5) (rt6))
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 k_14 mod1 impv3 ev5 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hlge_4
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_util_py_test_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 k_14 mod1 impv3 ev5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (res1 : Val) (res3 : Val) (arg2 : Val) (res5 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_wintypes_py_RGB_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 3 (arg1) (Val.int 8) (res1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (res1) (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 3 (arg2) (Val.int 16) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (res5) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt arg0 arg1 res1 res3 arg2 res5 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hbo_4 hbo_5 hbo_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_wintypes_py_RGB_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 arg0 arg1 res1 res3 arg2 res5 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (cv5 : String) (cv9 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_wintypes_py_VARIANT_BOOL___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "value" (a8)) →
    (ConcreteExtRepr ext (a8) (rt6) (rt10) (.str cv9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv9, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt6 rt10 arg0 a2 a4 a8 cv5 cv9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hga_4 hrp_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_ctypes_wintypes_py_VARIANT_BOOL___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 arg0 a2 a4 a8 cv5 cv9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_5)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database___contains___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database___contains___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt20 : Rt) (rt21 : Rt) (rt26 : Rt) (rt31 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (arg2 : Val) (arg3 : Val) (cmp9 : Val) (res12 : Val) (res15 : Val) (res18 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_os" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "fsencode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_mode" (arg2)) →
    (ConcreteCompare 72 (arg3) (.str "r") (cmp9)) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "_readonly" (cmp9)) →
    (ConcreteBinOp2 (rt11) 0 (call6) (.bytes [46, 100, 105, 114]) (res12)) →
    (ConcreteAttrWrite (rt11) (rt14) (arg0) "_dirfile" (res12)) →
    (ConcreteBinOp2 (rt14) 0 (call6) (.bytes [46, 100, 97, 116]) (res15)) →
    (ConcreteAttrWrite (rt14) (rt17) (arg0) "_datfile" (res15)) →
    (ConcreteBinOp2 (rt17) 0 (call6) (.bytes [46, 98, 97, 107]) (res18)) →
    (ConcreteAttrWrite (rt17) (rt20) (arg0) "_bakfile" (res18)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "_index" (.none)) →
    (ConcreteMethodRead (rt21) (arg0) "_create" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg3])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (arg0) "_update" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [arg3])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt7 rt8 rt11 rt14 rt17 rt20 rt21 rt26 rt31 arg0 a2 m4 arg1 call6 arg2 arg3 cmp9 res12 res15 res18 m23 call25 m28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hsa_11 hcm_12 hsa_13 hbo_14 hsa_15 hbo_16 hsa_17 hbo_18 hsa_19 hsa_20 hgm_21 hcall_1 hp_25 hgm_26 hcall_2 hp_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt10 := rt8
  let rt13 := rt11
  let rt16 := rt14
  let rt19 := rt17
  let rt22 := rt21
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt11 rt13 rt14 rt16 rt17 rt19 rt20 rt21 rt22 rt26 rt27 rt31 arg0 a2 m4 .null arg1 call6 arg2 arg3 cmp9 res12 res15 res18 m23 .null call25 m28 .null call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt12 : Rt) (rt15 : Rt) (rt18 : Rt) (rt20 : Rt) (rt27 : Rt) (rt35 : Rt) (rt37 : Rt) (rt39 : Rt) (rt41 : Rt) (rt43 : Rt) (k_2 : Val) (arg2 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (g4 : Val) (a7 : Val) (a9 : Val) (callkw11 : Val) (sm13 : Val) (sself14 : Val) (sm16 : Val) (sself17 : Val) (call19 : Val) (m22 : Val) (a25 : Val) (call26 : Val) (m29 : Val) (m32 : Val) (call34 : Val) (call40 : Val) (call42 : Val) (cv36 : String) (cv38 : String) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database__addkey_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_index" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (arg1) (arg2)) →
    (ConcreteGlobalRead (rt3) f "_io" (g4)) →
    (ConcreteAttrRead2 (rt3) (g4) "open" (a7)) →
    (ConcreteAttrRead2 (rt3) (arg0) "_dirfile" (a9)) →
    (kwNames (k_2) (rt3) = .ok kw10 (rt3)) →
    (ConcreteExtCall2 ext (a7) ((withSelf (.null) [a9, .str "a", .str "Latin-1"])) (kw10) (rt3) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw11) (specialName 1) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtLookupSpecial ext (callkw11) (specialName 0) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt20) (arg0) "_chmod" (m22)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_dirfile" (a25)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [a25])) ([]) (rt20) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (call19) "write" (m29)) →
    (ConcreteMethodRead (rt27) (arg1) "decode" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.str "Latin-1"])) ([]) (rt27) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtRepr ext (call34) (rt35) (rt37) (.str cv36)) →
    (ConcreteExtRepr ext (arg2) (rt37) (rt39) (.str cv38)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str (String.join (([Val.str cv36, Val.str ", ", Val.str cv38, Val.str "\n"] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt39) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [.none, .none, .none])) ([]) (rt41) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 51) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt3 rt12 rt15 rt18 rt20 rt27 rt35 rt37 rt39 rt41 rt43 k_2 arg2 arg0 a2 arg1 g4 a7 a9 callkw11 sm13 sself14 sm16 sself17 call19 m22 a25 call26 m29 m32 call34 call40 call42 cv36 cv38 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hsi_4 hlg_5 hga_6 hga_7 hp_8 hcall_0 hp_12 hls_13 hls_14 hcall_1 hp_18 hp_19 hgm_20 hga_21 hcall_2 hp_25 hgm_26 hgm_27 hcall_3 hp_31 hrp_32 hrp_33 hcall_4 hp_37 hcall_5 hp_41
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt3
  let rt6 := rt5
  let rt8 := rt6
  let rt21 := rt20
  let rt24 := rt21
  let rt28 := rt27
  let rt31 := rt28
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database__addkey_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt12 rt15 rt18 rt20 rt21 rt24 rt27 rt28 rt31 rt35 rt37 rt39 rt41 rt43 k_2 arg2 arg0 a2 arg1 g4 a7 a9 callkw11 sm13 sself14 sm16 sself17 call19 m22 .null a25 call26 m29 .null m32 .null call34 call40 call42 cv36 cv38 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_32) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt14 : Rt) (rt16 : Rt) (rt21 : Rt) (rt26 : Rt) (rt28 : Rt) (rt32 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (sm9 : Val) (sself10 : Val) (sm12 : Val) (sself13 : Val) (call15 : Val) (m18 : Val) (arg1 : Val) (call20 : Val) (m23 : Val) (arg2 : Val) (call25 : Val) (call27 : Val) (g29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database__setval_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "open" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datfile" (a6)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a6, .str "rb+"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 1) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtLookupSpecial ext (call7) (specialName 0) (rt11) (rt14) (some (sm12, sself13))) →
    (ConcreteExtCall2 ext (sm12) ((withSelf (sself13) [])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt16) (call15) "seek" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg1])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteMethodRead (rt21) (call15) "write" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [arg2])) ([]) (rt21) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [.none, .none, .none])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "len" (g29)) →
    (ConcreteExtCall2 ext (g29) ((withSelf (.null) [arg2])) ([]) (rt28) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.ref (rt32).heap.size) { { rt32 with heap := (rt32).heap.push (.tuple ([arg1, call31] : List Val).toArray) } with pyRecursionRemaining := ({ rt32 with heap := (rt32).heap.push (.tuple ([arg1, call31] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt8 rt11 rt14 rt16 rt21 rt26 rt28 rt32 g1 a4 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 arg1 call20 m23 arg2 call25 call27 g29 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hga_5 hcall_0 hp_9 hls_10 hls_11 hcall_1 hp_15 hp_16 hgm_17 hcall_2 hp_21 hgm_22 hcall_3 hp_26 hcall_4 hp_30 hlg_31 hcall_5 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt17 := rt16
  let rt22 := rt21
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_dumb_py__Database__setval_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt11 rt14 rt16 rt17 rt21 rt22 rt26 rt28 rt30 rt32 g1 a4 arg0 a6 call7 sm9 sself10 sm12 sself13 call15 m18 .null arg1 call20 m23 .null arg2 call25 call27 g29 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (call21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_sqlite3_py__Database___len___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_execute" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "GET_SIZE" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt15) (call14) "fetchone" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp2 (rt22) 26 (call19) (Val.int 0) (res23)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (res23) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt7 rt10 rt13 rt15 rt20 rt22 arg0 m2 g4 call6 sm8 sself9 sm11 sself12 call14 m17 call19 call21 res23 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hp_19 hcall_3 hp_23 hbo_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt16 := rt15
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_sqlite3_py__Database___len___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt10 rt13 rt15 rt16 rt20 rt22 rt24 arg0 m2 .null g4 call6 sm8 sself9 sm11 sself12 call14 m17 .null call19 call21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_sqlite3_py__normalize_uri_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Path" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "absolute" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (call8) "as_uri" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt14) (call13) (.str "//") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt4 rt9 rt14 g1 arg0 call3 m6 call8 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hgm_12 hcall_2 hp_16 hp_17 hct_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dbm_sqlite3_py__normalize_uri_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 rt16 g1 arg0 call3 m6 .null call8 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 hp_17 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_18)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave10j.w10j_Lib_dis_py__deoptop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_all_opname" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (g1) (arg0) (res3)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "deoptmap" (g5)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) (res3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P f rt g1 arg0 res3 g5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hp_3 hlg_4 hct_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave10j.w10j_Lib_dis_py__deoptop_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 g1 arg0 res3 g5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard61_bridge_count : Nat := 75
def shard61_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard61_bridge_thm : shard61_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-61"
    pyFile := "Lib/bdb.py"
    pyFns := ["libBridgesExt_shard_61"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (37 ok, 38 err; 40 pure, 35 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt61.lean"
    status := .proven
    prop := ``shard61_bridge_spec
    thm := some ``shard61_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt61
