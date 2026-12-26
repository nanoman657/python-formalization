import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave15m
import PyLean.Bytecode.Wave15n
import PyLean.Bytecode.Wave15o
import PyLean.Bytecode.Wave15p
import PyLean.Bytecode.Wave15q

/-!
PyLean.Tier2.LibBridgesExt80 — Auto-generated ConcreteBridgeExt2 Shards (Shard 80, 50 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt80

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_iomenu_py_IOBinding_fixnewlines_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_iomenu_py_IOBinding_fixnewlines_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt14 : Rt) (rt17 : Rt) (rt20 : Rt) (rt22 : Rt) (rt27 : Rt) (rt32 : Rt) (rt41 : Rt) (rt43 : Rt) (rt45 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (g11 : Val) (arg1 : Val) (call13 : Val) (sm15 : Val) (sself16 : Val) (sm18 : Val) (sself19 : Val) (call21 : Val) (m24 : Val) (call26 : Val) (m29 : Val) (call31 : Val) (g33 : Val) (a36 : Val) (m38 : Val) (call40 : Val) (call42 : Val) (call44 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_iomenu_py_IOBinding_writefile_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fixnewlines" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "encode" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "open" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg1, .str "wb"])) ([]) (rt10) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call13) (specialName 1) (rt14) (rt17) (some (sm15, sself16))) →
    (ConcreteExtLookupSpecial ext (call13) (specialName 0) (rt17) (rt20) (some (sm18, sself19))) →
    (ConcreteExtCall2 ext (sm18) ((withSelf (sself19) [])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt22) (call21) "write" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [call9])) ([]) (rt22) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (call21) "flush" (m29)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [])) ([]) (rt27) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteGlobalRead (rt32) f "os" (g33)) →
    (ConcreteAttrRead2 (rt32) (g33) "fsync" (a36)) →
    (ConcreteMethodRead (rt32) (call21) "fileno" (m38)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [])) ([]) (rt32) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteExtCall2 ext (a36) ((withSelf (.null) [call40])) ([]) (rt41) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm15) ((withSelf (sself16) [.none, .none, .none])) ([]) (rt43) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.bool true) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt5 rt10 rt14 rt17 rt20 rt22 rt27 rt32 rt41 rt43 rt45 k_2 arg0 m2 call4 m7 call9 g11 arg1 call13 sm15 sself16 sm18 sself19 call21 m24 call26 m29 call31 g33 a36 m38 call40 call42 call44 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hlg_14 hcall_2 hp_18 hls_19 hls_20 hcall_3 hp_24 hp_25 hgm_26 hcall_4 hp_30 hgm_31 hcall_5 hp_35 hlg_36 hga_37 hgm_38 hcall_6 hp_42 hcall_7 hp_46 hcall_8 hp_50
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt23 := rt22
  let rt28 := rt27
  let rt34 := rt32
  let rt35 := rt34
  let rt37 := rt35
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_iomenu_py_IOBinding_writefile_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt12 rt14 rt17 rt20 rt22 rt23 rt27 rt28 rt32 rt34 rt35 rt37 rt41 rt43 rt45 k_2 arg0 m2 .null call4 m7 .null call9 g11 arg1 call13 sm15 sself16 sm18 sself19 call21 m24 .null call26 m29 .null call31 g33 a36 m38 .null call40 call42 call44
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_19) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_30 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_35 (concrete_loadGlobal_of_read _ _ _ _ hlg_36) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_37) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_38) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_42 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_46 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_50

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py__init_tk_type_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "platform" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py__init_tk_type_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py_preferTabsPreferenceWarning_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "platform" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py_preferTabsPreferenceWarning_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py_readSystemPreferences_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "platform" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_macosx_py_readSystemPreferences_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_multicall_py_warn_bad_binding_code k_0 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (k_0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_0 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_multicall_py_warn_bad_binding_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_0 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_handle_restore_timer_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "counter" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 arg1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_handle_restore_timer_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (g8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_paren_closed_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "insert-1c"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "_openers" (g8)) →
    (ConcreteContains (rt7) (g8) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt7 arg0 a2 m4 call6 g8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hct_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_paren_closed_event_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt9 rt11 arg0 a2 m4 .null call6 g8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (rt15 : Rt) (rt16 : Rt) (rt23 : Rt) (rt24 : Rt) (rt34 : Rt) (rt36 : Rt) (rt37 : Rt) (k_4 : Val) (k_8 : Val) (g1 : Val) (a4 : Val) (callkw6 : Val) (arg0 : Val) (g9 : Val) (a12 : Val) (callkw14 : Val) (g17 : Val) (a20 : Val) (callkw22 : Val) (g25 : Val) (a28 : Val) (g29 : Val) (a32 : Val) (call33 : Val) (call35 : Val) (kw5 : List String) (kw13 : List String) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_reload_code k_4 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "idleConf" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "GetOption" (a4)) →
    (kwNames (k_4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw5 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "extensions", .str "ParenMatch", .str "style", .str "opener"])) (kw5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (callkw6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "STYLE" (callkw6)) →
    (ConcreteGlobalRead (rt8) f "idleConf" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "GetOption" (a12)) →
    (kwNames (k_8) (rt8) = .ok kw13 (rt8)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [.str "extensions", .str "ParenMatch", .str "flash-delay", .str "int", .int (500)])) (kw13) (rt8) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "FLASH_DELAY" (callkw14)) →
    (ConcreteGlobalRead (rt16) f "idleConf" (g17)) →
    (ConcreteAttrRead2 (rt16) (g17) "GetOption" (a20)) →
    (kwNames (k_8) (rt16) = .ok kw21 (rt16)) →
    (ConcreteExtCall2 ext (a20) ((withSelf (.null) [.str "extensions", .str "ParenMatch", .str "bell", .str "bool", Val.int 1])) (kw21) (rt16) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrWrite (rt23) (rt24) (arg0) "BELL" (callkw22)) →
    (ConcreteGlobalRead (rt24) f "idleConf" (g25)) →
    (ConcreteAttrRead2 (rt24) (g25) "GetHighlight" (a28)) →
    (ConcreteGlobalRead (rt24) f "idleConf" (g29)) →
    (ConcreteAttrRead2 (rt24) (g29) "CurrentTheme" (a32)) →
    (ConcreteExtCall2 ext (a32) ((withSelf (.null) [])) ([]) (rt24) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtCall2 ext (a28) ((withSelf (.null) [call33, .str "hilite"])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "HILITE_CONFIG" (call35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt7 rt8 rt15 rt16 rt23 rt24 rt34 rt36 rt37 k_4 k_8 g1 a4 callkw6 arg0 g9 a12 callkw14 g17 a20 callkw22 g25 a28 g29 a32 call33 call35 kw5 kw13 kw21 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hp_3 hcall_0 hp_7 hsa_8 hlg_9 hga_10 hp_11 hcall_1 hp_15 hsa_16 hlg_17 hga_18 hp_19 hcall_2 hp_23 hsa_24 hlg_25 hga_26 hlg_27 hga_28 hcall_3 hp_32 hcall_4 hp_36 hsa_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt8
  let rt11 := rt10
  let rt18 := rt16
  let rt19 := rt18
  let rt26 := rt24
  let rt27 := rt26
  let rt30 := rt27
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_reload_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt10 rt11 rt15 rt16 rt18 rt19 rt23 rt24 rt26 rt27 rt30 rt31 rt34 rt36 rt37 k_4 k_8 g1 a4 callkw6 arg0 g9 a12 callkw14 g17 a20 callkw22 g25 a28 g29 a32 call33 call35 kw5 kw13 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (a14 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_restore_event_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "tag_delete" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "paren"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "deactivate_restore" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrRead2 (rt12) (arg0) "counter" (a14)) →
    (ConcreteBinOp2 (rt12) 13 (a14) (Val.int 1) (res15)) →
    (ConcreteAttrWrite (rt12) (rt17) (arg0) "counter" (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt7 rt12 rt17 arg0 a2 m4 call6 m9 call11 a14 res15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hgm_7 hcall_1 hp_11 hga_12 hbo_13 hsa_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt13 := rt12
  let rt16 := rt13
  have hw := (PyLean.Bytecode.Wave15m.w15m_Lib_idlelib_parenmatch_py_ParenMatch_restore_event_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt13 rt16 rt17 arg0 a2 m4 .null call6 m9 .null call11 a14 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt13 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (a15 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_percolator_py_Percolator_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "top" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bottom" (a4)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (a4) then 1 else 0) ^^^ 1) != 0)) = false) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "top" (.none)) →
    (ConcreteAttrRead2 (rt5) (arg0) "bottom" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "setdelegate" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.none])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "bottom" (.none)) →
    (ConcreteAttrRead2 (rt13) (arg0) "redir" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "close" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "redir" (.none)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "text" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt5 rt12 rt13 rt20 rt21 rt22 arg0 a2 a4 a7 m9 call11 a15 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hsa_4 hga_5 hgm_6 hcall_0 hp_10 hsa_11 hga_12 hgm_13 hcall_1 hp_17 hsa_18 hsa_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt5
  let rt8 := rt6
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_percolator_py_Percolator_close_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt12 rt13 rt14 rt16 rt20 rt21 rt22 arg0 a2 a4 a7 m9 .null call11 a15 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt17 : Rt) (rt18 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (a10 : Val) (m12 : Val) (arg0 : Val) (a15 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_percolator_py_Percolator_insertfilter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Delegator" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteAttrRead2 (rt6) (arg1) "delegate" (a10)) →
    (a10 = .none) →
    (ConcreteMethodRead (rt6) (arg1) "setdelegate" (m12)) →
    (ConcreteAttrRead2 (rt6) (arg0) "top" (a15)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [a15])) ([]) (rt6) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "top" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt6 rt17 rt18 g1 arg1 g3 call5 a10 m12 arg0 a15 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hp_10 hgm_11 hga_12 hcall_1 hp_16 hsa_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_percolator_py_Percolator_insertfilter_wp.2.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt18 g1 arg1 g3 call5 a10 m12 .null arg0 a15 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser__study1_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "study_level" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser__study1_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser__study2_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "study_level" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser__study2_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_compute_backslash_indent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_study2" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_14_thm : b_14_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_compute_backslash_indent_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_compute_bracket_indent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_study2" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_compute_bracket_indent_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_get_base_indent_string_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_study2" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_get_base_indent_string_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_set_code_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyparse_py_Parser_set_code_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_ModifiedInterpreter_build_subprocess_arglist_code k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "port" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_ModifiedInterpreter_build_subprocess_arglist_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt18 : Rt) (rt23 : Rt) (rt26 : Rt) (rt27 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (a13 : Val) (m15 : Val) (call17 : Val) (m20 : Val) (call22 : Val) (a25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_ModifiedInterpreter_kill_subprocess_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_afterid" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "rpcclt" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "listening_sock" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "close" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteAttrRead2 (rt11) (arg0) "rpcclt" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "close" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (arg0) "terminate_subprocess" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteAttrRead2 (rt23) (arg0) "tkconsole" (a25)) →
    (ConcreteAttrWrite (rt23) (rt26) (a25) "executing" (.bool false)) →
    (ConcreteAttrWrite (rt26) (rt27) (arg0) "rpcclt" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt11 rt18 rt23 rt26 rt27 arg0 a2 a4 a6 m8 call10 a13 m15 call17 m20 call22 a25 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hga_4 hgm_5 hcall_0 hp_9 hga_10 hgm_11 hcall_1 hp_15 hgm_16 hcall_2 hp_20 hga_21 hsa_22 hsa_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt12 := rt11
  let rt14 := rt12
  let rt19 := rt18
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_ModifiedInterpreter_kill_subprocess_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 rt12 rt14 rt18 rt19 rt23 rt24 rt26 rt27 arg0 a2 a4 a6 m8 .null call10 a13 m15 .null call17 m20 .null call22 a25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_MyRPCClient_handle_EOF_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "EOFError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_MyRPCClient_handle_EOF_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt17 : Rt) (rt24 : Rt) (rt37 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (res10 : Val) (res12 : Val) (res14 : Val) (call16 : Val) (a19 : Val) (m21 : Val) (call23 : Val) (a26 : Val) (a28 : Val) (a30 : Val) (a32 : Val) (m34 : Val) (call36 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_PyShellEditorWindow_set_breakpoint_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "io" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "filename" (a6)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "tag_add" (m8)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "%d.0") (arg1) (res10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg1) (Val.int 1) (res12)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "%d.0") (res12) (res14)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "BREAK", res10, res14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteAttrRead2 (rt17) (arg0) "breakpoints" (a19)) →
    (ConcreteMethodRead (rt17) (a19) "index" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg1])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrRead2 (rt24) (arg0) "flist" (a26)) →
    (ConcreteAttrRead2 (rt24) (a26) "pyshell" (a28)) →
    (ConcreteAttrRead2 (rt24) (a28) "interp" (a30)) →
    (ConcreteAttrRead2 (rt24) (a30) "debugger" (a32)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt24) (a32) "set_breakpoint" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [a6, arg1])) ([]) (rt24) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt17 rt24 rt37 arg0 a2 a4 a6 m8 arg1 res10 res12 res14 call16 a19 m21 call23 a26 a28 a30 a32 m34 call36 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hga_5 hp_6 hgm_7 hbo_8 hbo_9 hbo_10 hcall_0 hp_14 hga_15 hgm_16 hcall_1 hp_20 hga_21 hga_22 hga_23 hga_24 hp_25 hgm_26 hcall_2 hp_30
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt11 := rt7
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt17
  let rt20 := rt18
  let rt25 := rt24
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt33 := rt31
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_PyShellEditorWindow_set_breakpoint_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt11 rt13 rt15 rt17 rt18 rt20 rt24 rt25 rt27 rt29 rt31 rt33 rt37 arg0 a2 a4 a6 m8 .null arg1 res10 res12 res14 call16 a19 m21 .null call23 a26 a28 a30 a32 m34 .null call36
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_PyShellEditorWindow_update_breakpoints_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "text" (a2)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "tag_ranges" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "BREAK"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt7) (arg0) "ranges_to_linenumbers" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [call6])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "breakpoints" (call11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt7 rt12 rt13 arg0 a2 m4 call6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hsa_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_PyShellEditorWindow_update_breakpoints_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt13 arg0 a2 m4 .null call6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_restart_line_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave15n.w15n_Lib_idlelib_pyshell_py_restart_line_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt14 : Rt) (rt18 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (a6 : Val) (res7 : Val) (arg1 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (call17 : Val) (res19 : Val) (g21 : Val) (a24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_ModifiedInterpreter_stuffsource_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "gid" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<pyshell#%d>") (a2) (res3)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "gid" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a6) (Val.int 1) (res7)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "gid" (res7)) →
    (ConcreteMethodRead (rt9) (arg1) "split" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.str "\n"])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt14) f "len" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [arg1])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteBinOp2 (rt18) 0 (call17) (Val.int 1) (res19)) →
    (ConcreteGlobalRead ({ rt18 with heap := (rt18).heap.push (.tuple ([res19, Val.int 0, call13, res3] : List Val).toArray) }) f "linecache" (g21)) →
    (ConcreteAttrRead2 ({ rt18 with heap := (rt18).heap.push (.tuple ([res19, Val.int 0, call13, res3] : List Val).toArray) }) (g21) "cache" (a24)) →
    (ConcreteSetItem ({ rt18 with heap := (rt18).heap.push (.tuple ([res19, Val.int 0, call13, res3] : List Val).toArray) }) (rt25) (a24) (res3) (.ref (rt18).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (res3) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt9 rt14 rt18 rt25 arg0 a2 res3 a6 res7 arg1 m11 call13 g15 call17 res19 g21 a24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hbo_3 hp_4 hga_5 hbo_6 hsa_7 hgm_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 hbo_19 hlg_20 hga_21 hsi_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt9
  let rt16 := rt14
  let rt20 := rt18
  let rt22 := { rt20 with heap := (rt20).heap.push (.tuple ([res19, Val.int 0, call13, res3] : List Val).toArray) }
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_ModifiedInterpreter_stuffsource_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt10 rt14 rt16 rt18 rt20 rt22 rt23 rt25 arg0 a2 res3 a6 res7 arg1 m11 .null call13 g15 call17 res19 g21 a24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_22)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_beginexecuting_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "resetoutput" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "executing" (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt5 rt6 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hsa_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_beginexecuting_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt6 : Rt) (rt13 : Rt) (rt20 : Rt) (rt21 : Rt) (rt24 : Rt) (rt29 : Rt) (arg0 : Val) (a2 : Val) (a5 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (call19 : Val) (a23 : Val) (a26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_readline_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "reading" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "reading" (.bool true)) →
    (ConcreteAttrRead2 (rt3) (arg0) "color" (a5)) →
    (ConcreteAttrWrite (rt3) (rt6) (a5) "reading" (.bool true)) →
    (ConcreteAttrRead2 (rt6) (arg0) "color" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "removecolors" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead2 (rt13) (arg0) "top" (a15)) →
    (ConcreteMethodRead (rt13) (a15) "mainloop" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "reading" (a2)) →
    (ConcreteAttrRead2 (rt21) (arg0) "color" (a23)) →
    (ConcreteAttrWrite (rt21) (rt24) (a23) "reading" (a2)) →
    (ConcreteAttrRead2 (rt24) (arg0) "_stop_readline_flag" (a26)) →
    (ConcreteTruthy (rt24) (a26) true) →
    (ConcreteAttrWrite (rt24) (rt29) (arg0) "_stop_readline_flag" (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.str "") { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt3 rt6 rt13 rt20 rt21 rt24 rt29 arg0 a2 a5 a8 m10 call12 a15 m17 call19 a23 a26 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hsa_3 hga_4 hsa_5 hga_6 hgm_7 hcall_0 hp_11 hga_12 hgm_13 hcall_1 hp_17 hsa_18 hga_19 hsa_20 hga_21 htr_22 hsa_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt14 := rt13
  let rt16 := rt14
  let rt22 := rt21
  let rt25 := rt24
  let rt28 := rt25
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_readline_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt6 rt7 rt9 rt13 rt14 rt16 rt20 rt21 rt22 rt24 rt25 rt28 rt29 arg0 a2 a5 a8 m10 .null call12 a15 m17 .null call19 a23 a26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_recall_code k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt2 k_11 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_recall_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_resetoutput_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "text" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_28_thm : b_28_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_resetoutput_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_set_debugger_indicator_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "interp" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_pyshell_py_PyShell_set_debugger_indicator_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt8 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (m5 : Val) (call7 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_HelpSource_entry_ok_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "path_error" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (.str "text") (.str "")) →
    (ConcreteMethodRead (rt3) (arg0) "item_ok" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt8) (arg0) "path_ok" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (call7 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt3 rt8 rt13 arg0 a2 m5 call7 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hsi_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_HelpSource_entry_ok_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 rt9 rt13 arg0 a2 m5 .null call7 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt3 : Rt) (rt8 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (m5 : Val) (call7 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_Query_ok_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "entry_error" (a2)) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (a2) (.str "text") (.str "")) →
    (ConcreteMethodRead (rt3) (arg0) "entry_ok" (m5)) →
    (ConcreteExtCall2 ext (m5) ((withSelf (.null) [])) ([]) (rt3) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (call7 = .none) →
    (ConcreteAttrRead2 (rt8) (arg0) "entry" (a10)) →
    (ConcreteMethodRead (rt8) (a10) "focus_set" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt8) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt3 rt8 rt15 arg0 a2 m5 call7 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hsi_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt3
  let rt9 := rt8
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_Query_ok_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt4 rt8 rt9 rt11 rt15 arg0 a2 m5 .null call7 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (res1 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_Query_showerror_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "ERROR: ") (arg1) (res1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) true) →
    (ConcreteSetItem ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg2) (.str "text") (res1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 13) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt5 arg1 res1 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 htr_3 hsi_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave15o.w15o_Lib_idlelib_query_py_Query_showerror_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 arg1 res1 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_setItem_of_set P HostExt2.empty ctx _ _ _ _ _ hsi_4)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt14 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (call5 : Val) (a8 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SearchDialogBase" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "close" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrRead2 (rt6) (arg0) "text" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "tag_remove" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str "hit", .str "1.0", .str "end"])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "insert_tags" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 rt13 rt14 g1 a4 arg0 arg1 call5 a8 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcall_0 hp_7 hga_8 hgm_9 hcall_1 hp_13 hsa_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_close_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt13 rt14 g1 a4 arg0 arg1 call5 a8 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call5 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_open_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "SearchDialogBase" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "open" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "ok" (.bool true)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "insert_tags" (arg3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt7 rt8 g1 a4 arg0 arg1 arg2 call5 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hsa_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_open_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 g1 a4 arg0 arg1 arg2 call5 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_show_hit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "text" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_replace_py_ReplaceDialog_show_hit_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (g1 : Val) (a4 : Val) (arg2 : Val) (arg3 : Val) (call5 : Val) (arg0 : Val) (a9 : Val) (m11 : Val) (arg1 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_RPCClient___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "socket" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "socket" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "listening_sock" (call5)) →
    (ConcreteAttrRead2 (rt7) (arg0) "listening_sock" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "bind" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [arg1])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "listening_sock" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "listen" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [Val.int 1])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt7 rt14 rt21 g1 a4 arg2 arg3 call5 arg0 a9 m11 arg1 call13 a16 m18 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hsa_10 hga_11 hgm_12 hcall_1 hp_16 hga_17 hgm_18 hcall_2 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_RPCClient___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 rt10 rt14 rt15 rt17 rt21 g1 a4 arg2 arg3 call5 arg0 a9 m11 .null arg1 call13 a16 m18 .null call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_RPCClient_accept_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "listening_sock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_RPCClient_accept_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO__stage0_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "bufstate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 k_1 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO__stage0_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO__stage1_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "bufstate" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_39_thm : b_39_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO__stage1_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt20 : Rt) (rt25 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (res4 : Val) (call6 : Val) (m9 : Val) (callkw12 : Val) (m15 : Val) (res17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_asyncreturn_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "debug" (m2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "asyncreturn:%d:call getresponse(): ") (arg1) (res4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteMethodRead (rt7) (arg0) "getresponse" (m9)) →
    (kwNames (k_2) (rt7) = .ok kw11 (rt7)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg1, .float (UInt64.ofNat 4587366580439587226)])) (kw11) (rt7) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (arg0) "debug" (m15)) →
    (ConcreteBinOp2 (rt13) 6 (.str "asyncreturn:%d:response: ") (arg1) (res17)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [res17, callkw12])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteMethodRead (rt20) (arg0) "decoderesponse" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [callkw12])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt7 rt13 rt20 rt25 k_2 arg0 m2 arg1 res4 call6 m9 callkw12 m15 res17 call19 m22 call24 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hbo_3 hcall_0 hp_7 hgm_8 hp_9 hcall_1 hp_13 hp_14 hgm_15 hbo_16 hcall_2 hp_20 hgm_21 hcall_3 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt8 := rt7
  let rt14 := rt13
  let rt18 := rt14
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_asyncreturn_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt8 rt13 rt14 rt18 rt20 rt21 rt25 k_2 arg0 m2 .null arg1 res4 call6 m9 .null callkw12 m15 .null res17 call19 m22 .null call24 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt3 : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "sock" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt3) (arg0) "sock" (.none)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt3 arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hsa_3 hp_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_close_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_decode_interrupthook_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "EOFError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_decode_interrupthook_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_newseq_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "nextseq" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (a2) (Val.int 2) (res3)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "nextseq" (res3)) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (res3) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt5 arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hsa_3 hp_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_newseq_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) hp_4

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_pollpacket_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_stage0" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_pollpacket_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_putmessage_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "debug" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 k_2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_rpc_py_SocketIO_putmessage_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_run_py_cleanup_traceback_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (k_1) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_1 k_3 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_run_py_cleanup_traceback_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt10 : Rt) (rt16 : Rt) (rt21 : Rt) (rt25 : Rt) (rt29 : Rt) (rt33 : Rt) (rt37 : Rt) (rt40 : Rt) (rt45 : Rt) (k_1 : Val) (k_8 : Val) (mod1 : Val) (mod3 : Val) (impv5 : Val) (a8 : Val) (call9 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (m18 : Val) (call20 : Val) (arg1 : Val) (res22 : Val) (fmt24 : Val) (res26 : Val) (fmt28 : Val) (arg0 : Val) (a31 : Val) (fmt32 : Val) (a35 : Val) (fmt36 : Val) (callkw39 : Val) (m42 : Val) (call44 : Val) (kw38 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_run_py_show_socket_error_code k_1 k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tkinter" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "tkinter.messagebox" (k_1) (Val.int 0) (rt2) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "showerror" (rt4) (rt6) (impv5)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt6) (mod1) "Tk" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "util" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "fix_scaling" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [call9])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteMethodRead (rt16) (call9) "withdraw" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteBinOp2 (rt21) 26 (arg1) (Val.int 0) (res22)) →
    (∀ sv, (res22) ≠ .str sv) →
    (ConcreteExtFormat ext (res22) (.null) (rt21) (rt25) (fmt24)) →
    (ConcreteBinOp2 (rt25) 26 (arg1) (Val.int 1) (res26)) →
    (∀ sv, (res26) ≠ .str sv) →
    (ConcreteExtFormat ext (res26) (.null) (rt25) (rt29) (fmt28)) →
    (ConcreteAttrRead2 (rt29) (arg0) "errno" (a31)) →
    (∀ sv, (a31) ≠ .str sv) →
    (ConcreteExtFormat ext (a31) (.null) (rt29) (rt33) (fmt32)) →
    (ConcreteAttrRead2 (rt33) (arg0) "strerror" (a35)) →
    (∀ sv, (a35) ≠ .str sv) →
    (ConcreteExtFormat ext (a35) (.null) (rt33) (rt37) (fmt36)) →
    (kwNames (k_8) (rt37) = .ok kw38 (rt37)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "Subprocess Connection Error", .str (String.join (([Val.str "IDLE's subprocess can't connect to ", fmt24, Val.str ":", fmt28, Val.str ".\nFatal OSError #", fmt32, Val.str ": ", fmt36, Val.str ".\nSee the 'Startup failure' section of the IDLE doc, online at\nhttps://docs.python.org/3/library/idle.html#startup-failure"] : List Val).map fun | Val.str sv => sv | _ => "")), call9])) (kw38) (rt37) (rt40) (callkw39)) →
    (rt40.pendingExc = .null) →
    (ConcreteMethodRead (rt40) (call9) "destroy" (m42)) →
    (ConcreteExtCall2 ext (m42) ((withSelf (.null) [])) ([]) (rt40) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 60) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt2 rt4 rt6 rt10 rt16 rt21 rt25 rt29 rt33 rt37 rt40 rt45 k_1 k_8 mod1 mod3 impv5 a8 call9 g11 a14 call15 m18 call20 arg1 res22 fmt24 res26 fmt28 arg0 a31 fmt32 a35 fmt36 callkw39 m42 call44 kw38 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 him_4 hlz_5 hif_6 hp_7 hga_8 hcall_0 hp_12 hp_13 hlg_14 hga_15 hcall_1 hp_19 hgm_20 hcall_2 hp_24 hbo_25 hp_26 hfm_27 hbo_28 hp_29 hfm_30 hga_31 hp_32 hfm_33 hga_34 hp_35 hfm_36 hp_37 hcall_3 hp_41 hgm_42 hcall_4 hp_46
  let rt7 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt17 := rt16
  let rt23 := rt21
  let rt27 := rt25
  let rt30 := rt29
  let rt34 := rt33
  let rt41 := rt40
  have hw := (PyLean.Bytecode.Wave15p.w15p_Lib_idlelib_run_py_show_socket_error_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt13 rt16 rt17 rt21 rt23 rt25 rt27 rt29 rt30 rt33 rt34 rt37 rt40 rt41 rt45 k_1 k_8 mod1 mod3 impv5 a8 call9 g11 a14 call15 m18 .null call20 arg1 res22 fmt24 res26 fmt28 arg0 a31 fmt32 a35 fmt36 callkw39 m42 .null call44 kw38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_5) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_27) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_28) hp_29 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) hp_32 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_33) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_34) hp_35 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_36) hp_37 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_46

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15q.w15q_Lib_idlelib_run_py_StdioFile_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tags" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<%s>") (a2) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave15q.w15q_Lib_idlelib_run_py_StdioFile_name_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2)

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt14 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (arg1 : Val) (call11 : Val) (call13 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave15q.w15q_Lib_idlelib_run_py_fixdoc_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__doc__" (a2)) →
    (a2 = .none) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "textwrap" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "fill" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "textwrap" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "dedent" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [call11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteBinOp2 (rt14) 0 (.str "") (call13) (res15)) →
    (ConcreteAttrWrite (rt14) (rt17) (arg0) "__doc__" (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt12 rt14 rt17 arg0 a2 g3 a6 g7 a10 arg1 call11 call13 res15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hp_4 hlg_5 hga_6 hlg_7 hga_8 hcall_0 hp_12 hcall_1 hp_16 hbo_17 hsa_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave15q.w15q_Lib_idlelib_run_py_fixdoc_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt17 arg0 a2 g3 a6 g7 a10 arg1 call11 call13 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec)))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, b_49_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard80_bridge_count : Nat := 50
def shard80_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec))
theorem shard80_bridge_thm : shard80_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, chunk_2_thm⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-80"
    pyFile := "Lib/idlelib/iomenu.py"
    pyFns := ["libBridgesExt_shard_80"]
    statement := "ConcreteBridgeExt2 bridges for 50 real Lib functions (24 ok, 26 err; 30 pure, 20 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt80.lean"
    status := .proven
    prop := ``shard80_bridge_spec
    thm := some ``shard80_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt80
