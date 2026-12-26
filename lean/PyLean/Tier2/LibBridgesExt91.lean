import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave17ax
import PyLean.Bytecode.Wave17ay
import PyLean.Bytecode.Wave17az
import PyLean.Bytecode.Wave17b

/-!
PyLean.Tier2.LibBridgesExt91 — Auto-generated ConcreteBridgeExt2 Shards (Shard 91, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt91

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (arg1 : Val) (arg0 : Val) (g4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_initfp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_file" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_convert" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_nchannels" (Val.int 0)) →
    (ConcreteGlobalRead (rt3) f "WAVE_FORMAT_PCM" (g4)) →
    (ConcreteAttrWrite (rt3) (rt6) (arg0) "_format" (g4)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "_sampwidth" (Val.int 0)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_framerate" (Val.int 0)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "_nframes" (Val.int 0)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_nframeswritten" (Val.int 0)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_datawritten" (Val.int 0)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_datalength" (Val.int 0)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_fact_sample_count_pos" (.none)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_headerwritten" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 39) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt1 rt2 rt3 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt14 arg1 arg0 g4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hlg_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13 hsa_14
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_initfp_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt14 arg1 arg0 g4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (arg1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setcomptype_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datawritten" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (k_2) (arg1) true) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (arg0) "_comptype" (arg1)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_compname" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt7 rt8 k_2 arg0 a2 arg1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hct_5 hsa_6 hsa_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setcomptype_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt7 rt8 k_2 arg0 a2 arg1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setformat_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_datawritten" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setformat_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setsampwidth_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_datawritten" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wave_py_Wave_write_setsampwidth_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_BaseBrowser___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "basename" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt1 rt2 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_BaseBrowser___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt10 : Rt) (rt21 : Rt) (rt22 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (g11 : Val) (a14 : Val) (m16 : Val) (a19 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_GenericBrowser___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite ({ rt9 with heap := (rt9).heap.push (.list ([.str "%s"] : List Val).toArray) }) (rt10) (arg0) "args" (.ref (rt9).heap.size)) →
    (ConcreteGlobalRead (rt10) f "os" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "path" (a14)) →
    (ConcreteMethodRead (rt10) (a14) "basename" (m16)) →
    (ConcreteAttrRead2 (rt10) (arg0) "name" (a19)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [a19])) ([]) (rt10) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "basename" (call20)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt6 rt9 rt10 rt21 rt22 k_1 g1 arg1 g3 call5 arg0 g11 a14 m16 a19 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hsa_9 hsa_10 hlg_11 hga_12 hgm_13 hga_14 hcall_1 hp_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_GenericBrowser___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt10 rt12 rt13 rt15 rt18 rt21 rt22 k_1 g1 arg1 g3 call5 arg0 g11 a14 m16 .null a19 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_open_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_tryorder" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_open_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt19 : Rt) (rt20 : Rt) (rt29 : Rt) (rt31 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (arg2 : Val) (g13 : Val) (arg0 : Val) (m16 : Val) (call18 : Val) (arg3 : Val) (g23 : Val) (m26 : Val) (call28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_register_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_tryorder" (g11)) →
    (g11 ≠ .none) →
    (ConcreteGlobalRead ({ rt10 with heap := (rt10).heap.push (.list ([arg1, arg2] : List Val).toArray) }) f "_browsers" (g13)) →
    (ConcreteMethodRead ({ rt10 with heap := (rt10).heap.push (.list ([arg1, arg2] : List Val).toArray) }) (arg0) "lower" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) ({ rt10 with heap := (rt10).heap.push (.list ([arg1, arg2] : List Val).toArray) }) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteSetItem (rt19) (rt20) (g13) (call18) (.ref (rt10).heap.size)) →
    (ConcreteTruthy (rt20) (arg3) true) →
    (ConcreteGlobalRead (rt20) f "_tryorder" (g23)) →
    (ConcreteMethodRead (rt20) (g23) "insert" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [Val.int 0, arg0])) ([]) (rt20) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt29) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt5 rt8 rt10 rt19 rt20 rt29 rt31 g1 sm3 sself4 sm6 sself7 call9 g11 arg1 arg2 g13 arg0 m16 call18 arg3 g23 m26 call28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hls_5 hls_6 hcall_0 hp_10 hlg_11 hp_12 hlg_13 hgm_14 hcall_1 hp_18 hsi_19 htr_20 hlg_21 hgm_22 hcall_2 hp_26 hcall_3 hp_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  let rt14 := { rt12 with heap := (rt12).heap.push (.list ([arg1, arg2] : List Val).toArray) }
  let rt15 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_webbrowser_py_register_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt12 rt14 rt15 rt19 rt20 rt22 rt24 rt25 rt29 rt31 g1 sm3 sself4 sm6 sself7 call9 g11 arg1 arg2 g13 arg0 m16 .null call18 arg3 g23 m26 .null call28 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_5) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler__validate_status_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_name_disallowed_re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler__validate_status_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "result" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, .str "close"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "result" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "headers" (.none)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "status" (.none)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "environ" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "bytes_sent" (Val.int 0)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "headers_sent" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt9 rt10 rt11 rt12 rt13 rt14 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 htr_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12 hsa_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_close_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt10 rt11 rt12 rt13 rt14 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt19 : Rt) (rt24 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (arg1 : Val) (res10 : Val) (res12 : Val) (res14 : Val) (a17 : Val) (call18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_log_exception_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "traceback" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "print_exception" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_stderr" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 0) (res10)) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 1) (res12)) →
    (ConcreteBinOp2 (rt9) 26 (arg1) (Val.int 2) (res14)) →
    (ConcreteAttrRead2 (rt9) (arg0) "traceback_limit" (a17)) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [res10, res12, res14, a17, call8])) ([]) (rt9) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call8) "flush" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt2 rt4 rt9 rt19 rt24 k_1 mod1 impv3 arg0 m6 call8 arg1 res10 res12 res14 a17 call18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hbo_12 hbo_13 hbo_14 hga_15 hcall_1 hp_19 hgm_20 hcall_2 hp_24 hp_25
  let rt5 := rt4
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_log_exception_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt16 rt19 rt20 rt24 k_1 mod1 impv3 arg0 m6 .null call8 arg1 res10 res12 res14 a17 call18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt9 : Rt) (rt11 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val) (g7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_set_content_length_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "TypeError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g5)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "NotImplementedError" (g7)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok () rt9) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))).heap.size) (rt9) = .ok true rt11) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt11) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt11)).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 rt9 rt11 ev1 g3 g5 g7 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hlg_2 hlg_3 hp_4 hp_5
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt6 := rt4
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_set_content_length_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt9 rt11 ev1 g3 g5 g7
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (rt24 : Rt) (rt25 : Rt) (rt28 : Rt) (rt31 : Rt) (rt36 : Rt) (rt37 : Rt) (rt40 : Rt) (rt43 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m10 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (m21 : Val) (call23 : Val) (a27 : Val) (a30 : Val) (m33 : Val) (call35 : Val) (a39 : Val) (a42 : Val) (a45 : Val) (a47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_setup_environ_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "os_environ" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "copy" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "environ" (call6)) →
    (ConcreteMethodRead (rt8) (arg0) "add_cgi_vars" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (arg0) "get_stdin" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteSetItem (rt18) (rt19) (call6) (.str "wsgi.input") (call17)) →
    (ConcreteMethodRead (rt19) (arg0) "get_stderr" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteSetItem (rt24) (rt25) (call6) (.str "wsgi.errors") (call23)) →
    (ConcreteAttrRead2 (rt25) (arg0) "wsgi_version" (a27)) →
    (ConcreteSetItem (rt25) (rt28) (call6) (.str "wsgi.version") (a27)) →
    (ConcreteAttrRead2 (rt28) (arg0) "wsgi_run_once" (a30)) →
    (ConcreteSetItem (rt28) (rt31) (call6) (.str "wsgi.run_once") (a30)) →
    (ConcreteMethodRead (rt31) (arg0) "get_scheme" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteSetItem (rt36) (rt37) (call6) (.str "wsgi.url_scheme") (call35)) →
    (ConcreteAttrRead2 (rt37) (arg0) "wsgi_multithread" (a39)) →
    (ConcreteSetItem (rt37) (rt40) (call6) (.str "wsgi.multithread") (a39)) →
    (ConcreteAttrRead2 (rt40) (arg0) "wsgi_multiprocess" (a42)) →
    (ConcreteSetItem (rt40) (rt43) (call6) (.str "wsgi.multiprocess") (a42)) →
    (ConcreteAttrRead2 (rt43) (arg0) "wsgi_file_wrapper" (a45)) →
    (a45 = .none) →
    (ConcreteAttrRead2 (rt43) (arg0) "origin_server" (a47)) →
    (ConcreteTruthy (rt43) (a47) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt7 rt8 rt13 rt18 rt19 rt24 rt25 rt28 rt31 rt36 rt37 rt40 rt43 arg0 a2 m4 call6 m10 call12 m15 call17 m21 call23 a27 a30 m33 call35 a39 a42 a45 a47 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hsa_8 hgm_9 hcall_1 hp_13 hgm_14 hcall_2 hp_18 hsi_19 hgm_20 hcall_3 hp_24 hsi_25 hga_26 hsi_27 hga_28 hsi_29 hgm_30 hcall_4 hp_34 hsi_35 hga_36 hsi_37 hga_38 hsi_39 hga_40 hp_41 hga_42 htr_43
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt8
  let rt14 := rt13
  let rt20 := rt19
  let rt26 := rt25
  let rt29 := rt28
  let rt32 := rt31
  let rt38 := rt37
  let rt41 := rt40
  let rt44 := rt43
  let rt46 := rt44
  let rt49 := rt46
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_BaseHandler_setup_environ_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt9 rt13 rt14 rt18 rt19 rt20 rt24 rt25 rt26 rt28 rt29 rt31 rt32 rt36 rt37 rt38 rt40 rt41 rt43 rt44 rt46 rt49 arg0 a2 m4 .null call6 m10 .null call12 m15 .null call17 m21 .null call23 a27 a30 m33 .null call35 a39 a42 a45 a47
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_29) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_34 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) hp_41 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_SimpleHandler___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "stdin" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "stdout" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "stderr" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "base_env" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "wsgi_multithread" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "wsgi_multiprocess" (arg6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg2 arg3 arg4 arg5 arg6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hsa_7 hsa_8 hsa_9 hsa_10 hsa_11 hsa_12
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_handlers_py_SimpleHandler___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 arg1 arg0 arg2 arg3 arg4 arg5 arg6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers___init___code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 k_2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt12 : Rt) (rt18 : Rt) (rt20 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (a3 : Val) (m5 : Val) (m8 : Val) (callkw11 : Val) (m14 : Val) (arg2 : Val) (callkw17 : Val) (call19 : Val) (kw10 : List String) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers___setitem___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteDelItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_headers" (a3)) →
    (ConcreteMethodRead (rt1) (a3) "append" (m5)) →
    (ConcreteMethodRead (rt1) (arg0) "_convert_string_type" (m8)) →
    (kwNames (k_1) (rt1) = .ok kw10 (rt1)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1, .bool true])) (kw10) (rt1) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (arg0) "_convert_string_type" (m14)) →
    (kwNames (k_1) (rt12) = .ok kw16 (rt12)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg2, .bool false])) (kw16) (rt12) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [.ref (rt18).heap.size])) ([]) ({ rt18 with heap := (rt18).heap.push (.tuple ([callkw11, callkw17] : List Val).toArray) }) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt1 rt12 rt18 rt20 k_1 arg0 arg1 a3 m5 m8 callkw11 m14 arg2 callkw17 call19 kw10 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hdi_3 hga_4 hgm_5 hgm_6 hp_7 hcall_0 hp_11 hgm_12 hp_13 hcall_1 hp_17 hcall_2 hp_21
  let rt2 := rt1
  let rt4 := rt2
  let rt7 := rt4
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers___setitem___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt7 rt12 rt13 rt18 rt20 k_1 arg0 arg1 a3 m5 .null m8 .null callkw11 m14 .null arg2 callkw17 call19 kw10 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers_get_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_convert_string_type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_headers_py_Headers_get_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt7 : Rt) (rt8 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (mp1 : Val) (arg0 : Val) (a6 : Val) (g9 : Val) (a12 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_simple_server_py_WSGIServer_setup_environ_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt2) (rt4) (arg0) "base_environ" (mp1)) →
    (ConcreteAttrRead2 (rt4) (arg0) "server_name" (a6)) →
    (ConcreteSetItem (rt4) (rt7) (mp1) (.str "SERVER_NAME") (a6)) →
    (ConcreteSetItem (rt7) (rt8) (mp1) (.str "GATEWAY_INTERFACE") (.str "CGI/1.1")) →
    (ConcreteGlobalRead (rt8) f "str" (g9)) →
    (ConcreteAttrRead2 (rt8) (arg0) "server_port" (a12)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [a12])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteSetItem (rt14) (rt15) (mp1) (.str "SERVER_PORT") (call13)) →
    (ConcreteSetItem (rt15) (rt16) (mp1) (.str "REMOTE_HOST") (.str "")) →
    (ConcreteSetItem (rt16) (rt17) (mp1) (.str "CONTENT_LENGTH") (.str "")) →
    (ConcreteSetItem (rt17) (rt18) (mp1) (.str "SCRIPT_NAME") (.str "")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt2 rt4 rt7 rt8 rt14 rt15 rt16 rt17 rt18 mp1 arg0 a6 g9 a12 call13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hsa_4 hga_5 hsi_6 hsi_7 hlg_8 hga_9 hcall_0 hp_13 hsi_14 hsi_15 hsi_16 hsi_17
  let rt3 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_simple_server_py_WSGIServer_setup_environ_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt5 rt7 rt8 rt10 rt11 rt14 rt15 rt16 rt17 rt18 mp1 arg0 a6 g9 a12 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_6) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_14) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_15) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_16) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_17)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt6 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (g3 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_util_py_FileWrapper___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "filelike" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "blksize" (arg2)) →
    (ConcreteGlobalRead (rt2) f "hasattr" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1, .str "close"])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt1 rt2 rt6 arg1 arg0 arg2 g3 call5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hsa_4 hlg_5 hcall_0 hp_9 htr_10
  let rt4 := rt2
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_util_py_FileWrapper___init___wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 arg1 arg0 arg2 g3 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (k_4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_util_py_guess_scheme_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "HTTPS"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteContains (rt5) (k_4) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.str "https") { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt5 k_4 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hct_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave17ax.w17ax_Lib_wsgiref_util_py_guess_scheme_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 k_4 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt13 : Rt) (rt24 : Rt) (rt29 : Rt) (k_3 : Val) (k_14 : Val) (arg0 : Val) (res1 : Val) (res3 : Val) (mod5 : Val) (impv7 : Val) (m10 : Val) (call12 : Val) (res16 : Val) (res18 : Val) (m21 : Val) (call23 : Val) (callkw28 : Val) (res30 : Val) (kw27 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_util_py_application_uri_code k_3 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg0) (.str "wsgi.url_scheme") (res1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res1) (.str "://") (res3)) →
    (1 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "urllib.parse" (k_3) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (mod5)) →
    (ConcreteExtIsLazyImport ext (mod5) (rt6) (rt6) false) →
    (ConcreteExtImportFrom ext (mod5) "quote" (rt6) (rt8) (impv7)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt8) (arg0) "get" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str "HTTP_HOST"])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteTruthy (rt13) (call12) true) →
    (ConcreteBinOp2 (rt13) 26 (arg0) (.str "HTTP_HOST") (res16)) →
    (ConcreteBinOp2 (rt13) 13 (res3) (res16) (res18)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt13) (arg0) "get" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "SCRIPT_NAME"])) ([]) (rt13) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteTruthy (rt24) (call23) true) →
    (kwNames (k_14) (rt24) = .ok kw27 (rt24)) →
    (ConcreteExtCall2 ext (impv7) ((withSelf (.null) [call23, .str "latin1"])) (kw27) (rt24) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    (ConcreteBinOp2 (rt29) 13 (res18) (callkw28) (res30)) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (res30) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt6 rt8 rt13 rt24 rt29 k_3 k_14 arg0 res1 res3 mod5 impv7 m10 call12 res16 res18 m21 call23 callkw28 res30 kw27 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hbo_2 hp_3 him_4 hlz_5 hif_6 hp_7 hgm_8 hcall_0 hp_12 htr_13 hbo_14 hbo_15 hp_16 hgm_17 hcall_1 hp_21 htr_22 hp_23 hcall_2 hp_27 hbo_28 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt9 := rt8
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt20 := rt19
  let rt26 := rt24
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_util_py_application_uri_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt19 rt20 rt24 rt26 rt29 rt31 k_3 k_14 arg0 res1 res3 mod5 impv7 m10 .null call12 res16 res18 m21 .null call23 callkw28 res30 kw27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_5) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_6) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_InputWrapper_readlines_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "assert_" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_InputWrapper_readlines_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (g2 : Val) (call4 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "original_iterator" (arg1)) →
    (ConcreteGlobalRead (rt1) f "iter" (g2)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [arg1])) ([]) (rt1) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "iterator" (call4)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "closed" (.bool false)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "check_start_response" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt1 rt5 rt6 rt7 rt8 arg1 arg0 g2 call4 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hlg_4 hcall_0 hp_8 hsa_9 hsa_10 hsa_11
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt7 rt8 arg1 arg0 g2 call4 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper___next___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "assert_" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper___next___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt7 : Rt) (arg0 : Val) (g2 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "closed" (.bool true)) →
    (ConcreteGlobalRead (rt1) f "hasattr" (g2)) →
    (ConcreteAttrRead2 (rt1) (arg0) "original_iterator" (a5)) →
    (ConcreteExtCall2 ext (g2) ((withSelf (.null) [a5, .str "close"])) ([]) (rt1) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt1 rt7 arg0 g2 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hlg_2 hga_3 hcall_0 hp_7 htr_8
  let rt3 := rt1
  let rt4 := rt3
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_IteratorWrapper_close_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt7 rt9 arg0 g2 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_check_content_type_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "check_string_type" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_5 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_wsgiref_validate_py_check_content_type_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_5 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ElementInfo_getAttributeType_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_attr_info" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ElementInfo_getAttributeType_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ElementInfo_isId_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_attr_info" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ElementInfo_isId_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt9 : Rt) (rt10 : Rt) (rt15 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (a5 : Val) (g7 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_options" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "_options" (a3)) →
    (ConcreteAttrRead2 (rt1) (a3) "filter" (a5)) →
    (a5 = .none) →
    (ConcreteAttrWrite (rt1) (rt6) (arg0) "_filter" (.none)) →
    (ConcreteGlobalRead (rt6) f "id" (g7)) →
    (ConcreteAttrWrite (rt6) (rt9) (arg0) "_finish_start_element" (g7)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_parser" (.none)) →
    (ConcreteMethodRead (rt10) (arg0) "reset" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt1 rt6 rt9 rt10 rt15 arg1 arg0 a3 a5 g7 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsa_3 hga_4 hga_5 hp_6 hsa_7 hlg_8 hsa_9 hsa_10 hgm_11 hcall_0 hp_15
  let rt2 := rt1
  let rt4 := rt2
  let rt8 := rt6
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder___init___wp.2.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt15 arg1 arg0 a3 a5 g7 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_cdata_section_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_cdata" (.bool false)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_cdata_continue" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_cdata_section_handler_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_cdata_section_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_cdata" (.bool true)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_cdata_continue" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt1 rt2 arg0 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_cdata_section_handler_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (arg0 : Val) (arg1 : Val) (a4 : Val) (a6 : Val) (a9 : Val) (a12 : Val) (a15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_FilterCrutch___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_level" (Val.int 0)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_builder" (arg1)) →
    (ConcreteAttrRead2 (rt2) (arg1) "_parser" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt2) (a4) "StartElementHandler" (a6)) →
    (ConcreteAttrWrite (rt2) (rt7) (arg0) "_old_start" (a6)) →
    (ConcreteAttrRead2 (rt7) (a4) "EndElementHandler" (a9)) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_old_end" (a9)) →
    (ConcreteAttrRead2 (rt10) (arg0) "start_element_handler" (a12)) →
    (ConcreteAttrWrite (rt10) (rt13) (a4) "StartElementHandler" (a12)) →
    (ConcreteAttrRead2 (rt13) (arg0) "end_element_handler" (a15)) →
    (ConcreteAttrWrite (rt13) (rt16) (a4) "EndElementHandler" (a15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt1 rt2 rt7 rt10 rt13 rt16 arg0 arg1 a4 a6 a9 a12 a15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hga_4 hp_5 hga_6 hsa_7 hga_8 hsa_9 hga_10 hsa_11 hga_12 hsa_13
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt7
  let rt11 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_FilterCrutch___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt7 rt8 rt10 rt11 rt13 rt14 rt16 arg0 arg1 a4 a6 a9 a12 a15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_Rejecter___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "FilterCrutch" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_expatbuilder_py_Rejecter___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minicompat_py_NodeList___setstate___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) (k_1) (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt1 k_1 arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hsi_3
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minicompat_py_NodeList___setstate___wp.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 k_1 arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_3)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt9 : Rt) (rt10 : Rt) (rt19 : Rt) (rt21 : Rt) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (g6 : Val) (call8 : Val) (a12 : Val) (m14 : Val) (g16 : Val) (call18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Attr___init___code)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "ownerElement" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "ownerDocument" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_name" (arg1)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "namespaceURI" (arg2)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_prefix" (arg4)) →
    (arg3 = .none) →
    (ConcreteGlobalRead (rt5) f "NodeList" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "childNodes" (call8)) →
    (ConcreteAttrRead2 (rt10) (arg0) "childNodes" (a12)) →
    (ConcreteMethodRead (rt10) (a12) "append" (m14)) →
    (ConcreteGlobalRead (rt10) f "Text" (g16)) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [])) ([]) (rt10) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt9 rt10 rt19 rt21 arg0 arg1 arg2 arg4 arg3 g6 call8 a12 m14 g16 call18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hsa_5 hsa_6 hsa_7 hsa_8 hsa_9 hp_10 hlg_11 hcall_0 hp_15 hsa_16 hga_17 hgm_18 hlg_19 hcall_1 hp_23 hcall_2 hp_27
  let rt7 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt17 := rt13
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Attr___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt9 rt10 rt11 rt13 rt17 rt19 rt21 arg0 arg1 arg2 arg4 arg3 g6 call8 a12 m14 .null g16 call18 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt13 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (a11 : Val) (a15 : Val) (g16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_removeChild_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "childNodes" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "remove" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg1) "nextSibling" (a9)) →
    (a9 = .none) →
    (ConcreteAttrRead2 (rt7) (arg1) "previousSibling" (a11)) →
    (a11 = .none) →
    (ConcreteAttrWrite (rt7) (rt12) (arg1) "nextSibling" (.none)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg1) "previousSibling" (.none)) →
    (ConcreteAttrRead2 (rt13) (arg1) "nodeType" (a15)) →
    (ConcreteGlobalRead (rt13) f "_nodeTypes_with_children" (g16)) →
    (ConcreteContains (rt13) (g16) (a15) false) →
    (ConcreteAttrWrite (rt13) (rt20) (arg1) "parentNode" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (arg1) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt7 rt12 rt13 rt20 arg0 a2 m4 arg1 call6 a9 a11 a15 g16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hga_8 hp_9 hga_10 hp_11 hsa_12 hsa_13 hga_14 hlg_15 hct_16 hsa_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt14 := rt13
  let rt17 := rt14
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_removeChild_wp.2.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt12 rt13 rt14 rt17 rt19 rt20 arg0 a2 m4 .null arg1 call6 a9 a11 a15 g16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_toprettyxml_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (arg3 = .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "io" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 k_3 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_toprettyxml_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt7 : Rt) (rt8 : Rt) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_unlink_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "parentNode" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "ownerDocument" (.none)) →
    (ConcreteAttrRead2 (rt2) (arg0) "childNodes" (a4)) →
    (ConcreteTruthy (rt2) (a4) false) →
    (ConcreteAttrWrite (rt2) (rt7) (arg0) "previousSibling" (.none)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "nextSibling" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt1 rt2 rt7 rt8 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hga_3 htr_4 hsa_5 hsa_6
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py_Node_unlink_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt6 rt7 rt8 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py__get_elements_by_tagName_helper_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "childNodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py__get_elements_by_tagName_helper_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py__get_elements_by_tagName_ns_helper_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "childNodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17ay.w17ay_Lib_xml_dom_minidom_py__get_elements_by_tagName_ns_helper_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr__set_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_name" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "ownerElement" (a3)) →
    (a3 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt1 arg1 arg0 a3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hp_4
  let rt2 := rt1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr__set_name_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 arg1 arg0 a3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt6 : Rt) (rt13 : Rt) (arg1 : Val) (arg0 : Val) (a3 : Val) (res4 : Val) (a8 : Val) (a10 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr__set_value_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_value" (arg1)) →
    (ConcreteAttrRead2 (rt1) (arg0) "childNodes" (a3)) →
    (ConcreteBinOp2 (rt1) 26 (a3) (Val.int 0) (res4)) →
    (ConcreteAttrWrite (rt1) (rt6) (res4) "data" (arg1)) →
    (ConcreteAttrRead2 (rt6) (arg0) "ownerElement" (a8)) →
    (a8 = .none) →
    (ConcreteAttrRead2 (rt6) (arg0) "childNodes" (a10)) →
    (ConcreteBinOp2 (rt6) 26 (a10) (Val.int 0) (res11)) →
    (ConcreteAttrWrite (rt6) (rt13) (res11) "data" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt1 rt6 rt13 arg1 arg0 a3 res4 a8 a10 res11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hga_3 hbo_4 hsa_5 hga_6 hp_7 hga_8 hbo_9 hsa_10
  let rt2 := rt1
  let rt5 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr__set_value_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt5 rt6 rt7 rt9 rt12 rt13 arg1 arg0 a3 res4 a8 a10 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr_unlink_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "ownerElement" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Attr_unlink_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (g6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_CharacterData___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "ownerDocument" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "parentNode" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "previousSibling" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "nextSibling" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_data" (.str "")) →
    (ConcreteGlobalRead (rt5) f "Node" (g6)) →
    (ConcreteMethodRead (rt5) (g6) "__init__" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg0])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt12 arg0 g6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hsa_5 hlg_6 hgm_7 hcall_0 hp_11
  let rt7 := rt5
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_CharacterData___init___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt7 rt8 rt12 arg0 g6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Document__get_documentElement_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "childNodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Document__get_documentElement_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Document_removeChild_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "childNodes" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "remove" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg1) "nextSibling" (.none)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg1) "previousSibling" (.none)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg1) "parentNode" (.none)) →
    (ConcreteAttrRead2 (rt10) (arg0) "documentElement" (a12)) →
    (((((if pyIs (rt10) (a12) (arg1) then 1 else 0) ^^^ 0) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (arg1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 rt8 rt9 rt10 arg0 a2 m4 arg1 call6 a12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hsa_8 hsa_9 hsa_10 hga_11 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Document_removeChild_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt9 rt10 rt11 arg0 a2 m4 .null arg1 call6 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt18 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (g7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (a17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_removeAttributeNode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_attrs" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (a4) (res5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_clear_id_cache" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg1) "unlink" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "ownerDocument" (a17)) →
    (ConcreteAttrWrite (rt15) (rt18) (arg1) "ownerDocument" (a17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (arg1) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt10 rt15 rt18 arg1 arg0 a2 a4 res5 g7 call9 m12 call14 a17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hga_4 hbo_5 hlg_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15 hga_16 hsa_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt10
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_removeAttributeNode_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt11 rt15 rt16 rt18 arg1 arg0 a2 a4 res5 g7 call9 m12 .null call14 a17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_setAttributeNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_nssplit" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_setAttributeNS_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt4 : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_unlink_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_attrs" (a2)) →
    (a2 = .none) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "_attrs" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_attrsNS" (.none)) →
    (ConcreteGlobalRead (rt4) f "Node" (g5)) →
    (ConcreteMethodRead (rt4) (g5) "unlink" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt3 rt4 rt11 arg0 a2 g5 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hsa_3 hsa_4 hlg_5 hgm_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_Element_unlink_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt7 rt11 arg0 a2 g5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt18 : Rt) (rt23 : Rt) (rt27 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (a15 : Val) (a17 : Val) (a20 : Val) (a22 : Val) (g24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_removeNamedItemNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getNamedItemNS" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (call4 ≠ .none) →
    (ConcreteGlobalRead (rt5) f "_clear_id_cache" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_ownerElement" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "_attrsNS" (a13)) →
    (ConcreteAttrRead2 (rt11) (call4) "namespaceURI" (a15)) →
    (ConcreteAttrRead2 (rt11) (call4) "localName" (a17)) →
    (ConcreteDelItem ({ rt11 with heap := (rt11).heap.push (.tuple ([a15, a17] : List Val).toArray) }) (rt18) (a13) (.ref (rt11).heap.size)) →
    (ConcreteAttrRead2 (rt18) (arg0) "_attrs" (a20)) →
    (ConcreteAttrRead2 (rt18) (call4) "nodeName" (a22)) →
    (ConcreteDelItem (rt18) (rt23) (a20) (a22)) →
    (ConcreteGlobalRead (rt23) f "hasattr" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [call4, .str "ownerElement"])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call4) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt5 rt11 rt18 rt23 rt27 arg0 m2 arg1 arg2 call4 g6 a9 call10 a13 a15 a17 a20 a22 g24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hlg_10 hga_11 hcall_1 hp_15 hga_16 hga_17 hga_18 hdi_19 hga_20 hga_21 hdi_22 hlg_23 hcall_2 hp_27 htr_28
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt16 := rt14
  let rt19 := rt18
  let rt21 := rt19
  let rt25 := rt23
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_removeNamedItemNS_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt18 rt19 rt21 rt23 rt25 rt27 rt29 arg0 m2 .null arg1 arg2 call4 g6 a9 call10 a13 a15 a17 a20 a22 g24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt11 : Rt) (rt16 : Rt) (rt23 : Rt) (rt27 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (call10 : Val) (a13 : Val) (a15 : Val) (a18 : Val) (a20 : Val) (a22 : Val) (g24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_removeNamedItem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getNamedItem" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (call4 ≠ .none) →
    (ConcreteGlobalRead (rt5) f "_clear_id_cache" (g6)) →
    (ConcreteAttrRead2 (rt5) (arg0) "_ownerElement" (a9)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [a9])) ([]) (rt5) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "_attrs" (a13)) →
    (ConcreteAttrRead2 (rt11) (call4) "nodeName" (a15)) →
    (ConcreteDelItem (rt11) (rt16) (a13) (a15)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_attrsNS" (a18)) →
    (ConcreteAttrRead2 (rt16) (call4) "namespaceURI" (a20)) →
    (ConcreteAttrRead2 (rt16) (call4) "localName" (a22)) →
    (ConcreteDelItem ({ rt16 with heap := (rt16).heap.push (.tuple ([a20, a22] : List Val).toArray) }) (rt23) (a18) (.ref (rt16).heap.size)) →
    (ConcreteGlobalRead (rt23) f "hasattr" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [call4, .str "ownerElement"])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (call4) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt5 rt11 rt16 rt23 rt27 arg0 m2 arg1 call4 g6 a9 call10 a13 a15 a18 a20 a22 g24 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 hlg_9 hga_10 hcall_1 hp_14 hga_15 hga_16 hdi_17 hga_18 hga_19 hga_20 hdi_21 hlg_22 hcall_2 hp_26 htr_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt12 := rt11
  let rt14 := rt12
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt25 := rt23
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_removeNamedItem_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt11 rt12 rt14 rt16 rt17 rt19 rt21 rt23 rt25 rt27 rt29 arg0 m2 .null arg1 call4 g6 a9 call10 a13 a15 a18 a20 a22 g24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt24 : Rt) (rt31 : Rt) (rt34 : Rt) (rt40 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (m12 : Val) (a15 : Val) (call16 : Val) (a21 : Val) (a23 : Val) (a26 : Val) (a28 : Val) (a30 : Val) (a33 : Val) (g35 : Val) (a38 : Val) (call39 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_setNamedItem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Attr" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg0) "_attrs" (a10)) →
    (ConcreteMethodRead (rt6) (a10) "get" (m12)) →
    (ConcreteAttrRead2 (rt6) (arg1) "name" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteAttrRead2 (rt17) (arg0) "_attrs" (a21)) →
    (ConcreteAttrRead2 (rt17) (arg1) "name" (a23)) →
    (ConcreteSetItem (rt17) (rt24) (a21) (a23) (arg1)) →
    (ConcreteAttrRead2 (rt24) (arg0) "_attrsNS" (a26)) →
    (ConcreteAttrRead2 (rt24) (arg1) "namespaceURI" (a28)) →
    (ConcreteAttrRead2 (rt24) (arg1) "localName" (a30)) →
    (ConcreteSetItem ({ rt24 with heap := (rt24).heap.push (.tuple ([a28, a30] : List Val).toArray) }) (rt31) (a26) (.ref (rt24).heap.size) (arg1)) →
    (ConcreteAttrRead2 (rt31) (arg0) "_ownerElement" (a33)) →
    (ConcreteAttrWrite (rt31) (rt34) (arg1) "ownerElement" (a33)) →
    (ConcreteGlobalRead (rt34) f "_clear_id_cache" (g35)) →
    (ConcreteAttrRead2 (rt34) (arg1) "ownerElement" (a38)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [a38])) ([]) (rt34) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call16) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt6 rt17 rt24 rt31 rt34 rt40 g1 arg1 g3 call5 arg0 a10 m12 a15 call16 a21 a23 a26 a28 a30 a33 g35 a38 call39 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hgm_10 hga_11 hcall_1 hp_15 hp_16 htr_17 hga_18 hga_19 hsi_20 hga_21 hga_22 hga_23 hsi_24 hga_25 hsa_26 hlg_27 hga_28 hcall_2 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt25 := rt24
  let rt27 := rt25
  let rt29 := rt27
  let rt32 := rt31
  let rt36 := rt34
  let rt37 := rt36
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_NamedNodeMap_setNamedItem_wp.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt29 rt31 rt32 rt34 rt36 rt37 rt40 g1 arg1 g3 call5 arg0 a10 m12 .null a15 call16 a21 a23 a26 a28 a30 a33 g35 a38 call39
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_32

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_getNamedItemNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_seq" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_getNamedItemNS_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_getNamedItem_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_seq" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_ReadOnlySequentialNamedNodeMap_getNamedItem_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (mod1 : Val) (impv3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_parseString_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "xml.dom" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "expatbuilder" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (impv3) "parseString" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt2 rt4 rt9 k_1 k_2 arg1 mod1 impv3 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hlz_4 hif_5 hp_6 hgm_7 hcall_0 hp_11
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_parseString_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 k_1 k_2 arg1 mod1 impv3 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_4) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt11 : Rt) (k_1 : Val) (k_2 : Val) (arg1 : Val) (arg2 : Val) (mod3 : Val) (impv5 : Val) (m8 : Val) (arg0 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_parse_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg1 = .none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "xml.dom" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "expatbuilder" (rt4) (rt6) (impv5)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt6) (impv5) "parse" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 rt6 rt11 k_1 k_2 arg1 arg2 mod3 impv5 m8 arg0 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 him_5 hlz_6 hif_7 hp_8 hgm_9 hcall_0 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_minidom_py_parse_wp.2.2.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 k_1 k_2 arg1 arg2 mod3 impv5 m8 .null arg0 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_6) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg1 : Val) (arg0 : Val) (ev5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "xml.dom" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "XML_NAMESPACE" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteAttrWriteErr (rt4) (rt6) (arg0) "documentFactory" (arg1) (ev5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 9) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 9 } (ev5) (rt6))
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt2 rt4 rt6 k_1 mod1 impv3 arg1 arg0 ev5 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hsae_6
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM___init___wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_1 mod1 impv3 arg1 arg0 ev5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (fun ctx => concreteOMExt2_setAttr_of_err P ext ctx _ _ _ _ _ _ hsae_6)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_buildDocument_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "documentFactory" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_buildDocument_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (a14 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_characters_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "document" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "createTextNode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "CHARACTERS" (g8)) →
    (ConcreteAttrRead2 ({ { rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (arg0) "lastEvent" (a11)) →
    (ConcreteSetItem ({ { rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (rt12) (a11) (Val.int 1) (.ref ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt12) (arg0) "lastEvent" (a14)) →
    (ConcreteBinOp2 (rt12) 26 (a14) (Val.int 1) (res15)) →
    (ConcreteAttrWrite (rt12) (rt17) (arg0) "lastEvent" (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt7 rt12 rt17 arg0 a2 m4 arg1 call6 g8 a11 a14 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hsi_11 hga_12 hbo_13 hsa_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := { { rt9 with heap := (rt9).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt9).heap.size, .none] : List Val).toArray) }
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_characters_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt13 rt16 rt17 arg0 a2 m4 .null arg1 call6 g8 a11 a14 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (a12 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_endElementNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "END_ELEMENT" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pop" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 ({ { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (arg0) "lastEvent" (a9)) →
    (ConcreteSetItem ({ { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (rt10) (a9) (Val.int 1) (.ref ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt10) (arg0) "lastEvent" (a12)) →
    (ConcreteBinOp2 (rt10) 26 (a12) (Val.int 1) (res13)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "lastEvent" (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt7 rt10 rt15 g1 arg0 m4 call6 a9 a12 res13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hsi_8 hga_9 hbo_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := { { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_endElementNS_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt11 rt14 rt15 g1 arg0 m4 .null call6 a9 a12 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt10 : Rt) (rt15 : Rt) (g1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (a12 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_endElement_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "END_ELEMENT" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pop" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 ({ { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (arg0) "lastEvent" (a9)) →
    (ConcreteSetItem ({ { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (rt10) (a9) (Val.int 1) (.ref ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt10) (arg0) "lastEvent" (a12)) →
    (ConcreteBinOp2 (rt10) 26 (a12) (Val.int 1) (res13)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "lastEvent" (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 rt10 rt15 g1 arg0 m4 call6 a9 a12 res13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hgm_2 hcall_0 hp_6 hga_7 hsi_8 hga_9 hbo_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := { { rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g1, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_endElement_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt11 rt14 rt15 g1 arg0 m4 .null call6 a9 a12 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val) (g8 : Val) (a11 : Val) (a14 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_ignorableWhitespace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "document" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "createTextNode" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "IGNORABLE_WHITESPACE" (g8)) →
    (ConcreteAttrRead2 ({ { rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (arg0) "lastEvent" (a11)) →
    (ConcreteSetItem ({ { rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt7).heap.size, .none] : List Val).toArray) }) (rt12) (a11) (Val.int 1) (.ref ({ rt7 with heap := (rt7).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrRead2 (rt12) (arg0) "lastEvent" (a14)) →
    (ConcreteBinOp2 (rt12) 26 (a14) (Val.int 1) (res15)) →
    (ConcreteAttrWrite (rt12) (rt17) (arg0) "lastEvent" (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt7 rt12 rt17 arg0 a2 m4 arg1 call6 g8 a11 a14 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hga_10 hsi_11 hga_12 hbo_13 hsa_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := { { rt9 with heap := (rt9).heap.push (.tuple ([g8, call6] : List Val).toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple ([g8, call6] : List Val).toArray) }).heap.push (.list ([.ref (rt9).heap.size, .none] : List Val).toArray) }
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_ignorableWhitespace_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt12 rt13 rt16 rt17 arg0 a2 m4 .null arg1 call6 g8 a11 a14 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_62_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_pop_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "elementStack" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (.int (-1)) (res3)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "elementStack" (a6)) →
    (ConcreteDelItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (a6) (.int (-1))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (res3) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P f rt rt7 arg0 a2 res3 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hp_3 hga_4 hdi_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave17az.w17az_Lib_xml_dom_pulldom_py_PullDOM_pop_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 arg0 a2 res3 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_delItem_of_del P HostExt2.empty ctx _ _ _ _ hdi_5)

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (arg9 : Val) (arg10 : Val) (arg11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_Action___init___code)) →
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
    (f.fast[11]? = some arg11) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "option_strings" (arg1)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "dest" (arg2)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "nargs" (arg3)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "const" (arg4)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "default" (arg5)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "type" (arg6)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "choices" (arg7)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "required" (arg8)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "help" (arg9)) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "metavar" (arg10)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "deprecated" (arg11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 26) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 arg9 arg10 arg11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hsa_12 hsa_13 hsa_14 hsa_15 hsa_16 hsa_17 hsa_18 hsa_19 hsa_20 hsa_21 hsa_22
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_Action___init___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 arg1 arg0 arg2 arg3 arg4 arg5 arg6 arg7 arg8 arg9 arg10 arg11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_22)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_3 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (callkw10 : Val) (res12 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentError___str___code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "argument_name" (a2)) →
    (a2 = .none) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "message" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "argument_name" (a8)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6, a8])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (ConcreteBinOp2 (rt11) 6 (.str "%(message)s") (callkw10) (res12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (res12) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt11 k_3 arg0 a2 g3 a6 a8 callkw10 res12 kw9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3 hlg_4 hga_5 hga_6 hp_7 hcall_0 hp_11 hbo_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentError___str___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt13 k_3 arg0 a2 g3 a6 a8 callkw10 res12 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentParser_error_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "print_usage" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_65_thm : b_65_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentParser_error_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentParser_format_help_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (arg1 ≠ .none) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "add_usage" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 23 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py_ArgumentParser_format_help_wp.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) f "super" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer_get_default_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_actions" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer_get_default_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer_set_defaults_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_defaults" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_argparse_py__ActionsContainer_set_defaults_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (arg1 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___delitem___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2))) f "TypeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 rt5 rt7 arg1 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 htre_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 6 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___delitem___wp.2.2.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 arg1 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_parser" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_3 : Val) (k_4 : Val) (arg1 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___setitem___code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 0 (.str "get") (arg1) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "TypeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 rt5 rt7 k_3 k_4 arg1 ev1 g3 h0 hc hip hst hown hrec hexc hp_0 hboe_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_ConverterMapping___setitem___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_3 k_4 arg1 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt13 : Rt) (rt23 : Rt) (rt25 : Rt) (rt26 : Rt) (rt27 : Rt) (rt28 : Rt) (rt29 : Rt) (rt30 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (arg3 : Val) (m10 : Val) (call12 : Val) (g14 : Val) (m17 : Val) (arg0 : Val) (m20 : Val) (call22 : Val) (call24 : Val) (arg4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_DuplicateOptionError___init___code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "repr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "repr" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (arg3 = .none) →
    (ConcreteMethodRead ({ rt8 with heap := (rt8).heap.push (.list ([call3, .str " in section ", call7, .str " already exists"] : List Val).toArray) }) (.ref (rt8).heap.size) "insert" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [Val.int 0, .str "Option "])) ([]) ({ rt8 with heap := (rt8).heap.push (.list ([call3, .str " in section ", call7, .str " already exists"] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteGlobalRead (rt13) f "Error" (g14)) →
    (ConcreteMethodRead (rt13) (g14) "__init__" (m17)) →
    (ConcreteMethodRead (rt13) (.str "") "join" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.ref (rt8).heap.size])) ([]) (rt13) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0, call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "section" (arg1)) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "option" (arg2)) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "source" (arg3)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "lineno" (arg4)) →
    (ConcreteAttrWrite ({ rt29 with heap := (rt29).heap.push (.tuple ([arg1, arg2, arg3, arg4] : List Val).toArray) }) (rt30) (arg0) "args" (.ref (rt29).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt4 rt8 rt13 rt23 rt25 rt26 rt27 rt28 rt29 rt30 g1 arg2 call3 g5 arg1 call7 arg3 m10 call12 g14 m17 arg0 m20 call22 call24 arg4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hlg_10 hcall_1 hp_14 hp_15 hp_16 hgm_17 hcall_2 hp_21 hlg_22 hgm_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32 hsa_33 hsa_34 hsa_35 hsa_36 hsa_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt9 := { rt8 with heap := (rt8).heap.push (.list ([call3, .str " in section ", call7, .str " already exists"] : List Val).toArray) }
  let rt15 := rt13
  let rt16 := rt15
  let rt19 := rt16
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_DuplicateOptionError___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt19 rt23 rt25 rt26 rt27 rt28 rt29 rt30 g1 arg2 call3 g5 arg1 call7 arg3 m10 .null call12 g14 m17 .null arg0 m20 .null call22 call24 arg4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt19 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt24 : Rt) (rt25 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (m13 : Val) (arg0 : Val) (m16 : Val) (call18 : Val) (call20 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_DuplicateSectionError___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "repr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 = .none) →
    (ConcreteMethodRead ({ rt4 with heap := (rt4).heap.push (.list ([call3, .str " already exists"] : List Val).toArray) }) (.ref (rt4).heap.size) "insert" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [Val.int 0, .str "Section "])) ([]) ({ rt4 with heap := (rt4).heap.push (.list ([call3, .str " already exists"] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "Error" (g10)) →
    (ConcreteMethodRead (rt9) (g10) "__init__" (m13)) →
    (ConcreteMethodRead (rt9) (.str "") "join" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.ref (rt4).heap.size])) ([]) (rt9) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg0, call18])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "section" (arg1)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "source" (arg2)) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "lineno" (arg3)) →
    (ConcreteAttrWrite ({ rt24 with heap := (rt24).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) (rt25) (arg0) "args" (.ref (rt24).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt4 rt9 rt19 rt21 rt22 rt23 rt24 rt25 g1 arg1 call3 arg2 m6 call8 g10 m13 arg0 m16 call18 call20 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hp_10 hgm_11 hcall_1 hp_15 hlg_16 hgm_17 hgm_18 hcall_2 hp_22 hcall_3 hp_26 hsa_27 hsa_28 hsa_29 hsa_30
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := { rt4 with heap := (rt4).heap.push (.list ([call3, .str " already exists"] : List Val).toArray) }
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave17b.w17b_Lib_configparser_py_DuplicateSectionError___init___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt12 rt15 rt19 rt21 rt22 rt23 rt24 rt25 g1 arg1 call3 arg2 m6 .null call8 g10 m13 .null arg0 m16 .null call18 call20 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard91_bridge_count : Nat := 75
def shard91_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard91_bridge_thm : shard91_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-91"
    pyFile := "Lib/wave.py"
    pyFns := ["libBridgesExt_shard_91"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (45 ok, 30 err; 43 pure, 32 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt91.lean"
    status := .proven
    prop := ``shard91_bridge_spec
    thm := some ``shard91_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt91
