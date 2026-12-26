import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22aw
import PyLean.Bytecode.Wave22ax
import PyLean.Bytecode.Wave22ay

/-!
PyLean.Tier2.LibBridgesExt168 — Auto-generated ConcreteBridgeExt2 Shards (Shard 168, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt168

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_exception_L258_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "cur" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_exception_L258_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_return_L299_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "cur" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profile_py_Profile_trace_dispatch_return_L299_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt23 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (g7 : Val) (g9 : Val) (g11 : Val) (a14 : Val) (callkw16 : Val) (g18 : Val) (a21 : Val) (call22 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling___main___py_handle_permission_error_L51_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "platform" (a4)) →
    (ConcreteCompare 88 (a4) (.str "darwin") (.bool true)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "print" (g7)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MACOS_PERMISSION_ERROR" (g9)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g11) "stderr" (a14)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw15 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [g9, a14])) (kw15) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteGlobalRead (rt17) f "sys" (g18)) →
    (ConcreteAttrRead2 (rt17) (g18) "exit" (a21)) →
    (ConcreteExtCall2 ext (a21) ((withSelf (.null) [Val.int 1])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt17 rt23 k_2 g1 a4 g7 g9 g11 a14 callkw16 g18 a21 call22 kw15 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hcm_2 hlg_3 hlg_4 hlg_5 hga_6 hp_7 hcall_0 hp_11 hlg_12 hga_13 hcall_1 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt19 := rt17
  let rt20 := rt19
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling___main___py_handle_permission_error_L51_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt8 rt10 rt12 rt13 rt17 rt19 rt20 rt23 k_2 g1 a4 g7 g9 g11 a14 callkw16 g18 a21 call22 kw15
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor__cleanup_completed_profilers_L204_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor__cleanup_completed_profilers_L204_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor__monitor_loop_L170_code k_1 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stop_event" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "is_set" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt7 k_1 k_3 k_4 arg0 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor__monitor_loop_L170_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 k_1 k_3 k_4 arg0 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt16 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor_spawned_profilers_L137_code)) →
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
    (ConcreteGlobalRead (rt10) f "list" (g11)) →
    (ConcreteAttrRead2 (rt10) (arg0) "_spawned_profilers" (a14)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call15) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 rt8 rt10 rt16 rt18 arg0 a2 sm3 sself4 sm6 sself7 call9 g11 a14 call15 call17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hls_2 hls_3 hcall_0 hp_7 hlg_8 hga_9 hcall_1 hp_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__child_monitor_py_ChildProcessMonitor_spawned_profilers_L137_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt8 rt10 rt12 rt13 rt16 rt18 arg0 a2 sm3 sself4 sm6 sself7 call9 g11 a14 call15 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt21 : Rt) (rt33 : Rt) (rt35 : Rt) (rt37 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (g8 : Val) (call10 : Val) (res12 : Val) (res14 : Val) (m17 : Val) (callkw20 : Val) (arg0 : Val) (res24 : Val) (res26 : Val) (m29 : Val) (callkw32 : Val) (fmt34 : Val) (fmt36 : Val) (kw19 : List String) (kw31 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__css_utils_py_get_combined_css_L4_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "importlib" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "resources" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "files" (m6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "__package__" (g8)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [g8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt11) 11 (call10) (.str "_shared_assets") (res12)) →
    (ConcreteBinOp2 (rt11) 11 (res12) (.str "base.css") (res14)) →
    (ConcreteMethodRead (rt11) (res14) "read_text" (m17)) →
    (kwNames (k_3) (rt11) = .ok kw19 (rt11)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "utf-8"])) (kw19) (rt11) (rt21) (callkw20)) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (arg0) (.str "flamegraph") (.bool true)) →
    (ConcreteBinOp2 (rt21) 11 (call10) (.str "_flamegraph_assets") (res24)) →
    (ConcreteBinOp2 (rt21) 11 (res24) (.str "flamegraph.css") (res26)) →
    (ConcreteMethodRead (rt21) (res26) "read_text" (m29)) →
    (kwNames (k_3) (rt21) = .ok kw31 (rt21)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str "utf-8"])) (kw31) (rt21) (rt33) (callkw32)) →
    (rt33.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ sv, (callkw20 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (callkw20) (.null) (rt33) (rt35) (fmt34)) →
    (∀ sv, (callkw32 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (callkw32) (.null) (rt35) (rt37) (fmt36)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.str (String.join (([fmt34, Val.str "\n\n", fmt36] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt11 rt21 rt33 rt35 rt37 k_3 g1 a4 m6 g8 call10 res12 res14 m17 callkw20 arg0 res24 res26 m29 callkw32 fmt34 fmt36 kw19 kw31 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hlg_4 hcall_0 hp_8 hp_9 hbo_10 hbo_11 hgm_12 hp_13 hcall_1 hp_17 hp_18 hcm_19 hbo_20 hbo_21 hgm_22 hp_23 hcall_2 hp_27 hp_28 hp_29 hfm_30 hp_31 hfm_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt9 := rt5
  let rt13 := rt11
  let rt15 := rt13
  let rt16 := rt15
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt25
  let rt28 := rt27
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__css_utils_py_get_combined_css_L4_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt15 rt16 rt21 rt22 rt25 rt27 rt28 rt33 rt35 rt37 k_3 g1 a4 m6 .null g8 call10 res12 res14 m17 .null callkw20 arg0 res24 res26 m29 .null callkw32 fmt34 fmt36 kw19 kw31
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 hp_28 hp_29 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_30) hp_31 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_32)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt20 : Rt) (rt38 : Rt) (rt40 : Rt) (rt55 : Rt) (rt60 : Rt) (rt64 : Rt) (rt67 : Rt) (rt70 : Rt) (rt72 : Rt) (rt77 : Rt) (rt79 : Rt) (rt85 : Rt) (rt86 : Rt) (rt89 : Rt) (rt94 : Rt) (rt99 : Rt) (rt104 : Rt) (rt110 : Rt) (k_8 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (g12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (g23 : Val) (a26 : Val) (m28 : Val) (g30 : Val) (a33 : Val) (m35 : Val) (call37 : Val) (call39 : Val) (g41 : Val) (a44 : Val) (g47 : Val) (a50 : Val) (m52 : Val) (call54 : Val) (arg1 : Val) (res56 : Val) (g58 : Val) (g61 : Val) (call63 : Val) (sm65 : Val) (sself66 : Val) (sm68 : Val) (sself69 : Val) (call71 : Val) (m74 : Val) (call76 : Val) (call78 : Val) (g80 : Val) (a83 : Val) (call84 : Val) (g87 : Val) (g90 : Val) (a93 : Val) (g95 : Val) (a98 : Val) (g100 : Val) (callkw103 : Val) (g105 : Val) (a108 : Val) (call109 : Val) (kw102 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__execute_script_L152_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "path" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "isabs" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) true) →
    (ConcreteGlobalRead (rt9) f "os" (g12)) →
    (ConcreteAttrRead2 (rt9) (g12) "path" (a15)) →
    (ConcreteMethodRead (rt9) (a15) "isfile" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [arg0])) ([]) (rt9) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) true) →
    (ConcreteGlobalRead (rt20) f "os" (g23)) →
    (ConcreteAttrRead2 (rt20) (g23) "path" (a26)) →
    (ConcreteMethodRead (rt20) (a26) "dirname" (m28)) →
    (ConcreteGlobalRead (rt20) f "os" (g30)) →
    (ConcreteAttrRead2 (rt20) (g30) "path" (a33)) →
    (ConcreteMethodRead (rt20) (a33) "realpath" (m35)) →
    (ConcreteExtCall2 ext (m35) ((withSelf (.null) [arg0])) ([]) (rt20) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [call37])) ([]) (rt38) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt40) f "sys" (g41)) →
    (ConcreteAttrRead2 (rt40) (g41) "path" (a44)) →
    (ConcreteContains (rt40) (a44) (call39) false) →
    (ConcreteGlobalRead (rt40) f "sys" (g47)) →
    (ConcreteAttrRead2 (rt40) (g47) "path" (a50)) →
    (ConcreteMethodRead (rt40) (a50) "insert" (m52)) →
    (ConcreteExtCall2 ext (m52) ((withSelf (.null) [Val.int 0, call39])) ([]) (rt40) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (ConcreteBinOp2 ({ rt55 with heap := (rt55).heap.push (.list ([arg0] : List Val).toArray) }) 0 (.ref (rt55).heap.size) (arg1) (res56)) →
    (ConcreteGlobalRead ({ rt55 with heap := (rt55).heap.push (.list ([arg0] : List Val).toArray) }) f "sys" (g58)) →
    (ConcreteAttrWrite ({ rt55 with heap := (rt55).heap.push (.list ([arg0] : List Val).toArray) }) (rt60) (g58) "argv" (res56)) →
    (ConcreteGlobalRead (rt60) f "open" (g61)) →
    (ConcreteExtCall2 ext (g61) ((withSelf (.null) [arg0, .str "rb"])) ([]) (rt60) (rt64) (call63)) →
    (rt64.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call63) (specialName 1) (rt64) (rt67) (some (sm65, sself66))) →
    (ConcreteExtLookupSpecial ext (call63) (specialName 0) (rt67) (rt70) (some (sm68, sself69))) →
    (ConcreteExtCall2 ext (sm68) ((withSelf (sself69) [])) ([]) (rt70) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt72) (call71) "read" (m74)) →
    (ConcreteExtCall2 ext (m74) ((withSelf (.null) [])) ([]) (rt72) (rt77) (call76)) →
    (rt77.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteExtCall2 ext (sm65) ((withSelf (sself66) [.none, .none, .none])) ([]) (rt77) (rt79) (call78)) →
    (rt79.pendingExc = .null) →
    (ConcreteGlobalRead (rt79) f "types" (g80)) →
    (ConcreteAttrRead2 (rt79) (g80) "ModuleType" (a83)) →
    (ConcreteExtCall2 ext (a83) ((withSelf (.null) [.str "__main__"])) ([]) (rt79) (rt85) (call84)) →
    (rt85.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrWrite (rt85) (rt86) (call84) "__file__" (arg0)) →
    (ConcreteGlobalRead (rt86) f "__builtins__" (g87)) →
    (ConcreteAttrWrite (rt86) (rt89) (call84) "__builtins__" (g87)) →
    (ConcreteGlobalRead (rt89) f "sys" (g90)) →
    (ConcreteAttrRead2 (rt89) (g90) "modules" (a93)) →
    (ConcreteSetItem (rt89) (rt94) (a93) (.str "__main__") (call84)) →
    (ConcreteGlobalRead (rt94) f "sys" (g95)) →
    (ConcreteAttrRead2 (rt94) (g95) "modules" (a98)) →
    (ConcreteSetItem (rt94) (rt99) (a98) (.str "__mp_main__") (call84)) →
    (ConcreteGlobalRead (rt99) f "compile" (g100)) →
    (((call76 : Val) == Val.null) = false) →
    (kwNames (k_8) (rt99) = .ok kw102 (rt99)) →
    (ConcreteExtCall2 ext (g100) ((withSelf (.null) [call76, arg0, .str "exec", .str "__main__"])) (kw102) (rt99) (rt104) (callkw103)) →
    (rt104.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt104) f "exec" (g105)) →
    (ConcreteAttrRead2 (rt104) (call84) "__dict__" (a108)) →
    (ConcreteExtCall2 ext (g105) ((withSelf (.null) [callkw103, a108])) ([]) (rt104) (rt110) (call109)) →
    (rt110.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 102) f none rt = .ok (.none) { rt110 with pyRecursionRemaining := (rt110).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt9 rt20 rt38 rt40 rt55 rt60 rt64 rt67 rt70 rt72 rt77 rt79 rt85 rt86 rt89 rt94 rt99 rt104 rt110 k_8 g1 a4 m6 arg0 call8 g12 a15 m17 call19 g23 a26 m28 g30 a33 m35 call37 call39 g41 a44 g47 a50 m52 call54 arg1 res56 g58 g61 call63 sm65 sself66 sm68 sself69 call71 m74 call76 call78 g80 a83 call84 g87 g90 a93 g95 a98 g100 callkw103 g105 a108 call109 kw102 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 htr_9 hlg_10 hga_11 hgm_12 hcall_1 hp_16 htr_17 hlg_18 hga_19 hgm_20 hlg_21 hga_22 hgm_23 hcall_2 hp_27 hcall_3 hp_31 hp_32 hlg_33 hga_34 hct_35 hlg_36 hga_37 hgm_38 hcall_4 hp_42 hbo_43 hlg_44 hsa_45 hlg_46 hcall_5 hp_50 hls_51 hls_52 hcall_6 hp_56 hp_57 hgm_58 hcall_7 hp_62 hp_63 hcall_8 hp_67 hlg_68 hga_69 hcall_9 hp_73 hp_74 hsa_75 hlg_76 hsa_77 hlg_78 hga_79 hsi_80 hlg_81 hga_82 hsi_83 hlg_84 hp_85 hp_86 hcall_10 hp_90 hp_91 hlg_92 hga_93 hcall_11 hp_97
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt13 := rt11
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt27 := rt25
  let rt31 := rt27
  let rt32 := rt31
  let rt34 := rt32
  let rt42 := rt40
  let rt43 := rt42
  let rt46 := rt43
  let rt48 := rt46
  let rt49 := rt48
  let rt51 := rt49
  let rt57 := { rt55 with heap := (rt55).heap.push (.list ([arg0] : List Val).toArray) }
  let rt59 := rt57
  let rt62 := rt60
  let rt73 := rt72
  let rt81 := rt79
  let rt82 := rt81
  let rt88 := rt86
  let rt91 := rt89
  let rt92 := rt91
  let rt96 := rt94
  let rt97 := rt96
  let rt101 := rt99
  let rt106 := rt104
  let rt107 := rt106
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__execute_script_L152_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 rt14 rt16 rt20 rt22 rt24 rt25 rt27 rt31 rt32 rt34 rt38 rt40 rt42 rt43 rt46 rt48 rt49 rt51 rt55 rt57 rt59 rt60 rt62 rt64 rt67 rt70 rt72 rt73 rt77 rt79 rt81 rt82 rt85 rt86 rt88 rt89 rt91 rt92 rt94 rt96 rt97 rt99 rt101 rt104 rt106 rt107 rt110 k_8 g1 a4 m6 .null arg0 call8 g12 a15 m17 .null call19 g23 a26 m28 .null g30 a33 m35 .null call37 call39 g41 a44 g47 a50 m52 .null call54 arg1 res56 g58 g61 call63 sm65 sself66 sm68 sself69 call71 m74 .null call76 call78 g80 a83 call84 g87 g90 a93 g95 a98 g100 callkw103 g105 a108 call109 kw102
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_35) (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_50 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_51) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_52) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_56 hp_57 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_58) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_62 hp_63 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_67 (concrete_loadGlobal_of_read _ _ _ _ hlg_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_73 hp_74 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_75) (concrete_loadGlobal_of_read _ _ _ _ hlg_76) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_77) (concrete_loadGlobal_of_read _ _ _ _ hlg_78) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_79) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_80) (concrete_loadGlobal_of_read _ _ _ _ hlg_81) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_82) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_83) (concrete_loadGlobal_of_read _ _ _ _ hlg_84) hp_85 hp_86 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_90 hp_91 (concrete_loadGlobal_of_read _ _ _ _ hlg_92) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_93) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_97

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__signal_readiness_L81_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "range" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__signal_readiness_L81_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (rt27 : Rt) (k_7 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g7 : Val) (res9 : Val) (call11 : Val) (res17 : Val) (g19 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (res30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__validate_arguments_L38_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 18 (call3) (Val.int 4) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "int" (g7)) →
    (ConcreteBinOp2 (rt4) 26 (arg0) (Val.int 1) (res9)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [res9])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 1) (call11) (.bool true)) →
    (ConcreteCompare 58 (call11) (.int (65535)) (.bool true)) →
    (ConcreteBinOp2 (rt12) 26 (arg0) (Val.int 2) (res17)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "os" (g19)) →
    (ConcreteAttrRead2 (rt12) (g19) "path" (a22)) →
    (ConcreteMethodRead (rt12) (a22) "isdir" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [res17])) ([]) (rt12) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    (ConcreteBinOp2 (rt27) 26 (arg0) (k_7) (res30)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt27) (res30) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.ref (rt27).heap.size) { { rt27 with heap := (rt27).heap.push (.tuple ([call11, res17, res30] : List Val).toArray) } with pyRecursionRemaining := ({ rt27 with heap := (rt27).heap.push (.tuple ([call11, res17, res30] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 rt12 rt27 k_7 g1 arg0 call3 g7 res9 call11 res17 g19 a22 m24 call26 res30 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hcm_6 hlg_7 hbo_8 hcall_1 hp_12 hp_13 hcm_14 hcm_15 hbo_16 hp_17 hlg_18 hga_19 hgm_20 hcall_2 hp_24 htr_25 hbo_26 hp_27 htr_28
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py__validate_arguments_L38_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt18 rt20 rt21 rt23 rt27 rt29 rt31 rt33 k_7 g1 arg0 call3 g7 res9 call11 res17 g19 a22 m24 .null call26 res30
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_26) hp_27 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (k_3 : Val) (k_5 : Val) (k_8 : Val) (ev1 : Val) (g3 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py_main_L204_code k_3 k_5 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_validate_arguments" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "CoordinatorError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    (ConcreteGlobalRead (rt7) f "KeyboardInterrupt" (g8)) →
    (checkExceptTypeValid (g8) (rt7) = .ok () rt10) →
    (givenMatches (ev1) 8 (g8) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 rt5 rt7 rt10 rt12 k_3 k_5 k_8 ev1 g3 g8 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3 hlg_4 hp_5 hp_6
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling__sync_coordinator_py_main_L204_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 k_3 k_5 k_8 ev1 g3 g8
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt16 : Rt) (rt22 : Rt) (rt28 : Rt) (rt34 : Rt) (rt40 : Rt) (rt48 : Rt) (rt54 : Rt) (rt62 : Rt) (rt70 : Rt) (rt78 : Rt) (rt82 : Rt) (rt84 : Rt) (rt86 : Rt) (rt89 : Rt) (k_7 : Val) (k_23 : Val) (k_30 : Val) (k_34 : Val) (k_39 : Val) (k_44 : Val) (k_46 : Val) (k_47 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (callkw15 : Val) (m18 : Val) (callkw21 : Val) (m24 : Val) (callkw27 : Val) (m30 : Val) (callkw33 : Val) (m36 : Val) (callkw39 : Val) (m42 : Val) (g44 : Val) (callkw47 : Val) (m50 : Val) (callkw53 : Val) (arg2 : Val) (m58 : Val) (callkw61 : Val) (arg1 : Val) (m66 : Val) (callkw69 : Val) (m72 : Val) (m75 : Val) (fn77 : Val) (g79 : Val) (call81 : Val) (call83 : Val) (fmt85 : Val) (callkw88 : Val) (kw14 : List String) (kw20 : List String) (kw26 : List String) (kw32 : List String) (kw38 : List String) (kw46 : List String) (kw52 : List String) (kw60 : List String) (kw68 : List String) (kw87 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__add_format_options_L454_code k_7 k_23 k_30 k_34 k_39 k_44 k_46 k_47)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "add_argument_group" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "Output options"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "add_mutually_exclusive_group" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call9) "add_argument" (m12)) →
    (kwNames (k_7) (rt10) = .ok kw14 (rt10)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "--pstats", .str "store_const", .str "pstats", .str "format", .str "Generate pstats output (default)"])) (kw14) (rt10) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (call9) "add_argument" (m18)) →
    (kwNames (k_7) (rt16) = .ok kw20 (rt16)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.str "--collapsed", .str "store_const", .str "collapsed", .str "format", .str "Generate collapsed stack traces for flamegraphs"])) (kw20) (rt16) (rt22) (callkw21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (call9) "add_argument" (m24)) →
    (kwNames (k_7) (rt22) = .ok kw26 (rt22)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "--flamegraph", .str "store_const", .str "flamegraph", .str "format", .str "Generate interactive HTML flamegraph visualization"])) (kw26) (rt22) (rt28) (callkw27)) →
    (rt28.pendingExc = .null) →
    (ConcreteMethodRead (rt28) (call9) "add_argument" (m30)) →
    (kwNames (k_7) (rt28) = .ok kw32 (rt28)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [.str "--gecko", .str "store_const", .str "gecko", .str "format", .str "Generate Gecko format for Firefox Profiler"])) (kw32) (rt28) (rt34) (callkw33)) →
    (rt34.pendingExc = .null) →
    (ConcreteMethodRead (rt34) (call9) "add_argument" (m36)) →
    (kwNames (k_7) (rt34) = .ok kw38 (rt34)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [.str "--heatmap", .str "store_const", .str "heatmap", .str "format", .str "Generate interactive HTML heatmap visualization with line-level sample counts"])) (kw38) (rt34) (rt40) (callkw39)) →
    (rt40.pendingExc = .null) →
    (ConcreteMethodRead (rt40) (call9) "add_argument" (m42)) →
    (ConcreteGlobalRead (rt40) f "DiffFlamegraphAction" (g44)) →
    (kwNames (k_23) (rt40) = .ok kw46 (rt40)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [.str "--diff-flamegraph", .str "BASELINE", g44, .str "Generate differential flamegraph comparing current profile to `BASELINE` binary file"])) (kw46) (rt40) (rt48) (callkw47)) →
    (rt48.pendingExc = .null) →
    (ConcreteMethodRead (rt48) (call9) "add_argument" (m50)) →
    (kwNames (k_7) (rt48) = .ok kw52 (rt48)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [.str "--jsonl", .str "store_const", .str "jsonl", .str "format", .str "Generate newline-delimited JSON (JSONL) for programmatic consumers"])) (kw52) (rt48) (rt54) (callkw53)) →
    (rt54.pendingExc = .null) →
    (ConcreteTruthy (rt54) (arg2) false) →
    (ConcreteMethodRead (rt54) (arg0) "set_defaults" (m58)) →
    (kwNames (k_30) (rt54) = .ok kw60 (rt54)) →
    (ConcreteExtCall2 ext (m58) ((withSelf (.null) [.str "pstats", .none])) (kw60) (rt54) (rt62) (callkw61)) →
    (rt62.pendingExc = .null) →
    (ConcreteTruthy (rt62) (arg1) false) →
    (ConcreteMethodRead (rt62) (call4) "add_argument" (m66)) →
    (kwNames (k_39) (rt62) = .ok kw68 (rt62)) →
    (ConcreteExtCall2 ext (m66) ((withSelf (.null) [.str "-o", .str "--output", .str "outfile", .str "Output path (default: `stdout` for `pstats` text; with `-o`, `pstats` is binary). Auto-generated for other formats. For heatmap: directory name (default: `heatmap_PID`)"])) (kw68) (rt62) (rt70) (callkw69)) →
    (rt70.pendingExc = .null) →
    (ConcreteMethodRead (rt70) (call4) "add_argument" (m72)) →
    (ConcreteMethodRead (rt70) (.str ", ") "join" (m75)) →
    ((makeFuncBody P f.globals f.builtins (k_44) : RM Val) (rt70) = .ok fn77 rt78) →
    (ConcreteGlobalRead (rt78) f "BROWSER_COMPATIBLE_FORMATS" (g79)) →
    (ConcreteExtCall2 ext (fn77) ((withSelf (g79) [])) ([]) (rt78) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    (ConcreteExtCall2 ext (m75) ((withSelf (.null) [call81])) ([]) (rt82) (rt84) (call83)) →
    (rt84.pendingExc = .null) →
    (∀ sv, (call83 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call83) (.null) (rt84) (rt86) (fmt85)) →
    (kwNames (k_46) (rt86) = .ok kw87 (rt86)) →
    (ConcreteExtCall2 ext (m72) ((withSelf (.null) [.str "--browser", .str "store_true", .str (String.join (([Val.str "Automatically open HTML output (", fmt85, Val.str ") in browser. When using `--subprocesses`, only the main process opens the browser"] : List Val).map fun | Val.str sv => sv | _ => ""))])) (kw87) (rt86) (rt89) (callkw88)) →
    (rt89.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 122) f none rt = .ok (.none) { rt89 with pyRecursionRemaining := (rt89).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt5 rt10 rt16 rt22 rt28 rt34 rt40 rt48 rt54 rt62 rt70 rt78 rt82 rt84 rt86 rt89 k_7 k_23 k_30 k_34 k_39 k_44 k_46 k_47 arg0 m2 call4 m7 call9 m12 callkw15 m18 callkw21 m24 callkw27 m30 callkw33 m36 callkw39 m42 g44 callkw47 m50 callkw53 arg2 m58 callkw61 arg1 m66 callkw69 m72 m75 fn77 g79 call81 call83 fmt85 callkw88 kw14 kw20 kw26 kw32 kw38 kw46 kw52 kw60 kw68 kw87 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hgm_15 hp_16 hcall_2 hp_20 hgm_21 hp_22 hcall_3 hp_26 hgm_27 hp_28 hcall_4 hp_32 hgm_33 hp_34 hcall_5 hp_38 hgm_39 hp_40 hcall_6 hp_44 hgm_45 hlg_46 hp_47 hcall_7 hp_51 hgm_52 hp_53 hcall_8 hp_57 htr_58 hgm_59 hp_60 hcall_9 hp_64 htr_65 hgm_66 hp_67 hcall_10 hp_71 hgm_72 hgm_73 hp_74 hlg_75 hcall_11 hp_79 hcall_12 hp_83 hp_84 hfm_85 hp_86 hcall_13 hp_90
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt17 := rt16
  let rt23 := rt22
  let rt29 := rt28
  let rt35 := rt34
  let rt41 := rt40
  let rt45 := rt41
  let rt49 := rt48
  let rt56 := rt54
  let rt57 := rt56
  let rt64 := rt62
  let rt65 := rt64
  let rt71 := rt70
  let rt74 := rt71
  let rt80 := rt78
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__add_format_options_L454_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt16 rt17 rt22 rt23 rt28 rt29 rt34 rt35 rt40 rt41 rt45 rt48 rt49 rt54 rt56 rt57 rt62 rt64 rt65 rt70 rt71 rt74 rt78 rt80 rt82 rt84 rt86 rt89 k_7 k_23 k_30 k_34 k_39 k_44 k_46 k_47 arg0 m2 .null call4 m7 .null call9 m12 .null callkw15 m18 .null callkw21 m24 .null callkw27 m30 .null callkw33 m36 .null callkw39 m42 .null g44 callkw47 m50 .null callkw53 arg2 m58 .null callkw61 arg1 m66 .null callkw69 m72 .null m75 .null fn77 g79 call81 call83 fmt85 callkw88 kw14 kw20 kw26 kw32 kw38 kw46 kw52 kw60 kw68 kw87
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) hp_47 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_51 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) hp_53 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_57 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_58) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_59) hp_60 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_64 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_65) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_66) hp_67 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_71 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_72) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) hp_74 (concrete_loadGlobal_of_read _ _ _ _ hlg_75) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_79 (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_83 hp_84 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_85) hp_86 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_90

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt15 : Rt) (rt45 : Rt) (rt58 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (res5 : Val) (m8 : Val) (g10 : Val) (call12 : Val) (call14 : Val) (a17 : Val) (a19 : Val) (a23 : Val) (a27 : Val) (a31 : Val) (a35 : Val) (a39 : Val) (g42 : Val) (call44 : Val) (a49 : Val) (m53 : Val) (a56 : Val) (call57 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__build_child_profiler_args_L143_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "MICROSECONDS_PER_SECOND" (g1)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "sample_interval_usec" (a4)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 2 (g1) (a4) (res5)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "extend" (m8)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "str" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [res5])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.ref (rt13).heap.size])) ([]) ({ rt13 with heap := (rt13).heap.push (.list ([.str "-r", call12] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "duration" (a17)) →
    ((a17 : Val) = Val.none) →
    (ConcreteAttrRead2 (rt15) (arg0) "all_threads" (a19)) →
    (ConcreteTruthy (rt15) (a19) false) →
    (ConcreteAttrRead2 (rt15) (arg0) "realtime_stats" (a23)) →
    (ConcreteTruthy (rt15) (a23) false) →
    (ConcreteAttrRead2 (rt15) (arg0) "native" (a27)) →
    (ConcreteTruthy (rt15) (a27) false) →
    (ConcreteAttrRead2 (rt15) (arg0) "gc" (a31)) →
    (ConcreteTruthy (rt15) (a31) true) →
    (ConcreteAttrRead2 (rt15) (arg0) "opcodes" (a35)) →
    (ConcreteTruthy (rt15) (a35) false) →
    (ConcreteAttrRead2 (rt15) (arg0) "async_aware" (a39)) →
    (ConcreteTruthy (rt15) (a39) false) →
    (ConcreteGlobalRead (rt15) f "getattr" (g42)) →
    (ConcreteExtCall2 ext (g42) ((withSelf (.null) [arg0, .str "mode", .str "wall"])) ([]) (rt15) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteCompare 119 (call44) (.str "wall") (.bool false)) →
    (ConcreteAttrRead2 (rt45) (arg0) "format" (a49)) →
    (ConcreteCompare 88 (a49) (.str "diff_flamegraph") (.bool true)) →
    (ConcreteMethodRead (rt45) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "extend" (m53)) →
    (ConcreteAttrRead2 (rt45) (arg0) "diff_baseline" (a56)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [.ref (rt45).heap.size])) ([]) ({ rt45 with heap := (rt45).heap.push (.list ([.str "--diff-flamegraph", a56] : List Val).toArray) }) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 70) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt13 rt15 rt45 rt58 g1 arg0 a4 res5 m8 g10 call12 call14 a17 a19 a23 a27 a31 a35 a39 g42 call44 a49 m53 a56 call57 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hbo_4 hp_5 hgm_6 hlg_7 hcall_0 hp_11 hcall_1 hp_15 hga_16 hp_17 hga_18 htr_19 hga_20 htr_21 hga_22 htr_23 hga_24 htr_25 hga_26 htr_27 hga_28 htr_29 hlg_30 hcall_2 hp_34 hp_35 hcm_36 hga_37 hcm_38 hgm_39 hga_40 hcall_3 hp_44
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt11 := rt7
  let rt16 := rt15
  let rt18 := rt16
  let rt21 := rt18
  let rt22 := rt21
  let rt25 := rt22
  let rt26 := rt25
  let rt29 := rt26
  let rt30 := rt29
  let rt33 := rt30
  let rt34 := rt33
  let rt37 := rt34
  let rt38 := rt37
  let rt41 := rt38
  let rt43 := rt41
  let rt46 := rt45
  let rt48 := rt46
  let rt50 := rt48
  let rt52 := rt50
  let rt55 := rt52
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__build_child_profiler_args_L143_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt11 rt13 rt15 rt16 rt18 rt21 rt22 rt25 rt26 rt29 rt30 rt33 rt34 rt37 rt38 rt41 rt43 rt45 rt46 rt48 rt50 rt52 rt55 rt58 g1 arg0 a4 res5 m8 .null g10 call12 call14 a17 a19 a23 a27 a31 a35 a39 g42 call44 a49 m53 .null a56 call57
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_29) (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 hp_35 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_44

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (k_5 : Val) (k_8 : Val) (k_10 : Val) (k_12 : Val) (k_13 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (arg5 : Val) (arg1 : Val) (arg2 : Val) (arg6 : Val) (arg4 : Val) (arg8 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__create_collector_L643_code k_5 k_8 k_10 k_12 k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (f.fast[5]? = some arg5) →
    (f.fast[6]? = some arg6) →
    (f.fast[8]? = some arg8) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "COLLECTOR_MAP" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (9 < f.fast.size) →
    ((call6 : Val) ≠ Val.none) →
    (ConcreteCompare 88 (arg0) (.str "diff_flamegraph") (.bool false)) →
    (ConcreteCompare 88 (arg0) (.str "binary") (.bool true)) →
    ((arg5 : Val) ≠ Val.none) →
    (kwNames (k_8) (rt7) = .ok kw12 (rt7)) →
    (ConcreteExtCall2 ext (call6) ((withSelf (.null) [arg5, arg1, arg2, arg6, arg4, arg8])) (kw12) (rt7) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (callkw13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 rt14 k_5 k_8 k_10 k_12 k_13 g1 m4 arg0 call6 arg5 arg1 arg2 arg6 arg4 arg8 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hgm_8 hcall_0 hp_12 hp_13 hp_14 hcm_15 hcm_16 hp_17 hp_18 hcall_1 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__create_collector_L643_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt14 k_5 k_8 k_10 k_12 k_13 g1 m4 .null arg0 call6 arg5 arg1 arg2 arg6 arg4 arg8 callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) hp_17 hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (call6 : Val) (arg1 : Val) (fmt10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__generate_output_filename_L703_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FORMAT_EXTENSIONS" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg0, .str "txt"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (arg0) (.str "heatmap") (.bool true)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt7) (rt11) (fmt10)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.str (String.join (([Val.str "heatmap_", fmt10] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt7 rt11 g1 m4 arg0 call6 arg1 fmt10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9 hp_10 hfm_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__generate_output_filename_L703_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 g1 m4 .null arg0 call6 arg1 fmt10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) hp_10 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_11)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt23 : Rt) (rt46 : Rt) (k_2 : Val) (k_3 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (cmp10 : Val) (g11 : Val) (a14 : Val) (arg1 : Val) (a16 : Val) (a18 : Val) (callkw22 : Val) (g24 : Val) (a27 : Val) (a29 : Val) (a31 : Val) (a33 : Val) (a37 : Val) (a39 : Val) (a41 : Val) (a43 : Val) (callkw45 : Val) (kw21 : List String) (kw44 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_live_attach_L1342_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_parse_mode" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "mode" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "PROFILING_MODE_WALL" (g7)) →
    (ConcreteCompare 103 (call5) (g7) (cmp10)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "LiveStatsCollector" (g11)) →
    (ConcreteAttrRead2 (rt6) (arg0) "sample_interval_usec" (a14)) →
    (ConcreteAttrRead2 (rt6) (arg0) "opcodes" (a16)) →
    (ConcreteAttrRead2 (rt6) (arg0) "async_aware" (a18)) →
    (ConcreteTruthy (rt6) (a18) false) →
    (kwNames (k_2) (rt6) = .ok kw21 (rt6)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14, cmp10, .str "tottime", Val.int 20, arg1, call5, a16, .none])) (kw21) (rt6) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt23) f "sample_live" (g24)) →
    (ConcreteAttrRead2 (rt23) (arg0) "duration" (a27)) →
    (ConcreteAttrRead2 (rt23) (arg0) "all_threads" (a29)) →
    (ConcreteAttrRead2 (rt23) (arg0) "realtime_stats" (a31)) →
    (ConcreteAttrRead2 (rt23) (arg0) "async_aware" (a33)) →
    (ConcreteTruthy (rt23) (a33) false) →
    (ConcreteAttrRead2 (rt23) (arg0) "native" (a37)) →
    (ConcreteAttrRead2 (rt23) (arg0) "gc" (a39)) →
    (ConcreteAttrRead2 (rt23) (arg0) "opcodes" (a41)) →
    (ConcreteAttrRead2 (rt23) (arg0) "blocking" (a43)) →
    (kwNames (k_3) (rt23) = .ok kw44 (rt23)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1, callkw22, a27, a29, a31, call5, .none, a37, a39, a41, a43])) (kw44) (rt23) (rt46) (callkw45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 57) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt6 rt23 rt46 k_2 k_3 g1 arg0 a4 call5 g7 cmp10 g11 a14 arg1 a16 a18 callkw22 g24 a27 a29 a31 a33 a37 a39 a41 a43 callkw45 kw21 kw44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hp_8 hlg_9 hcm_10 hp_11 hlg_12 hga_13 hga_14 hga_15 htr_16 hp_17 hcall_1 hp_21 hp_22 hlg_23 hga_24 hga_25 hga_26 hga_27 htr_28 hga_29 hga_30 hga_31 hga_32 hp_33 hcall_2 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt17 := rt15
  let rt20 := rt17
  let rt25 := rt23
  let rt26 := rt25
  let rt28 := rt26
  let rt30 := rt28
  let rt32 := rt30
  let rt35 := rt32
  let rt36 := rt35
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_live_attach_L1342_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt13 rt15 rt17 rt20 rt23 rt25 rt26 rt28 rt30 rt32 rt35 rt36 rt38 rt40 rt42 rt46 k_2 k_3 g1 arg0 a4 call5 g7 cmp10 g11 a14 arg1 a16 a18 callkw22 g24 a27 a29 a31 a33 a37 a39 a41 a43 callkw45 kw21 kw44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) hp_33 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_37

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (rt19 : Rt) (rt21 : Rt) (arg1 : Val) (a2 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (a11 : Val) (g12 : Val) (fmt14 : Val) (a17 : Val) (fmt18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_output_L834_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "format" (a2)) →
    (ConcreteCompare 88 (a2) (.str "binary") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "export" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead2 (rt9) (arg0) "filename" (a11)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "print" (g12)) →
    (∀ sv, (a11 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a11) (.null) (rt9) (rt15) (fmt14)) →
    (ConcreteAttrRead2 (rt15) (arg0) "total_samples" (a17)) →
    (∀ sv, (a17 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a17) (.null) (rt15) (rt19) (fmt18)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [.str (String.join (([Val.str "Binary profile written to ", fmt14, Val.str " (", fmt18, Val.str " samples)"] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt9 rt15 rt19 rt21 arg1 a2 arg0 m6 call8 a11 g12 fmt14 a17 fmt18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hgm_4 hcall_0 hp_8 hga_9 hp_10 hlg_11 hp_12 hfm_13 hga_14 hp_15 hfm_16 hcall_1 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt10 := rt9
  let rt13 := rt10
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_output_L834_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt10 rt13 rt15 rt16 rt19 rt21 arg1 a2 arg0 m6 .null call8 a11 g12 fmt14 a17 fmt18 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt25 : Rt) (k_2 : Val) (k_8 : Val) (k_9 : Val) (k_10 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (m10 : Val) (a13 : Val) (call14 : Val) (a19 : Val) (g22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_run_L1251_code k_2 k_8 k_9 k_10)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "module" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "path" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "exists" (m10)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "target" (a13)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [a13])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteTruthy (rt15) (call14) true) →
    (ConcreteAttrRead2 (rt15) (arg0) "live" (a19)) →
    (ConcreteTruthy (rt15) (a19) true) →
    (ConcreteGlobalRead (rt15) f "_handle_live_run" (g22)) →
    (ConcreteExtCall2 ext (g22) ((withSelf (.null) [arg0])) ([]) (rt15) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt15 rt25 k_2 k_8 k_9 k_10 arg0 a2 g5 a8 m10 a13 call14 a19 g22 call24 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hgm_5 hga_6 hcall_0 hp_10 htr_11 hga_12 htr_13 hlg_14 hcall_1 hp_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt17 := rt15
  let rt18 := rt17
  let rt21 := rt18
  let rt23 := rt21
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__handle_run_L1251_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt12 rt15 rt17 rt18 rt21 rt23 rt25 k_2 k_8 k_9 k_10 arg0 a2 g5 a8 m10 .null a13 call14 a19 g22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__parse_sampling_rate_L334_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "strip" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__parse_sampling_rate_L334_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_7 : Val) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__run_with_sync_L264_code k_1 k_7 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "socket" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 k_1 k_7 k_9 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__run_with_sync_L264_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_7 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt13 : Rt) (k_0 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (arg1 : Val) (callkw12 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__setup_child_monitor_L123_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_build_child_profiler_args" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_build_output_pattern" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "ChildProcessMonitor" (g9)) →
    (kwNames (k_0) (rt8) = .ok kw11 (rt8)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, call3, call7])) (kw11) (rt8) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (callkw12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt4 rt8 rt13 k_0 g1 arg0 call3 g5 call7 g9 arg1 callkw12 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hlg_14 hp_15 hcall_2 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__setup_child_monitor_L123_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt13 k_0 g1 arg0 call3 g5 call7 g9 arg1 callkw12 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_32 : Val) (k_45 : Val) (k_48 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__validate_args_L882_code k_32 k_45 k_48)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "command", .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (call3) (.str "replay") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 k_32 k_45 k_48 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__validate_args_L882_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 k_32 k_45 k_48 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt21 : Rt) (k_4 : Val) (ev1 : Val) (g3 : Val) (g8 : Val) (a11 : Val) (arg0 : Val) (fmt12 : Val) (fmt14 : Val) (call16 : Val) (g18 : Val) (arg2 : Val) (call20 : Val) (g22 : Val) (res26 : Val) (g28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__validate_replay_input_file_L746_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "open" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "OSError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "sys" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "exit" (a11)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt7) (rt13) (fmt12)) →
    (∀ sv, (ev1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (ev1) (.null) (rt13) (rt15) (fmt14)) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [.str (String.join (([Val.str "Error: Could not read input file ", fmt12, Val.str ": ", fmt14] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt17)) f "len" (g18)) →
    (((arg2 : Val) == Val.null) = false) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [arg2])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt17)) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "_BINARY_PROFILE_HEADER_SIZE" (g22)) →
    (ConcreteCompare 18 (call20) (g22) (.bool false)) →
    (ConcreteBinOp2 (rt21) 26 (arg2) (k_4) (res26)) →
    (ConcreteGlobalRead (rt21) f "_BINARY_PROFILE_MAGICS" (g28)) →
    (ConcreteContains (rt21) (g28) (res26) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 40) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt2 rt5 rt7 rt13 rt15 rt17 rt21 k_4 ev1 g3 g8 a11 arg0 fmt12 fmt14 call16 g18 arg2 call20 g22 res26 g28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2 hlg_3 hp_4 hp_5 hp_6 hlg_7 hga_8 hp_9 hfm_10 hp_11 hfm_12 hcall_0 hp_16 hp_17 hp_18 hp_19 hlg_20 hp_21 hcall_1 hp_25 hlg_26 hcm_27 hbo_28 hlg_29 hct_30
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := rt7
  let rt10 := rt9
  let rt19 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt17)
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  let rt29 := rt27
  let rt31 := rt29
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__validate_replay_input_file_L746_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt27 rt29 rt31 k_4 ev1 g3 g8 a11 arg0 fmt12 fmt14 call16 g18 arg2 call20 g22 res26 g28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) hp_11 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) hp_21 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_30)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__wait_for_ready_signal_L234_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_cli_py__wait_for_ready_signal_L234_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt8 : Rt) (mp1 : Val) (mp4 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_collector_py__build_task_graph_L71_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (1 < f.fast.size) →
    (mkDict (rt2) = .ok mp4 rt5) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt5) (rt8) f "set" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 6 } (ev7) (rt8))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 rt5 rt8 mp1 mp4 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_2 hp_3 hp_5 hlge_6
  let rt3 := rt2
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_collector_py__build_task_graph_L71_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt6 rt8 mp1 mp4 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 hp_3 (fun e => concrete_dictFromItems_nil e _ _) hp_5 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_6)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__format_frame_L123_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_frame_fields" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__format_frame_L123_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (g17 : Val) (call19 : Val) (g21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__frame_fields_L46_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "getattr" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, .str "filename", .str ""])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "getattr" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0, .str "location", .none])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "getattr" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg0, .str "qualname", .none])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call19 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt20) f "getattr" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg0, .str "opcode", .none])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.ref (rt24).heap.size) { { rt24 with heap := (rt24).heap.push (.tuple ([call11, call15, call19, call23] : List Val).toArray) } with pyRecursionRemaining := ({ rt24 with heap := (rt24).heap.push (.tuple ([call11, call15, call19, call23] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 rt12 rt16 rt20 rt24 g1 arg0 g3 call5 g9 call11 g13 call15 g17 call19 g21 call23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hlg_20 hcall_3 hp_24 hp_25 hp_26 hlg_27 hcall_4 hp_31 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__frame_fields_L46_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 g1 arg0 g3 call5 g9 call11 g13 call15 g17 call19 g21 call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 hp_26 (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 hp_32

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (arg1 : Val) (arg2 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__source_offsets_L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_location_field" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, Val.int 1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "_location_field" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg1, Val.int 2, .int (-1)])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_location_field" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, Val.int 3, .int (-1)])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteCompare 18 (call7) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt4 rt8 rt12 g1 arg1 arg2 call3 g5 call7 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hp_19 hcm_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__source_offsets_L153_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 g1 arg1 arg2 call3 g5 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__status_text_L72_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_STATUS_LABELS" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py__status_text_L72_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt12 : Rt) (rt20 : Rt) (rt22 : Rt) (k_4 : Val) (arg2 : Val) (g1 : Val) (arg3 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (arg0 : Val) (call9 : Val) (call11 : Val) (arg1 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (fmt21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py_format_stack_dump_L245_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_theme_for" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) f "list" (g5)) →
    (ConcreteGlobalRead ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) f "_iter_dump_sections" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0])) ([]) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt12) (call11) false) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalRead (rt12) f "_color" (g15)) →
    (ConcreteAttrRead2 (rt12) (call3) "warning" (a18)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [.str "No Python stacks found", a18, call3])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (∀ sv, (call19 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call19) (.null) (rt20) (rt22) (fmt21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.str (String.join (([fmt21, Val.str "\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt4 rt10 rt12 rt20 rt22 k_4 arg2 g1 arg3 call3 g5 g7 arg0 call9 call11 arg1 g15 a18 call19 fmt21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hcall_0 hp_9 hp_10 hp_11 hlg_12 hlg_13 hcall_1 hp_17 hcall_2 hp_21 hp_22 htr_23 hp_24 hlg_25 hga_26 hcall_3 hp_30 hp_31 hfm_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := { rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }
  let rt8 := rt6
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave22aw.w22aw_Lib_profiling_sampling_dump_py_format_stack_dump_L245_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt22 k_4 arg2 g1 arg3 call3 g5 g7 arg0 call9 call11 arg1 g15 a18 call19 fmt21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_32)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__finalize_markers_L704_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "last_sample_time" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__finalize_markers_L704_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (res1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__get_or_create_frame_L659_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (.str "_frameCache") (res1)) →
    (5 < f.fast.size) →
    (ConcreteCompare 188 (arg4) (Val.int 0) (.bool false)) →
    (6 < f.fast.size) →
    (ConcreteContains ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg2, arg3, .none] : List Val).toArray) }) (res1) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) true) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg2, arg3, .none] : List Val).toArray) }) 26 (res1) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 20) f none rt = .ok (res7) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg2, arg3, .none] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg2, arg3, .none] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt arg1 res1 arg2 arg3 arg4 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hbo_4 hp_5 hcm_6 hp_7 hct_8 hbo_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := { rt3 with heap := (rt3).heap.push (.tuple ([arg2, arg3, .none] : List Val).toArray) }
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__get_or_create_frame_L659_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt8 arg1 res1 arg2 arg3 arg4 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) hp_7 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_8) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (arg0 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_head_L822_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteAttrErr (rt2) (rt5) (arg0) "interval" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 6 } (ev4) (rt5))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 rt5 mp1 arg0 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__profile_head_L822_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 arg0 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_3)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__record_stack_sample_L361_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_process_stack" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_33_thm : b_33_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__record_stack_sample_L361_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_profile_L880_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_34_thm : b_34_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_profile_L880_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_16 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_thread_L898_code k_16)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg3) (.str "_spill") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 k_16 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector__stream_thread_L898_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_16 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_13 : Val) (arg0 : Val) (a2 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_collect_L222_code k_13)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "exported" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt k_13 arg0 a2 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 htr_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_collect_L222_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 k_13 arg0 a2 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) hp_4 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt11 : Rt) (rt13 : Rt) (rt14 : Rt) (rt20 : Rt) (rt21 : Rt) (rt23 : Rt) (rt24 : Rt) (rt31 : Rt) (rt36 : Rt) (rt41 : Rt) (rt57 : Rt) (rt59 : Rt) (rt68 : Rt) (rt71 : Rt) (rt74 : Rt) (rt76 : Rt) (rt83 : Rt) (rt85 : Rt) (rt91 : Rt) (rt92 : Rt) (rt94 : Rt) (rt99 : Rt) (rt105 : Rt) (rt111 : Rt) (rt116 : Rt) (rt120 : Rt) (rt122 : Rt) (rt126 : Rt) (k_1 : Val) (k_2 : Val) (k_5 : Val) (k_7 : Val) (k_11 : Val) (arg8 : Val) (arg9 : Val) (arg0 : Val) (a4 : Val) (g7 : Val) (a10 : Val) (call12 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (fn22 : Val) (g25 : Val) (a28 : Val) (callkw30 : Val) (m33 : Val) (call35 : Val) (m38 : Val) (call40 : Val) (g42 : Val) (a45 : Val) (m47 : Val) (g49 : Val) (a52 : Val) (m54 : Val) (arg1 : Val) (call56 : Val) (call58 : Val) (g62 : Val) (a65 : Val) (callkw67 : Val) (sm69 : Val) (sself70 : Val) (sm72 : Val) (sself73 : Val) (call75 : Val) (a78 : Val) (m80 : Val) (call82 : Val) (call84 : Val) (g86 : Val) (a89 : Val) (call90 : Val) (dv93 : Val) (m96 : Val) (call98 : Val) (m101 : Val) (callkw104 : Val) (g106 : Val) (a109 : Val) (call110 : Val) (m113 : Val) (call115 : Val) (g117 : Val) (fmt119 : Val) (call121 : Val) (g123 : Val) (call125 : Val) (kw29 : List String) (kw66 : List String) (kw103 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_L733_code k_1 k_2 k_5 k_7 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg8)) } = rt1) →
    (8 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg9)) } = rt2) →
    (9 < f.fast.size) →
    (ConcreteAttrRead2 (rt2) (arg0) "sample_count" (a4)) →
    (ConcreteCompare 148 (a4) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt2) f "itertools" (g7)) →
    (ConcreteAttrRead2 (rt2) (g7) "cycle" (a10)) →
    (ConcreteExtListExtend ext (.ref (rt2).heap.size) (k_11) ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) (rt11)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [.ref (rt2).heap.size])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call12) (rt13) = .ok () rt14) →
    (ConcreteGlobalRead (rt14) f "threading" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "Event" (a18)) →
    (ConcreteExtCall2 ext (a18) ((withSelf (.null) [])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (cellSet (Val.ref (rt1).heap.size) (call19) (rt20) = .ok () rt21) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt21 with heap := (rt21).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size] : List Val).toArray) }) = .ok fn22 rt23) →
    ((setFuncAttrBody 8 (.ref (rt21).heap.size) (fn22) : RM Unit) (rt23) = .ok () rt24) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "threading" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "Thread" (a28)) →
    (kwNames (k_2) (rt24) = .ok kw29 (rt24)) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [fn22, .bool true])) (kw29) (rt24) (rt31) (callkw30)) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt31) (callkw30) "start" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt36) (arg0) "_prepare_for_serialization" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteGlobalRead (rt41) f "os" (g42)) →
    (ConcreteAttrRead2 (rt41) (g42) "path" (a45)) →
    (ConcreteMethodRead (rt41) (a45) "dirname" (m47)) →
    (ConcreteGlobalRead (rt41) f "os" (g49)) →
    (ConcreteAttrRead2 (rt41) (g49) "path" (a52)) →
    (ConcreteMethodRead (rt41) (a52) "abspath" (m54)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [arg1])) ([]) (rt41) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [call56])) ([]) (rt57) (rt59) (call58)) →
    (rt59.pendingExc = .null) →
    (ConcreteTruthy (rt59) (call58) true) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt59) f "tempfile" (g62)) →
    (ConcreteAttrRead2 (rt59) (g62) "NamedTemporaryFile" (a65)) →
    (kwNames (k_5) (rt59) = .ok kw66 (rt59)) →
    (ConcreteExtCall2 ext (a65) ((withSelf (.null) [.str "w", call58, .bool false])) (kw66) (rt59) (rt68) (callkw67)) →
    (rt68.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw67) (specialName 1) (rt68) (rt71) (some (sm69, sself70))) →
    (ConcreteExtLookupSpecial ext (callkw67) (specialName 0) (rt71) (rt74) (some (sm72, sself73))) →
    (ConcreteExtCall2 ext (sm72) ((withSelf (sself73) [])) ([]) (rt74) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 (rt76) (call75) "name" (a78)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt76) (arg0) "_stream_profile" (m80)) →
    (ConcreteExtCall2 ext (m80) ((withSelf (.null) [call75])) ([]) (rt76) (rt83) (call82)) →
    (rt83.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm69) ((withSelf (sself70) [.none, .none, .none])) ([]) (rt83) (rt85) (call84)) →
    (rt85.pendingExc = .null) →
    (ConcreteGlobalRead (rt85) f "os" (g86)) →
    (ConcreteAttrRead2 (rt85) (g86) "replace" (a89)) →
    (ConcreteExtCall2 ext (a89) ((withSelf (.null) [a78, arg1])) ([]) (rt85) (rt91) (call90)) →
    (rt91.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrWrite (rt91) (rt92) (arg0) "exported" (.bool true)) →
    (cellGet (Val.ref (rt1).heap.size) (rt92) = .ok dv93 rt94) →
    ((dv93 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt94) (dv93) "set" (m96)) →
    (ConcreteExtCall2 ext (m96) ((withSelf (.null) [])) ([]) (rt94) (rt99) (call98)) →
    (rt99.pendingExc = .null) →
    (ConcreteMethodRead (rt99) (callkw30) "join" (m101)) →
    (kwNames (k_7) (rt99) = .ok kw103 (rt99)) →
    (ConcreteExtCall2 ext (m101) ((withSelf (.null) [.float (UInt64.ofNat 4607182418800017408)])) (kw103) (rt99) (rt105) (callkw104)) →
    (rt105.pendingExc = .null) →
    (ConcreteGlobalRead (rt105) f "time" (g106)) →
    (ConcreteAttrRead2 (rt105) (g106) "sleep" (a109)) →
    (ConcreteExtCall2 ext (a109) ((withSelf (.null) [.float (UInt64.ofNat 4576918229304087675)])) ([]) (rt105) (rt111) (call110)) →
    (rt111.pendingExc = .null) →
    ((a78 : Val) = Val.none) →
    (ConcreteMethodRead (rt111) (arg0) "_cleanup_spills" (m113)) →
    (ConcreteExtCall2 ext (m113) ((withSelf (.null) [])) ([]) (rt111) (rt116) (call115)) →
    (rt116.pendingExc = .null) →
    (ConcreteGlobalRead (rt116) f "print" (g117)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt116) (rt120) (fmt119)) →
    (ConcreteExtCall2 ext (g117) ((withSelf (.null) [.str (String.join (([Val.str "Gecko profile written to ", fmt119] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt120) (rt122) (call121)) →
    (rt122.pendingExc = .null) →
    (ConcreteGlobalRead (rt122) f "print" (g123)) →
    (ConcreteExtCall2 ext (g123) ((withSelf (.null) [.str "Open in Firefox Profiler: https://profiler.firefox.com/"])) ([]) (rt122) (rt126) (call125)) →
    (rt126.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 137) f none rt = .ok (.bool true) { rt126 with pyRecursionRemaining := (rt126).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt1 rt2 rt11 rt13 rt14 rt20 rt21 rt23 rt24 rt31 rt36 rt41 rt57 rt59 rt68 rt71 rt74 rt76 rt83 rt85 rt91 rt92 rt94 rt99 rt105 rt111 rt116 rt120 rt122 rt126 k_1 k_2 k_5 k_7 k_11 arg8 arg9 arg0 a4 g7 a10 call12 g15 a18 call19 fn22 g25 a28 callkw30 m33 call35 m38 call40 g42 a45 m47 g49 a52 m54 arg1 call56 call58 g62 a65 callkw67 sm69 sself70 sm72 sself73 call75 a78 m80 call82 call84 g86 a89 call90 dv93 m96 call98 m101 callkw104 g106 a109 call110 m113 call115 g117 fmt119 call121 g123 call125 kw29 kw66 kw103 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hga_8 hcm_9 hlg_10 hga_11 hle_12 hcall_0 hp_16 hp_17 hlg_18 hga_19 hcall_1 hp_23 hp_24 hp_25 hp_26 hp_27 hlg_28 hga_29 hp_30 hcall_2 hp_34 hp_35 hgm_36 hcall_3 hp_40 hp_41 hp_42 hgm_43 hcall_4 hp_47 hlg_48 hga_49 hgm_50 hlg_51 hga_52 hgm_53 hcall_5 hp_57 hcall_6 hp_61 htr_62 hp_63 hlg_64 hga_65 hp_66 hcall_7 hp_70 hls_71 hls_72 hcall_8 hp_76 hp_77 hga_78 hp_79 hgm_80 hcall_9 hp_84 hcall_10 hp_88 hlg_89 hga_90 hcall_11 hp_94 hp_95 hsa_96 hp_97 hp_98 hgm_99 hcall_12 hp_103 hgm_104 hp_105 hcall_13 hp_109 hlg_110 hga_111 hcall_14 hp_115 hp_116 hgm_117 hcall_15 hp_121 hlg_122 hp_123 hfm_124 hcall_16 hp_128 hlg_129 hcall_17 hp_133
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt16 := rt14
  let rt17 := rt16
  let rt26 := rt24
  let rt27 := rt26
  let rt32 := rt31
  let rt37 := rt36
  let rt43 := rt41
  let rt44 := rt43
  let rt46 := rt44
  let rt50 := rt46
  let rt51 := rt50
  let rt53 := rt51
  let rt61 := rt59
  let rt63 := rt61
  let rt64 := rt63
  let rt77 := rt76
  let rt79 := rt77
  let rt87 := rt85
  let rt88 := rt87
  let rt95 := rt94
  let rt100 := rt99
  let rt107 := rt105
  let rt108 := rt107
  let rt112 := rt111
  let rt118 := rt116
  let rt124 := rt122
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoCollector_export_L733_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt8 rt9 rt11 rt13 rt14 rt16 rt17 rt20 rt21 rt23 rt24 rt26 rt27 rt31 rt32 rt36 rt37 rt41 rt43 rt44 rt46 rt50 rt51 rt53 rt57 rt59 rt61 rt63 rt64 rt68 rt71 rt74 rt76 rt77 rt79 rt83 rt85 rt87 rt88 rt91 rt92 rt94 rt95 rt99 rt100 rt105 rt107 rt108 rt111 rt112 rt116 rt118 rt120 rt122 rt124 rt126 k_1 k_2 k_5 k_7 k_11 arg8 arg9 arg0 a4 g7 a10 call12 g15 a18 call19 fn22 g25 a28 callkw30 m33 .null call35 m38 .null call40 g42 a45 m47 .null g49 a52 m54 .null arg1 call56 call58 g62 a65 callkw67 sm69 sself70 sm72 sself73 call75 a78 m80 .null call82 call84 g86 a89 call90 dv93 m96 .null call98 m101 .null callkw104 g106 a109 call110 m113 .null call115 g117 fmt119 call121 g123 call125 kw29 kw66 kw103
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 hp_25 hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) hp_30 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_34 hp_35 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_40 hp_41 hp_42 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 (concrete_loadGlobal_of_read _ _ _ _ hlg_48) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_49) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concrete_loadGlobal_of_read _ _ _ _ hlg_51) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_52) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_53) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_57 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_61 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_62) hp_63 (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) hp_66 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_70 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_71) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_72) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_76 hp_77 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_78) hp_79 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_84 (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_88 (concrete_loadGlobal_of_read _ _ _ _ hlg_89) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_90) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_94 hp_95 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_96) hp_97 hp_98 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_99) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_103 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_104) hp_105 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_109 (concrete_loadGlobal_of_read _ _ _ _ hlg_110) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_111) (concreteExtCall2_methodParts hcall_14 _) (concreteExtCall2_isFunction hcall_14 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_14) hp_115 hp_116 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_117) (concreteExtCall2_methodParts hcall_15 _) (concreteExtCall2_isFunction hcall_15 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_15) hp_121 (concrete_loadGlobal_of_read _ _ _ _ hlg_122) hp_123 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_124) (concreteExtCall2_methodParts hcall_16 _) (concreteExtCall2_isFunction hcall_16 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_16) hp_128 (concrete_loadGlobal_of_read _ _ _ _ hlg_129) (concreteExtCall2_methodParts hcall_17 _) (concreteExtCall2_isFunction hcall_17 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_17) hp_133

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoThreadSpill___init___L112_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (∀ sv, (arg2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormatErr ext (arg2) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hfme_2
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_GeckoThreadSpill___init___L112_wp.1) P (concreteOMExt2 P ext) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_format_of_err P ext ctx hfme_2)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt19 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (res10 : Val) (m13 : Val) (call15 : Val) (res17 : Val) (g20 : Val) (a23 : Val) (call24 : Val) (a27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_SpillColumn_append_L84_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "buffer" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_JSON_ENCODER" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "encode" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 0 (call8) (.str "\n") (res10)) →
    (ConcreteMethodRead (rt9) (res10) "encode" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [.str "utf-8"])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteBinOp2 (rt16) 13 (a2) (call15) (res17)) →
    (ConcreteAttrWrite (rt16) (rt19) (arg0) "buffer" (res17)) →
    (ConcreteGlobalRead (rt19) f "len" (g20)) →
    (ConcreteAttrRead2 (rt19) (arg0) "buffer" (a23)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [a23])) ([]) (rt19) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrRead2 (rt25) (arg0) "_buffer_bytes" (a27)) →
    (ConcreteCompare 188 (call24) (a27) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt9 rt16 rt19 rt25 arg0 a2 g3 m6 arg1 call8 res10 m13 call15 res17 g20 a23 call24 a27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hlg_3 hgm_4 hcall_0 hp_8 hbo_9 hgm_10 hcall_1 hp_14 hbo_15 hsa_16 hlg_17 hga_18 hcall_2 hp_22 hga_23 hcm_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt11 := rt9
  let rt12 := rt11
  let rt18 := rt16
  let rt21 := rt19
  let rt22 := rt21
  let rt26 := rt25
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py_SpillColumn_append_L84_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt11 rt12 rt16 rt18 rt19 rt21 rt22 rt25 rt26 rt28 arg0 a2 g3 m6 .null arg1 call8 res10 m13 .null call15 res17 g20 a23 call24 a27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_24)

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py__stream_array_L994_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py__stream_array_L994_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py__stream_column_table_L983_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "write" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_gecko_collector_py__stream_column_table_L983_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector___init___L344_code)) →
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
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector___init___L344_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (rt21 : Rt) (rt36 : Rt) (rt41 : Rt) (rt47 : Rt) (rt49 : Rt) (rt51 : Rt) (rt53 : Rt) (rt55 : Rt) (rt57 : Rt) (k_4 : Val) (k_5 : Val) (arg3 : Val) (m2 : Val) (arg1 : Val) (call4 : Val) (arg4 : Val) (m7 : Val) (call9 : Val) (arg0 : Val) (m14 : Val) (arg7 : Val) (call16 : Val) (g18 : Val) (call20 : Val) (cmp23 : Val) (a29 : Val) (m33 : Val) (call35 : Val) (m38 : Val) (arg2 : Val) (call40 : Val) (fmt46 : Val) (fmt48 : Val) (fmt50 : Val) (fmt52 : Val) (fmt54 : Val) (fmt56 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__build_line_html_L831_code k_4 k_5)) →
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
    (f.fast[7]? = some arg7) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) "get" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg4) "get" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, Val.int 0])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteCompare 148 (call4) (Val.int 0) (.bool false)) →
    (12 < f.fast.size) →
    (15 < f.fast.size) →
    (16 < f.fast.size) →
    (17 < f.fast.size) →
    (18 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "_get_bytecode_data_for_line" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg7, arg1])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (19 < f.fast.size) →
    (ConcreteGlobalRead (rt17) f "len" (g18)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [call16])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteCompare 132 (call20) (Val.int 0) (cmp23)) →
    (ConcreteTruthy (rt21) (cmp23) false) →
    (20 < f.fast.size) →
    (21 < f.fast.size) →
    (22 < f.fast.size) →
    (ConcreteTruthy (rt21) (cmp23) false) →
    (ConcreteAttrRead2 (rt21) (arg0) "opcodes_enabled" (a29)) →
    (ConcreteTruthy (rt21) (a29) false) →
    (ConcreteMethodRead (rt21) (arg0) "_build_navigation_buttons" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [arg7, arg1])) ([]) (rt21) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (27 < f.fast.size) →
    (ConcreteMethodRead (rt36) (arg0) "_render_source_with_highlights" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [arg2, arg1, arg7, call16])) ([]) (rt36) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (28 < f.fast.size) →
    (ConcreteTruthy (rt41) (.str "") false) →
    (29 < f.fast.size) →
    (30 < f.fast.size) →
    (ConcreteTruthy (rt41) (cmp23) false) →
    (ConcreteExtFormat ext (Val.int 0) (.str ".3f") (rt41) (rt47) (fmt46)) →
    (ConcreteExtFormat ext (Val.int 0) (.str ".3f") (rt47) (rt49) (fmt48)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt49) (rt51) (fmt50)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt51) (rt53) (fmt52)) →
    (∀ sv, (call40 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call40) (.null) (rt53) (rt55) (fmt54)) →
    (∀ sv, (call35 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call35) (.null) (rt55) (rt57) (fmt56)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 115) f none rt = .ok (.str (String.join (([Val.str "        <div class=\"code-line\" data-self-intensity=\"", fmt46, Val.str "\" data-cumulative-intensity=\"", fmt48, Val.str "\" ", Val.str "", Val.str "id=\"line-", fmt50, Val.str "\"", Val.str "", Val.str ">\n            <div class=\"line-number\">", fmt52, Val.str "</div>\n            <div class=\"line-samples-self\">", Val.str "", Val.str "</div>\n            <div class=\"line-samples-cumulative\">", Val.str "", Val.str "</div>\n            ", Val.str "", Val.str "\n            <div class=\"line-content\">", fmt54, Val.str "</div>\n            ", fmt56, Val.str "\n        </div>\n", Val.str ""] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 rt10 rt17 rt21 rt36 rt41 rt47 rt49 rt51 rt53 rt55 rt57 k_4 k_5 arg3 m2 arg1 call4 arg4 m7 call9 arg0 m14 arg7 call16 g18 call20 cmp23 a29 m33 call35 m38 arg2 call40 fmt46 fmt48 fmt50 fmt52 fmt54 fmt56 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16 hp_17 hcm_18 hp_19 hp_20 hp_21 hp_22 hp_23 hgm_24 hcall_2 hp_28 hp_29 hlg_30 hcall_3 hp_34 hcm_35 htr_36 hp_37 hp_38 hp_39 htr_40 hga_41 htr_42 hgm_43 hcall_4 hp_47 hp_48 hgm_49 hcall_5 hp_53 hp_54 htr_55 hp_56 hp_57 htr_58 hfm_59 hfm_60 hp_61 hfm_62 hp_63 hfm_64 hp_65 hfm_66 hp_67 hfm_68
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt19 := rt17
  let rt22 := rt21
  let rt25 := rt22
  let rt27 := rt25
  let rt28 := rt27
  let rt31 := rt28
  let rt32 := rt31
  let rt37 := rt36
  let rt43 := rt41
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__build_line_html_L831_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt17 rt19 rt21 rt22 rt25 rt27 rt28 rt31 rt32 rt36 rt37 rt41 rt43 rt45 rt47 rt49 rt51 rt53 rt55 rt57 k_4 k_5 arg3 m2 .null arg1 call4 arg4 m7 .null call9 arg0 m14 .null arg7 call16 g18 call20 cmp23 a29 m33 .null call35 m38 .null arg2 call40 fmt46 fmt48 fmt50 fmt52 fmt54 fmt56
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) hp_19 hp_20 hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 hp_29 (concrete_loadGlobal_of_read _ _ _ _ hlg_30) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_34 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) hp_37 hp_38 hp_39 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_42) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 hp_48 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53 hp_54 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_55) hp_56 hp_57 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_58) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_59) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_60) hp_61 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_62) hp_63 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_64) hp_65 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_66) hp_67 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_68)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt21 : Rt) (rt23 : Rt) (rt25 : Rt) (rt37 : Rt) (rt39 : Rt) (rt41 : Rt) (rt49 : Rt) (rt55 : Rt) (rt60 : Rt) (rt65 : Rt) (rt69 : Rt) (rt71 : Rt) (k_1 : Val) (arg1 : Val) (arg2 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m11 : Val) (a14 : Val) (m16 : Val) (g18 : Val) (call20 : Val) (call22 : Val) (call24 : Val) (m27 : Val) (a30 : Val) (m32 : Val) (g34 : Val) (call36 : Val) (call38 : Val) (call40 : Val) (m45 : Val) (callkw48 : Val) (m51 : Val) (callkw54 : Val) (m57 : Val) (call59 : Val) (m62 : Val) (call64 : Val) (fmt68 : Val) (fmt70 : Val) (kw47 : List String) (kw53 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__build_navigation_buttons_L1042_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (arg0) "line_to_function" (a2)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt7) (call6) false) →
    (ConcreteMethodRead (rt7) (arg0) "_deduplicate_by_function" (m11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "callers_graph" (a14)) →
    (ConcreteMethodRead (rt7) (a14) "get" (m16)) →
    (ConcreteGlobalRead (rt7) f "set" (g18)) →
    (ConcreteExtCall2 ext (g18) ((withSelf (.null) [])) ([]) (rt7) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (rt25) (arg0) "_deduplicate_by_function" (m27)) →
    (ConcreteAttrRead2 (rt25) (arg0) "call_graph" (a30)) →
    (ConcreteMethodRead (rt25) (a30) "get" (m32)) →
    (ConcreteGlobalRead (rt25) f "set" (g34)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [])) ([]) (rt25) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [call38])) ([]) (rt39) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt41) (call6) false) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt41) (arg0) "_get_edge_counts" (m45)) →
    (kwNames (k_1) (rt41) = .ok kw47 (rt41)) →
    (ConcreteExtCall2 ext (m45) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, call24, .bool true])) (kw47) (rt41) (rt49) (callkw48)) →
    (rt49.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteMethodRead (rt49) (arg0) "_get_edge_counts" (m51)) →
    (kwNames (k_1) (rt49) = .ok kw53 (rt49)) →
    (ConcreteExtCall2 ext (m51) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, call40, .bool false])) (kw53) (rt49) (rt55) (callkw54)) →
    (rt55.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteMethodRead (rt55) (arg0) "_create_navigation_button" (m57)) →
    (ConcreteExtCall2 ext (m57) ((withSelf (.null) [callkw48, .str "caller", .str "▲"])) ([]) (rt55) (rt60) (call59)) →
    (rt60.pendingExc = .null) →
    (12 < f.fast.size) →
    (ConcreteMethodRead (rt60) (arg0) "_create_navigation_button" (m62)) →
    (ConcreteExtCall2 ext (m62) ((withSelf (.null) [callkw54, .str "callee", .str "▼"])) ([]) (rt60) (rt65) (call64)) →
    (rt65.pendingExc = .null) →
    (13 < f.fast.size) →
    (ConcreteTruthy (rt65) (call59) true) →
    (∀ sv, (call59 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call59) (.null) (rt65) (rt69) (fmt68)) →
    (∀ sv, (call64 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call64) (.null) (rt69) (rt71) (fmt70)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 80) f none rt = .ok (.str (String.join (([Val.str "<div class=\"line-nav-buttons\">", fmt68, fmt70, Val.str "</div>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 rt21 rt23 rt25 rt37 rt39 rt41 rt49 rt55 rt60 rt65 rt69 rt71 k_1 arg1 arg2 arg0 a2 m4 call6 m11 a14 m16 g18 call20 call22 call24 m27 a30 m32 g34 call36 call38 call40 m45 callkw48 m51 callkw54 m57 call59 m62 call64 fmt68 fmt70 kw47 kw53 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 htr_11 hgm_12 hga_13 hgm_14 hlg_15 hcall_1 hp_19 hcall_2 hp_23 hcall_3 hp_27 hp_28 hgm_29 hga_30 hgm_31 hlg_32 hcall_4 hp_36 hcall_5 hp_40 hcall_6 hp_44 hp_45 htr_46 hp_47 hgm_48 hp_49 hcall_7 hp_53 hp_54 hgm_55 hp_56 hcall_8 hp_60 hp_61 hgm_62 hcall_9 hp_66 hp_67 hgm_68 hcall_10 hp_72 hp_73 htr_74 hp_75 hfm_76 hp_77 hfm_78
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  let rt3 := rt1
  let rt9 := rt7
  let rt10 := rt9
  let rt13 := rt10
  let rt15 := rt13
  let rt19 := rt15
  let rt26 := rt25
  let rt29 := rt26
  let rt31 := rt29
  let rt35 := rt31
  let rt43 := rt41
  let rt44 := rt43
  let rt50 := rt49
  let rt56 := rt55
  let rt61 := rt60
  let rt67 := rt65
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__build_navigation_buttons_L1042_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt10 rt13 rt15 rt19 rt21 rt23 rt25 rt26 rt29 rt31 rt35 rt37 rt39 rt41 rt43 rt44 rt49 rt50 rt55 rt56 rt60 rt61 rt65 rt67 rt69 rt71 k_1 arg1 arg2 arg0 a2 m4 .null call6 m11 .null a14 m16 .null g18 call20 call22 call24 m27 .null a30 m32 .null g34 call36 call38 call40 m45 .null callkw48 m51 .null callkw54 m57 .null call59 m62 .null call64 fmt68 fmt70 kw47 kw53
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 hp_45 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) hp_47 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_48) hp_49 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_53 hp_54 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_55) hp_56 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_60 hp_61 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_62) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_66 hp_67 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_68) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_72 hp_73 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_74) hp_75 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_76) hp_77 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_78)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__calculate_file_stats_L666_code k_4 k_5 k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "file_samples" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 k_4 k_5 k_6 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__calculate_file_stats_L666_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 k_5 k_6 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt22 : Rt) (rt30 : Rt) (rt36 : Rt) (rt38 : Rt) (rt40 : Rt) (rt42 : Rt) (arg1 : Val) (res1 : Val) (res5 : Val) (g7 : Val) (res9 : Val) (res11 : Val) (call13 : Val) (g15 : Val) (res17 : Val) (res19 : Val) (call21 : Val) (g23 : Val) (res25 : Val) (res27 : Val) (call29 : Val) (res31 : Val) (res33 : Val) (fmt35 : Val) (fmt37 : Val) (fmt39 : Val) (fmt41 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__format_specialization_color_L1018_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 11 (arg1) (.float (UInt64.ofNat 4636737291354636288)) (res1)) →
    (2 < f.fast.size) →
    (ConcreteCompare 188 (res1) (.float (UInt64.ofNat 4602678819172646912)) (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (res1) (Val.int 2) (res5)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (Val.int 97) (res5) (res9)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (Val.int 158) (res9) (res11)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [res11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "int" (g15)) →
    (ConcreteBinOp2 (rt14) 5 (Val.int 22) (res5) (res17)) →
    (ConcreteBinOp2 (rt14) 0 (Val.int 158) (res17) (res19)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [res19])) ([]) (rt14) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "int" (g23)) →
    (ConcreteBinOp2 (rt22) 5 (Val.int 108) (res5) (res25)) →
    (ConcreteBinOp2 (rt22) 10 (Val.int 158) (res25) (res27)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [res27])) ([]) (rt22) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt30) 5 (.float (UInt64.ofNat 4598175219545276416)) (res1) (res31)) →
    (ConcreteBinOp2 (rt30) 0 (.float (UInt64.ofNat 4594572339843380019)) (res31) (res33)) →
    (7 < f.fast.size) →
    (∀ sv, (call13 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call13) (.null) (rt30) (rt36) (fmt35)) →
    (∀ sv, (call21 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call21) (.null) (rt36) (rt38) (fmt37)) →
    (∀ sv, (call29 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call29) (.null) (rt38) (rt40) (fmt39)) →
    (∀ sv, (res33 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res33) (.null) (rt40) (rt42) (fmt41)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (.str (String.join (([Val.str "rgba(", fmt35, Val.str ", ", fmt37, Val.str ", ", fmt39, Val.str ", ", fmt41, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt14 rt22 rt30 rt36 rt38 rt40 rt42 arg1 res1 res5 g7 res9 res11 call13 g15 res17 res19 call21 g23 res25 res27 call29 res31 res33 fmt35 fmt37 fmt39 fmt41 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hp_2 hcm_3 hbo_4 hp_5 hlg_6 hbo_7 hbo_8 hcall_0 hp_12 hp_13 hlg_14 hbo_15 hbo_16 hcall_1 hp_20 hp_21 hlg_22 hbo_23 hbo_24 hcall_2 hp_28 hp_29 hbo_30 hbo_31 hp_32 hp_33 hfm_34 hp_35 hfm_36 hp_37 hfm_38 hp_39 hfm_40
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt32 := rt30
  let rt34 := rt32
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__format_specialization_color_L1018_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 arg1 res1 res5 g7 res9 res11 call13 g15 res17 res19 call21 g23 res25 res27 call29 res31 res33 fmt35 fmt37 fmt39 fmt41
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_1) hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 hp_29 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) hp_32 hp_33 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_34) hp_35 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_36) hp_37 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_38) hp_39 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_40)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (k_12 : Val) (arg1 : Val) (arg2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__get_bytecode_data_for_line_L520_code k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) (rt2) (arg0) "line_opcodes" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 k_11 k_12 arg1 arg2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgae_4
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__get_bytecode_data_for_line_L520_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 k_12 arg1 arg2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_4)

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt14 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (a6 : Val) (m10 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__prepare_output_directory_L621_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Path" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (call3) "suffix" (a6)) →
    (ConcreteCompare 88 (a6) (.str ".html") (.bool false)) →
    (ConcreteMethodRead (rt4) (call3) "mkdir" (m10)) →
    (kwNames (k_2) (rt4) = .ok kw12 (rt4)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.bool true, .bool true])) (kw12) (rt4) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call3) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt4 rt14 k_2 g1 arg1 call3 a6 m10 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hga_7 hcm_8 hgm_9 hp_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__prepare_output_directory_L621_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt14 k_2 g1 arg1 call3 a6 m10 .null callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt11 : Rt) (k_9 : Val) (k_10 : Val) (k_11 : Val) (arg23 : Val) (arg24 : Val) (arg25 : Val) (arg26 : Val) (arg27 : Val) (arg28 : Val) (arg1 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__render_source_with_highlights_L926_code k_9 k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[23]? = some arg23) →
    (f.fast[24]? = some arg24) →
    (f.fast[25]? = some arg25) →
    (f.fast[26]? = some arg26) →
    (f.fast[27]? = some arg27) →
    (f.fast[28]? = some arg28) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg23)) } = rt1) →
    (23 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg24)) } = rt2) →
    (24 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg25)) } = rt3) →
    (25 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg26)) } = rt4) →
    (26 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg27)) } = rt5) →
    (27 < f.fast.size) →
    ({ (rt5) with heap := (rt5).heap.push (.cell (arg28)) } = rt6) →
    (28 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg1) "rstrip" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "\n"])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.str "") { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt11 k_9 k_10 k_11 arg23 arg24 arg25 arg26 arg27 arg28 arg1 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 hgm_19 hcall_0 hp_23 hp_24 htr_25
  let rt7 := rt6
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector__render_source_with_highlights_L926_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt11 rt13 k_9 k_10 k_11 arg23 arg24 arg25 arg26 arg27 arg28 arg1 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hp_15 hp_16 hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23 hp_24 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_process_frames_L412_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_total_samples" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py_HeatmapCollector_process_frames_L412_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py__TemplateLoader___init___L60_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "index_template" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "file_template" (.none)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "index_css" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "index_js" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "file_css" (.none)) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "file_js" (.none)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "logo_html" (.none)) →
    (ConcreteMethodRead (rt7) (arg0) "_load_templates" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt12 arg0 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hsa_1 hsa_2 hsa_3 hsa_4 hsa_5 hsa_6 hsa_7 hgm_8 hcall_0 hp_12
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py__TemplateLoader___init___L60_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt12 arg0 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_1) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py__TreeBuilder__calculate_node_stats_L157_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "files" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgae_3
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_heatmap_collector_py__TreeBuilder__calculate_node_stats_L157_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector___init___L93_code k_0)) →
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
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector___init___L93_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt22 : Rt) (rt27 : Rt) (rt32 : Rt) (rt39 : Rt) (arg0 : Val) (m2 : Val) (arg2 : Val) (call4 : Val) (m7 : Val) (arg3 : Val) (call9 : Val) (m12 : Val) (arg1 : Val) (call14 : Val) (res16 : Val) (m19 : Val) (call21 : Val) (m24 : Val) (call26 : Val) (m29 : Val) (call31 : Val) (a34 : Val) (m36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__get_or_create_frame_id_L204_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_location_to_export_fields" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_intern_string" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg3])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "_intern_string" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt15) 26 (call4) (.str "line") (res16)) →
    (ConcreteMethodRead (rt15) (call4) "get" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [.str "end_line"])) ([]) (rt15) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteMethodRead (rt22) (call4) "get" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [.str "col"])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (call4) "get" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [.str "end_col"])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt32 with heap := (rt32).heap.push (.tuple ([call14, call9, res16, call21, call26, call31] : List Val).toArray) }) (arg0) "_frame_to_id" (a34)) →
    (ConcreteMethodRead ({ rt32 with heap := (rt32).heap.push (.tuple ([call14, call9, res16, call21, call26, call31] : List Val).toArray) }) (a34) "get" (m36)) →
    (ConcreteExtCall2 ext (m36) ((withSelf (.null) [.ref (rt32).heap.size])) ([]) ({ rt32 with heap := (rt32).heap.push (.tuple ([call14, call9, res16, call21, call26, call31] : List Val).toArray) }) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (8 < f.fast.size) →
    ((call38 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (call38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt5 rt10 rt15 rt22 rt27 rt32 rt39 arg0 m2 arg2 call4 m7 arg3 call9 m12 arg1 call14 res16 m19 call21 m24 call26 m29 call31 a34 m36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hgm_10 hcall_1 hp_14 hp_15 hgm_16 hcall_2 hp_20 hp_21 hbo_22 hgm_23 hcall_3 hp_27 hgm_28 hcall_4 hp_32 hgm_33 hcall_5 hp_37 hp_38 hga_39 hgm_40 hcall_6 hp_44 hp_45 hp_46
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt17 := rt15
  let rt18 := rt17
  let rt23 := rt22
  let rt28 := rt27
  let rt33 := { rt32 with heap := (rt32).heap.push (.tuple ([call14, call9, res16, call21, call26, call31] : List Val).toArray) }
  let rt35 := rt33
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__get_or_create_frame_id_L204_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt18 rt22 rt23 rt27 rt28 rt32 rt33 rt35 rt39 arg0 m2 .null arg2 call4 m7 .null arg3 call9 m12 .null arg1 call14 res16 m19 .null call21 m24 .null call26 m29 .null call31 a34 m36 .null call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_22) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_28) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 hp_38 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_40) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 hp_45 hp_46

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__location_to_export_fields_L245_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "normalize_location" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector__location_to_export_fields_L245_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_process_frames_L110_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_samples_total" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_jsonl_collector_py_JsonlCollector_process_frames_L110_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_common_path_prefixes_L255_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_common_path_prefixes_L255_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_current_result_source_L248_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "view_mode" (a2)) →
    (ConcreteCompare 88 (a2) (.str "ALL") (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "result" (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (a6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P f rt arg0 a2 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_current_result_source_L248_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg0 a2 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_current_thread_data_L241_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "view_mode" (a2)) →
    (ConcreteCompare 88 (a2) (.str "PER_THREAD") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_current_thread_data_L241_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (g12 : Val) (arg1 : Val) (g14 : Val) (res16 : Val) (res18 : Val) (g20 : Val) (res22 : Val) (g24 : Val) (res26 : Val) (call28 : Val) (sl30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__prepare_display_data_L424_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "elapsed_time" (a2)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "build_stats_list" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "finished" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "max" (g12)) →
    (ConcreteGlobalRead (rt7) f "HEADER_LINES" (g14)) →
    (ConcreteBinOp2 (rt7) 10 (arg1) (g14) (res16)) →
    (ConcreteBinOp2 (rt7) 10 (res16) (Val.int 0) (res18)) →
    (ConcreteGlobalRead (rt7) f "FOOTER_LINES" (g20)) →
    (ConcreteBinOp2 (rt7) 10 (res18) (g20) (res22)) →
    (ConcreteGlobalRead (rt7) f "SAFETY_MARGIN" (g24)) →
    (ConcreteBinOp2 (rt7) 10 (res22) (g24) (res26)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [Val.int 0, res26])) ([]) (rt7) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGetItem ({ rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) }) (call6) (.ref (rt29).heap.size) (sl30)) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 36) f none rt = .ok (.ref ({ rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) }).heap.size) { { { rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) }).heap.push (.tuple ([a2, sl30] : List Val).toArray) } with pyRecursionRemaining := ({ { rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) } with heap := ({ rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) }).heap.push (.tuple ([a2, sl30] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt7 rt29 arg0 a2 m4 call6 a9 g12 arg1 g14 res16 res18 g20 res22 g24 res26 call28 sl30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hcall_0 hp_8 hp_9 hga_10 htr_11 hp_12 hlg_13 hlg_14 hbo_15 hbo_16 hlg_17 hbo_18 hlg_19 hbo_20 hcall_1 hp_24 hp_25 hgi_26 hp_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt19 := rt17
  let rt21 := rt19
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  let rt31 := { rt29 with heap := (rt29).heap.push (.slice (.none) (call28) .none) }
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__prepare_display_data_L424_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 arg0 a2 m4 .null call6 a9 g12 arg1 g14 res16 res18 g20 res22 g24 res26 call28 sl30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24 hp_25 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_26) hp_27

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt35 : Rt) (arg1 : Val) (g1 : Val) (res3 : Val) (g7 : Val) (res9 : Val) (g13 : Val) (res15 : Val) (g19 : Val) (res21 : Val) (g25 : Val) (res27 : Val) (arg0 : Val) (a32 : Val) (res33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_ThreadData_increment_status_flag_L80_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "THREAD_STATUS_HAS_GIL" (g1)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (g1) (res3)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "THREAD_STATUS_ON_CPU" (g7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (g7) (res9)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res9) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "THREAD_STATUS_GIL_REQUESTED" (g13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (g13) (res15)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res15) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "THREAD_STATUS_UNKNOWN" (g19)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (g19) (res21)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res21) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "THREAD_STATUS_HAS_EXCEPTION" (g25)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (arg1) (g25) (res27)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res27) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "total" (a32)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (a32) (Val.int 1) (res33)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt35) (arg0) "total" (res33)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 36) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt35 arg1 g1 res3 g7 res9 g13 res15 g19 res21 g25 res27 arg0 a32 res33 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hbo_3 htr_4 hlg_5 hbo_6 htr_7 hlg_8 hbo_9 htr_10 hlg_11 hbo_12 htr_13 hlg_14 hbo_15 htr_16 hga_17 hbo_18 hsa_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt31 := rt30
  let rt34 := rt31
  have hw := (PyLean.Bytecode.Wave22ax.w22ax_Lib_profiling_sampling_live_collector_collector_py_ThreadData_increment_status_flag_L80_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt35 arg1 g1 res3 g7 res9 g13 res15 g19 res21 g25 res27 arg0 a32 res33
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_18) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_19)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt6 : Rt) (rt8 : Rt) (rt9 : Rt) (k_2 : Val) (ev2 : Val) (g4 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__cycle_sort_L534_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteExtListExtend ext (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (k_2) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1)) →
    (2 < f.fast.size) →
    (ConcreteMethodErr (rt1) (rt3) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "index" (ev2)) →
    (ConcreteGlobalRead (setExcInfoVal (ev2) (tracebackHere P { f with instrPtr := 8 } (ev2) (rt3))) f "ValueError" (g4)) →
    (checkExceptTypeValid (g4) (setExcInfoVal (ev2) (tracebackHere P { f with instrPtr := 8 } (ev2) (rt3))) = .ok () rt6) →
    (givenMatches (ev2) 8 (g4) (rt6) = .ok true rt8) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "sort_by" (.str "nsamples")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 8 } (ev2) (rt3)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 8 } (ev2) (rt3)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt1 rt3 rt6 rt8 rt9 k_2 ev2 g4 arg0 h0 hc hip hst hown hrec hexc hp_0 hle_1 hp_2 hgme_3 hlg_4 hp_5 hp_6 hsa_7
  let rt5 := setExcInfoVal (ev2) (tracebackHere P { f with instrPtr := 8 } (ev2) (rt3))
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__cycle_sort_L534_wp) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt9 k_2 ev2 g4 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx hle_1) hp_2 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 hp_6 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (a11 : Val) (g12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_visible_rows_info_L751_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "build_stats_list" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt5) (arg0) "display" (a7)) →
    (ConcreteTruthy (rt5) (a7) false) →
    (ConcreteAttrRead2 (rt5) (arg0) "limit" (a11)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [call4])) ([]) (rt5) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (7 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.ref (rt15).heap.size) { { rt15 with heap := (rt15).heap.push (.tuple ([call4, a11, call14] : List Val).toArray) } with pyRecursionRemaining := ({ rt15 with heap := (rt15).heap.push (.tuple ([call4, a11, call14] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 rt15 arg0 m2 call4 a7 a11 g12 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hga_7 htr_8 hga_9 hp_10 hlg_11 hcall_1 hp_15 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__get_visible_rows_info_L751_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt9 rt10 rt13 rt15 arg0 m2 .null call4 a7 a11 g12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt22 : Rt) (rt29 : Rt) (k_8 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (m24 : Val) (cmp27 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__handle_input_L918_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "set_nodelay" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bool true])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "display" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "get_input" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "filter_input_mode" (a16)) →
    (ConcreteTruthy (rt14) (a16) true) →
    (ConcreteCompare 88 (call13) (Val.int 27) (.bool true)) →
    (ConcreteAttrWrite (rt14) (rt21) (arg0) "filter_input_mode" (.bool false)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "filter_input_buffer" (.str "")) →
    (ConcreteMethodRead (rt22) (arg0) "_handle_finished_input_update" (m24)) →
    (ConcreteCompare 103 (call13) (.int (-1)) (cmp27)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [cmp27])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 rt14 rt21 rt22 rt29 k_8 arg0 a2 m4 call6 a9 m11 call13 a16 m24 cmp27 call28 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hga_7 hgm_8 hcall_1 hp_12 hp_13 hga_14 htr_15 hcm_16 hsa_17 hsa_18 hgm_19 hcm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt18 := rt15
  let rt19 := rt18
  let rt23 := rt22
  let rt26 := rt23
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__handle_input_L918_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt18 rt19 rt21 rt22 rt23 rt26 rt29 k_8 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 m24 .null cmp27 call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__navigate_to_next_thread_L822_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "thread_ids" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 148 (call5) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__navigate_to_next_thread_L822_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__navigate_to_previous_thread_L811_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "thread_ids" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 148 (call5) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector__navigate_to_previous_thread_L811_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_13 : Val) (k_14 : Val) (k_15 : Val) (k_16 : Val) (k_17 : Val) (k_18 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_build_stats_list_L630_code k_13 k_14 k_15 k_16 k_17 k_18)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_get_current_result_source" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt2 k_13 k_14 k_15 k_16 k_17 k_18 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_build_stats_list_L630_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_13 k_14 k_15 k_16 k_17 k_18 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_cleanup_curses_L1084_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_saved_stdout" (a2)) →
    ((a2 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_saved_stderr" (a4)) →
    ((a4 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_devnull" (a6)) →
    ((a6 : Val) = Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display" (a8)) →
    ((a8 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P f rt arg0 a2 a4 a6 a8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hp_6 hga_7 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_cleanup_curses_L1084_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 arg0 a2 a4 a6 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) hp_8

private def b_69_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_L1043_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "stdscr" (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_69_thm : b_69_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsae_2
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_collector_py_LiveStatsCollector_init_curses_L1043_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_2)

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_display_py_MockDisplay_add_str_L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 58 (Val.int 0) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_display_py_MockDisplay_add_str_L153_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt24 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a6 : Val) (res7 : Val) (m10 : Val) (arg2 : Val) (arg3 : Val) (call12 : Val) (a15 : Val) (res16 : Val) (a21 : Val) (res22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker_update_L66_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_previous_values" (a2)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (arg1) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_previous_values" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (arg1) (res7)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res7) "get" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "CHANGE_THRESHOLD" (a15)) →
    (ConcreteBinOp2 (rt13) 0 (call12) (a15) (res16)) →
    (ConcreteCompare 148 (arg3) (res16) (.bool true)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt13) (arg0) "_previous_values" (a21)) →
    (ConcreteBinOp2 (rt13) 26 (a21) (arg1) (res22)) →
    (ConcreteSetItem (rt13) (rt24) (res22) (arg2) (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.str "up") { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt13 rt24 arg1 arg0 a2 a6 res7 m10 arg2 arg3 call12 a15 res16 a21 res22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hct_5 hga_6 hbo_7 hgm_8 hcall_0 hp_12 hp_13 hga_14 hbo_15 hcm_16 hp_17 hga_18 hbo_19 hsi_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  let rt20 := rt18
  let rt23 := rt20
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_trend_tracker_py_TrendTracker_update_L66_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt13 rt14 rt17 rt18 rt20 rt23 rt24 arg1 arg0 a2 a6 res7 m10 .null arg2 arg3 call12 a15 res16 a21 res22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_20)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt20 : Rt) (rt31 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (a18 : Val) (fmt19 : Val) (m22 : Val) (arg1 : Val) (arg2 : Val) (res24 : Val) (sl26 : Val) (res28 : Val) (call30 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_FooterWidget_render_filter_input_prompt_L932_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get_attr" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "A_BOLD"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "display" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "get_attr" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "A_REVERSE"])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt14) (arg0) "collector" (a16)) →
    (ConcreteAttrRead2 (rt14) (a16) "filter_input_buffer" (a18)) →
    (∀ sv, (a18 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a18) (.null) (rt14) (rt20) (fmt19)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt20) (arg0) "add_str" (m22)) →
    (ConcreteBinOp2 (rt20) 10 (arg2) (Val.int 1) (res24)) →
    (ConcreteGetItem ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res24) .none) }) (.str (String.join (([Val.str "Function filter: ", fmt19, Val.str "_"] : List Val).map fun | Val.str sv => sv | _ => ""))) (.ref (rt20).heap.size) (sl26)) →
    (ConcreteBinOp2 ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res24) .none) }) 7 (call13) (call6) (res28)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [arg1, Val.int 0, sl26, res28])) ([]) ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res24) .none) }) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt7 rt14 rt20 rt31 arg0 a2 m4 call6 a9 m11 call13 a16 a18 fmt19 m22 arg1 arg2 res24 sl26 res28 call30 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 hga_18 hp_19 hfm_20 hp_21 hgm_22 hbo_23 hgi_24 hbo_25 hcall_2 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt21 := rt20
  let rt25 := rt21
  let rt27 := { rt25 with heap := (rt25).heap.push (.slice (.none) (res24) .none) }
  let rt29 := rt27
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_FooterWidget_render_filter_input_prompt_L932_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt20 rt21 rt25 rt27 rt29 rt31 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 a18 fmt19 m22 .null arg1 arg2 res24 sl26 res28 call30
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_20) hp_21 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt20 : Rt) (rt41 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (arg1 : Val) (res15 : Val) (g17 : Val) (call19 : Val) (arg2 : Val) (res21 : Val) (res25 : Val) (sl27 : Val) (m30 : Val) (res32 : Val) (a35 : Val) (res36 : Val) (res38 : Val) (call40 : Val) (res42 : Val) (res44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_finished_banner_L563_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get_attr" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "A_REVERSE"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "display" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "get_attr" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "A_BOLD"])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteBinOp2 (rt14) 13 (arg1) (Val.int 1) (res15)) →
    (1 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "len" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [.str "  ✓ PROFILING COMPLETE - Final Results Below - Press 'q' to Quit  "])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteBinOp2 (rt20) 10 (arg2) (Val.int 1) (res21)) →
    (ConcreteCompare 18 (call19) (res21) (.bool false)) →
    (ConcreteBinOp2 (rt20) 10 (arg2) (Val.int 1) (res25)) →
    (ConcreteGetItem ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) (.str "  ✓ PROFILING COMPLETE - Final Results Below - Press 'q' to Quit  ") (.ref (rt20).heap.size) (sl27)) →
    (9 < f.fast.size) →
    (ConcreteMethodRead ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) (arg0) "add_str" (m30)) →
    (ConcreteBinOp2 ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) 7 (call6) (call13) (res32)) →
    (ConcreteAttrRead2 ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) (arg0) "colors" (a35)) →
    (ConcreteBinOp2 ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) 26 (a35) (.str "green") (res36)) →
    (ConcreteBinOp2 ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) 7 (res32) (res36) (res38)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [res15, Val.int 0, sl27, res38])) ([]) ({ rt20 with heap := (rt20).heap.push (.slice (.none) (res25) .none) }) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteBinOp2 (rt41) 13 (res15) (Val.int 1) (res42)) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt41) 13 (res42) (Val.int 1) (res44)) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (res44) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt7 rt14 rt20 rt41 arg0 a2 m4 call6 a9 m11 call13 arg1 res15 g17 call19 arg2 res21 res25 sl27 m30 res32 a35 res36 res38 call40 res42 res44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15 hp_16 hbo_17 hp_18 hp_19 hlg_20 hcall_2 hp_24 hbo_25 hcm_26 hbo_27 hgi_28 hp_29 hgm_30 hbo_31 hga_32 hbo_33 hbo_34 hcall_3 hp_38 hbo_39 hp_40 hbo_41 hp_42
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt16 := rt14
  let rt18 := rt16
  let rt22 := rt20
  let rt23 := rt22
  let rt26 := rt23
  let rt28 := { rt26 with heap := (rt26).heap.push (.slice (.none) (res25) .none) }
  let rt29 := rt28
  let rt33 := rt29
  let rt34 := rt33
  let rt37 := rt34
  let rt39 := rt37
  let rt43 := rt41
  let rt45 := rt43
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_finished_banner_L563_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt16 rt18 rt20 rt22 rt23 rt26 rt28 rt29 rt33 rt34 rt37 rt39 rt41 rt43 rt45 arg0 a2 m4 .null call6 a9 m11 .null call13 arg1 res15 g17 call19 arg2 res21 res25 sl27 m30 .null res32 a35 res36 res38 call40 res42 res44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) hp_18 hp_19 (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_26) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_27) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_28) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_33) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_34) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) hp_40 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_41) hp_42

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt15 : Rt) (rt19 : Rt) (rt24 : Rt) (rt26 : Rt) (rt28 : Rt) (rt39 : Rt) (rt46 : Rt) (rt52 : Rt) (rt63 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (call10 : Val) (g12 : Val) (arg3 : Val) (call14 : Val) (g16 : Val) (fn18 : Val) (m21 : Val) (call23 : Val) (call25 : Val) (call27 : Val) (res29 : Val) (m32 : Val) (arg1 : Val) (g34 : Val) (a37 : Val) (call38 : Val) (res40 : Val) (m43 : Val) (fmt45 : Val) (a48 : Val) (res49 : Val) (call51 : Val) (res53 : Val) (m56 : Val) (g58 : Val) (a61 : Val) (call62 : Val) (res64 : Val) (arg2 : Val) (res66 : Val) (res70 : Val) (res74 : Val) (res78 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_function_stats_L448_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "collector" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_get_current_result_source" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt11) f "len" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg3])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt15) f "sum" (g16)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt15) = .ok fn18 rt19) →
    (ConcreteMethodRead (rt19) (call6) "values" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn18) ((withSelf (call23) [])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteExtCall2 ext (g16) ((withSelf (.null) [call25])) ([]) (rt26) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteBinOp2 (rt28) 10 (call10) (call27) (res29)) →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt28) (arg0) "add_str" (m32)) →
    (ConcreteGlobalRead (rt28) f "curses" (g34)) →
    (ConcreteAttrRead2 (rt28) (g34) "A_BOLD" (a37)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [arg1, Val.int 0, .str "Functions: ", a37])) ([]) (rt28) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteBinOp2 (rt39) 13 (Val.int 0) (Val.int 11) (res40)) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt39) (arg0) "add_str" (m43)) →
    (ConcreteExtFormat ext (call10) (.str ">5") (rt39) (rt46) (fmt45)) →
    (ConcreteAttrRead2 (rt46) (arg0) "colors" (a48)) →
    (ConcreteBinOp2 (rt46) 26 (a48) (.str "cyan") (res49)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [arg1, res40, fmt45, res49])) ([]) (rt46) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteBinOp2 (rt52) 13 (res40) (Val.int 5) (res53)) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt52) (arg0) "add_str" (m56)) →
    (ConcreteGlobalRead (rt52) f "curses" (g58)) →
    (ConcreteAttrRead2 (rt52) (g58) "A_NORMAL" (a61)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [arg1, res53, .str " total", a61])) ([]) (rt52) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteBinOp2 (rt63) 13 (res53) (Val.int 6) (res64)) →
    (9 < f.fast.size) →
    (ConcreteBinOp2 (rt63) 10 (arg2) (Val.int 25) (res66)) →
    (ConcreteCompare 18 (res64) (res66) (.bool false)) →
    (ConcreteBinOp2 (rt63) 10 (arg2) (Val.int 25) (res70)) →
    (ConcreteCompare 18 (res64) (res70) (.bool false)) →
    (ConcreteBinOp2 (rt63) 10 (arg2) (Val.int 20) (res74)) →
    (ConcreteCompare 18 (res64) (res74) (.bool false)) →
    (ConcreteBinOp2 (rt63) 0 (arg1) (Val.int 1) (res78)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 88) f none rt = .ok (res78) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt7 rt11 rt15 rt19 rt24 rt26 rt28 rt39 rt46 rt52 rt63 k_1 arg0 a2 m4 call6 g8 call10 g12 arg3 call14 g16 fn18 m21 call23 call25 call27 res29 m32 arg1 g34 a37 call38 res40 m43 fmt45 a48 res49 call51 res53 m56 g58 a61 call62 res64 arg2 res66 res70 res74 res78 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hlg_11 hcall_1 hp_15 hp_16 hlg_17 hcall_2 hp_21 hp_22 hlg_23 hp_24 hgm_25 hcall_3 hp_29 hcall_4 hp_33 hcall_5 hp_37 hp_38 hbo_39 hp_40 hp_41 hgm_42 hlg_43 hga_44 hcall_6 hp_48 hbo_49 hp_50 hgm_51 hfm_52 hga_53 hbo_54 hcall_7 hp_58 hbo_59 hp_60 hgm_61 hlg_62 hga_63 hcall_8 hp_67 hbo_68 hp_69 hbo_70 hcm_71 hbo_72 hcm_73 hbo_74 hcm_75 hbo_76
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt13 := rt11
  let rt17 := rt15
  let rt20 := rt19
  let rt30 := rt28
  let rt31 := rt30
  let rt35 := rt31
  let rt36 := rt35
  let rt41 := rt39
  let rt42 := rt41
  let rt47 := rt46
  let rt50 := rt47
  let rt54 := rt52
  let rt55 := rt54
  let rt59 := rt55
  let rt60 := rt59
  let rt65 := rt63
  let rt67 := rt65
  let rt68 := rt67
  let rt71 := rt68
  let rt72 := rt71
  let rt75 := rt72
  let rt76 := rt75
  let rt79 := rt76
  have hw := (PyLean.Bytecode.Wave22ay.w22ay_Lib_profiling_sampling_live_collector_widgets_py_HeaderWidget_draw_function_stats_L448_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 rt31 rt35 rt36 rt39 rt41 rt42 rt46 rt47 rt50 rt52 rt54 rt55 rt59 rt60 rt63 rt65 rt67 rt68 rt71 rt72 rt75 rt76 rt79 k_1 arg0 a2 m4 .null call6 g8 call10 g12 arg3 call14 g16 fn18 m21 .null call23 call25 call27 res29 m32 .null arg1 g34 a37 call38 res40 m43 .null fmt45 a48 res49 call51 res53 m56 .null g58 a61 call62 res64 arg2 res66 res70 res74 res78
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (concrete_loadGlobal_of_read _ _ _ _ hlg_23) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_37 hp_38 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) hp_40 hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_49) hp_50 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_58 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_59) hp_60 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_61) (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_67 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_68) hp_69 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_70) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_71) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_72) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_73) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_74) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_75) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_76)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard168_bridge_count : Nat := 75
def shard168_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard168_bridge_thm : shard168_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-168"
    pyFile := "Lib/profile.py"
    pyFns := ["libBridgesExt_shard_168"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (45 ok, 30 err; 36 pure, 39 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt168.lean"
    status := .proven
    prop := ``shard168_bridge_spec
    thm := some ``shard168_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt168
