import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22n
import PyLean.Bytecode.Wave22o
import PyLean.Bytecode.Wave22p

/-!
PyLean.Tier2.LibBridgesExt186 — Auto-generated ConcreteBridgeExt2 Shards (Shard 186, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt186

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser__read_inner_L1085_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_ReadState" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser__read_inner_L1085_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt18 : Rt) (rt22 : Rt) (rt25 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (m12 : Val) (call14 : Val) (a17 : Val) (g19 : Val) (call21 : Val) (a24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_add_section_L710_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "default_section" (a2)) →
    (ConcreteCompare 88 (arg1) (a2) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "UNNAMED_SECTION" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sections" (a8)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) (arg1) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dict" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "_sections" (a17)) →
    (ConcreteSetItem (rt15) (rt18) (a17) (arg1) (call14)) →
    (ConcreteGlobalRead (rt18) f "SectionProxy" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0, arg1])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteAttrRead2 (rt22) (arg0) "_proxies" (a24)) →
    (ConcreteSetItem (rt22) (rt25) (a24) (arg1) (call21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt15 rt18 rt22 rt25 arg1 arg0 a2 g5 a8 m12 call14 a17 g19 call21 a24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcm_3 hlg_4 hp_5 hga_6 hct_7 hgm_8 hcall_0 hp_12 hga_13 hsi_14 hlg_15 hcall_1 hp_19 hga_20 hsi_21
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt10 := rt7
  let rt11 := rt10
  let rt16 := rt15
  let rt20 := rt18
  let rt23 := rt22
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_add_section_L710_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt11 rt15 rt16 rt18 rt20 rt22 rt23 rt25 arg1 arg0 a2 g5 a8 m12 .null call14 a17 g19 call21 a24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_21)

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt23 : Rt) (rt25 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (res3 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (a14 : Val) (call15 : Val) (g17 : Val) (m20 : Val) (call22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_options_L735_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_sections" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a2) (arg1) (res3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) "copy" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt9) (call8) "update" (m11)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_defaults" (a14)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [a14])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "list" (g17)) →
    (ConcreteMethodRead (rt16) (call8) "keys" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt9 rt16 rt23 rt25 arg0 a2 arg1 res3 m6 call8 m11 a14 call15 g17 m20 call22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hbo_3 hgm_4 hcall_0 hp_8 hp_9 hgm_10 hga_11 hcall_1 hp_15 hlg_16 hgm_17 hcall_2 hp_21 hcall_3 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_options_L735_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt9 rt10 rt13 rt16 rt18 rt19 rt23 rt25 arg0 a2 arg1 res3 m6 .null call8 m11 .null a14 call15 g17 m20 .null call22 call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_read_L744_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_1 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_read_L744_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_write_L963_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthyErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 k_2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 htre_1
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_RawConfigParser_write_L963_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_err P HostExt2.empty ctx _ _ _ _ htre_1)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_SectionProxy___iter___L1335_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_options" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (call4) "__iter__" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_SectionProxy___iter___L1335_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 arg0 m2 .null call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_SectionProxy__options_L1338_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "default_section" (a6)) →
    (ConcreteCompare 119 (a2) (a6) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "defaults" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt15 arg0 a2 a4 a6 a10 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py_SectionProxy__options_L1338_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt15 arg0 a2 a4 a6 a10 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (rt21 : Rt) (rt23 : Rt) (rt25 : Rt) (rt26 : Rt) (k_0 : Val) (k_1 : Val) (fn1 : Val) (arg1 : Val) (call3 : Val) (fn5 : Val) (arg2 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (m14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (call22 : Val) (call24 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__CommentSpec___init___L589_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (ConcreteExtCall2 ext (fn1) ((withSelf (arg1) [])) ([]) (rt2) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt4) = .ok fn5 rt6) →
    (ConcreteExtCall2 ext (fn5) ((withSelf (arg2) [])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "re" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "compile" (a12)) →
    (ConcreteMethodRead (rt8) (.str "|") "join" (m14)) →
    (ConcreteGlobalRead (rt8) f "itertools" (g16)) →
    (ConcreteAttrRead2 (rt8) (g16) "chain" (a19)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [call3, call7])) ([]) (rt8) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "pattern" (call24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 rt21 rt23 rt25 rt26 k_0 k_1 fn1 arg1 call3 fn5 arg2 call7 g9 a12 m14 g16 a19 call20 call22 call24 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hcall_0 hp_7 hp_8 hp_9 hcall_1 hp_13 hp_14 hlg_15 hga_16 hgm_17 hlg_18 hga_19 hcall_2 hp_23 hcall_3 hp_27 hcall_4 hp_31 hsa_32
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt17 := rt13
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__CommentSpec___init___L589_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt17 rt18 rt21 rt23 rt25 rt26 k_0 k_1 fn1 arg1 call3 fn5 arg2 call7 g9 a12 m14 .null g16 a19 call20 call22 call24 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt16 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (arg2 : Val) (m7 : Val) (call9 : Val) (arg0 : Val) (a13 : Val) (cmp15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__Line___init___L582_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "strip" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg2) "strip" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call4])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "clean" (call9)) →
    (ConcreteAttrRead2 (rt11) (arg0) "clean" (a13)) →
    (ConcreteCompare 103 (call4) (a13) (cmp15)) →
    (ConcreteAttrWrite (rt11) (rt16) (arg0) "has_comments" (cmp15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt5 rt10 rt11 rt16 arg1 m2 call4 arg2 m7 call9 arg0 a13 cmp15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hsa_14 hga_15 hcm_16 hsa_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt11
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__Line___init___L582_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt12 rt14 rt16 arg1 m2 .null call4 arg2 m7 .null call9 arg0 a13 cmp15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (cf2 : Val) (g3 : Val) (dv5 : Val) (arg0 : Val) (sup7 : Val) (sa9 : Val) (arg1 : Val) (call11 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__Line___new___L579_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "super" (g3)) →
    (cellGet (cf2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else [])) ([]) (rt6) (rt8) (sup7)) →
    (ConcreteAttrRead2 (rt8) (sup7) "__new__" (sa9)) →
    (ConcreteExtCall2 ext (sa9) ((withSelf (.null) [arg0, arg1])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt8 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hp_7 hcall_0 hga_9 hcall_1 hp_13
  let rt4 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_configparser_py__Line___new___L579_wp.2) P (concreteOMExt2 P ext) f rt rt4 rt6 rt8 rt10 rt12 cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt19 : Rt) (rt21 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (dv5 : Val) (call7 : Val) (g9 : Val) (dv11 : Val) (call13 : Val) (fn17 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_contextlib_py_AsyncContextDecorator___call___L129_code k_0 k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "wraps" (g3)) →
    (cellGet (Val.ref (rt1).heap.size) (rt2) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [dv5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_isasyncgenfunction" (g9)) →
    (cellGet (Val.ref (rt1).heap.size) (rt8) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [dv11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt14 with heap := (rt14).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn17 rt18) →
    ((setFuncAttrBody 8 (.ref (rt14).heap.size) (fn17) : RM Unit) (rt18) = .ok () rt19) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (call7) ((withSelf (.null) [fn17])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt1 rt2 rt6 rt8 rt12 rt14 rt18 rt19 rt21 k_0 k_1 k_2 k_3 arg0 arg1 g3 dv5 call7 g9 dv11 call13 fn17 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hp_7 hp_8 hcall_0 hp_12 hp_13 hlg_14 hp_15 hp_16 hcall_1 hp_20 htr_21 hp_22 hp_23 hp_24 hcall_2 hp_28
  let rt4 := rt2
  let rt10 := rt8
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_contextlib_py_AsyncContextDecorator___call___L129_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt21 k_0 k_1 k_2 k_3 arg0 arg1 g3 dv5 call7 g9 dv11 call13 fn17 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 hp_16 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 hp_23 hp_24 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt14 : Rt) (rt18 : Rt) (rt19 : Rt) (rt21 : Rt) (k_0 : Val) (k_1 : Val) (k_2 : Val) (k_3 : Val) (arg0 : Val) (arg1 : Val) (g3 : Val) (dv5 : Val) (call7 : Val) (g9 : Val) (dv11 : Val) (call13 : Val) (fn17 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_contextlib_py_ContextDecorator___call___L87_code k_0 k_1 k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "wraps" (g3)) →
    (cellGet (Val.ref (rt1).heap.size) (rt2) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [dv5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_isasyncgenfunction" (g9)) →
    (cellGet (Val.ref (rt1).heap.size) (rt8) = .ok dv11 rt12) →
    ((dv11 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [dv11])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt14 with heap := (rt14).heap.push (.tuple ([Val.ref (rt1).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn17 rt18) →
    ((setFuncAttrBody 8 (.ref (rt14).heap.size) (fn17) : RM Unit) (rt18) = .ok () rt19) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (call7) ((withSelf (.null) [fn17])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt1 rt2 rt6 rt8 rt12 rt14 rt18 rt19 rt21 k_0 k_1 k_2 k_3 arg0 arg1 g3 dv5 call7 g9 dv11 call13 fn17 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hp_7 hp_8 hcall_0 hp_12 hp_13 hlg_14 hp_15 hp_16 hcall_1 hp_20 htr_21 hp_22 hp_23 hp_24 hcall_2 hp_28
  let rt4 := rt2
  let rt10 := rt8
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_contextlib_py_ContextDecorator___call___L87_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt21 k_0 k_1 k_2 k_3 arg0 arg1 g3 dv5 call7 g9 dv11 call13 fn17 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) hp_15 hp_16 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) hp_22 hp_23 hp_24 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py__reduce_ex_L60_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 2) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py__reduce_ex_L60_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt15 : Rt) (rt24 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val) (arg0 : Val) (arg1 : Val) (g9 : Val) (m12 : Val) (call14 : Val) (g18 : Val) (m21 : Val) (call23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py_add_extension_L178_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 1) (call3) (.bool true)) →
    (ConcreteCompare 58 (call3) (.int (2147483647)) (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt4 with heap := (rt4).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) f "_extension_registry" (g9)) →
    (ConcreteMethodRead ({ rt4 with heap := (rt4).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (g9) "get" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.ref (rt4).heap.size])) ([]) ({ rt4 with heap := (rt4).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 88 (call14) (call3) (.bool true)) →
    (ConcreteGlobalRead (rt15) f "_inverted_registry" (g18)) →
    (ConcreteMethodRead (rt15) (g18) "get" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [call3])) ([]) (rt15) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteCompare 88 (call23) (.ref (rt4).heap.size) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt4 rt15 rt24 g1 arg2 call3 arg0 arg1 g9 m12 call14 g18 m21 call23 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hcm_9 hcm_10 hp_11 hlg_12 hgm_13 hcall_1 hp_17 hcm_18 hlg_19 hgm_20 hcall_2 hp_24 hcm_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt7 := rt5
  let rt10 := { rt7 with heap := (rt7).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }
  let rt11 := rt10
  let rt16 := rt15
  let rt19 := rt16
  let rt20 := rt19
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py_add_extension_L178_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt11 rt15 rt16 rt19 rt20 rt24 rt25 g1 arg2 call3 arg0 arg1 g9 m12 .null call14 g18 m21 .null call23
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_25)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt16 : Rt) (rt21 : Rt) (rt24 : Rt) (arg0 : Val) (arg1 : Val) (g1 : Val) (m4 : Val) (call6 : Val) (arg2 : Val) (g10 : Val) (m13 : Val) (call15 : Val) (g19 : Val) (g22 : Val) (g25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py_remove_extension_L196_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) f "_extension_registry" (g1)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (g1) "get" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteCompare 119 (call6) (arg2) (.bool false)) →
    (ConcreteGlobalRead (rt7) f "_inverted_registry" (g10)) →
    (ConcreteMethodRead (rt7) (g10) "get" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg2])) ([]) (rt7) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteCompare 119 (call15) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.bool false)) →
    (ConcreteGlobalRead (rt16) f "_extension_registry" (g19)) →
    (ConcreteDelItem (rt16) (rt21) (g19) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteGlobalRead (rt21) f "_inverted_registry" (g22)) →
    (ConcreteDelItem (rt21) (rt24) (g22) (arg2)) →
    (ConcreteGlobalRead (rt24) f "_extension_cache" (g25)) →
    (ConcreteContains (rt24) (g25) (arg2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt7 rt16 rt21 rt24 arg0 arg1 g1 m4 call6 arg2 g10 m13 call15 g19 g22 g25 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hcm_10 hlg_11 hgm_12 hcall_1 hp_16 hcm_17 hlg_18 hdi_19 hlg_20 hdi_21 hlg_22 hct_23
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg0, arg1] : List Val).toArray) }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt17 := rt16
  let rt20 := rt17
  let rt23 := rt21
  let rt26 := rt24
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_copyreg_py_remove_extension_L196_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt11 rt12 rt16 rt17 rt20 rt21 rt23 rt24 rt26 rt28 arg0 arg1 g1 m4 .null call6 arg2 g10 m13 .null call15 g19 g22 g25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_19) (concrete_loadGlobal_of_read _ _ _ _ hlg_20) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_23)

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_csv_py_Sniffer_has_header_L466_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "reader" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_csv_py_Sniffer_has_header_L466_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt14 : Rt) (arg1 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (call10 : Val) (arg0 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_CDLL__load_library_L443_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_sys" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "platform" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "startswith" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "aix"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteAttrWrite (rt11) (rt14) (arg0) "_name" (arg1)) →
    ((arg3 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (arg3) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt11 rt14 arg1 g3 a6 m8 call10 arg0 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hlg_4 hga_5 hgm_6 hcall_0 hp_10 htr_11 hsa_12 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_CDLL__load_library_L443_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt13 rt14 arg1 g3 a6 m8 .null call10 arg0 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt6 : Rt) (rt11 : Rt) (rt18 : Rt) (rt26 : Rt) (rt28 : Rt) (rt30 : Rt) (k_4 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (g4 : Val) (arg2 : Val) (m8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (g23 : Val) (dv25 : Val) (dv27 : Val) (dv29 : Val) (res31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_CFUNCTYPE_L71_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "_FUNCFLAG_CDECL" (g4)) →
    (cellSet (Val.ref (rt2).heap.size) (g4) (rt3) = .ok () rt6) →
    (ConcreteMethodRead (rt6) (arg2) "pop" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "use_errno", .bool false])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteMethodRead (rt11) (arg2) "pop" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "use_last_error", .bool false])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteTruthy (rt18) (arg2) false) →
    (ConcreteGlobalRead (rt18) f "_c_functype_cache" (g23)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt18) = .ok dv25 rt26) →
    ((dv25 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt1).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt2).heap.size) (rt28) = .ok dv29 rt30) →
    ((dv29 : Val) ≠ Val.null) →
    (ConcreteBinOp2 ({ rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }) 26 (g23) (.ref (rt30).heap.size) (res31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (res31) { { rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) } with pyRecursionRemaining := ({ rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt1 rt2 rt3 rt6 rt11 rt18 rt26 rt28 rt30 k_4 arg0 arg1 arg4 g4 arg2 m8 call10 m15 call17 g23 dv25 dv27 dv29 res31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hp_11 hgm_12 hcall_0 hp_16 htr_17 hgm_18 hcall_1 hp_22 htr_23 htr_24 hlg_25 hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 hbo_32
  let rt5 := rt3
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt32 := { rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_CFUNCTYPE_L71_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 k_4 arg0 arg1 arg4 g4 arg2 m8 .null call10 m15 .null call17 g23 dv25 dv27 dv29 res31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (arg1 : Val) (res1 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_LibraryLoader___getattr___L529_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (Val.int 0) (res1)) →
    (ConcreteCompare 88 (res1) (.str "_") (.bool false)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dlltype" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "setattr" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg0, arg1, call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call8) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt9 rt13 arg1 res1 arg0 m6 call8 g10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hcm_3 hgm_4 hcall_0 hp_8 hp_9 hlg_10 hcall_1 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_LibraryLoader___getattr___L529_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt13 arg1 res1 arg0 m6 .null call8 g10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt6 : Rt) (rt11 : Rt) (rt18 : Rt) (rt26 : Rt) (rt28 : Rt) (rt30 : Rt) (k_3 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (g4 : Val) (arg2 : Val) (m8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (g23 : Val) (dv25 : Val) (dv27 : Val) (dv29 : Val) (res31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_WINFUNCTYPE_L112_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg1)) } = rt2) →
    (1 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "_FUNCFLAG_STDCALL" (g4)) →
    (cellSet (Val.ref (rt2).heap.size) (g4) (rt3) = .ok () rt6) →
    (ConcreteMethodRead (rt6) (arg2) "pop" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "use_errno", .bool false])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteMethodRead (rt11) (arg2) "pop" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "use_last_error", .bool false])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteTruthy (rt18) (call17) false) →
    (ConcreteTruthy (rt18) (arg2) false) →
    (ConcreteGlobalRead (rt18) f "_win_functype_cache" (g23)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt18) = .ok dv25 rt26) →
    ((dv25 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt1).heap.size) (rt26) = .ok dv27 rt28) →
    ((dv27 : Val) ≠ Val.null) →
    (cellGet (Val.ref (rt2).heap.size) (rt28) = .ok dv29 rt30) →
    ((dv29 : Val) ≠ Val.null) →
    (ConcreteBinOp2 ({ rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }) 26 (g23) (.ref (rt30).heap.size) (res31)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (res31) { { rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) } with pyRecursionRemaining := ({ rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt1 rt2 rt3 rt6 rt11 rt18 rt26 rt28 rt30 k_3 arg0 arg1 arg4 g4 arg2 m8 call10 m15 call17 g23 dv25 dv27 dv29 res31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hp_11 hgm_12 hcall_0 hp_16 htr_17 hgm_18 hcall_1 hp_22 htr_23 htr_24 hlg_25 hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 hbo_32
  let rt5 := rt3
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt32 := { rt30 with heap := (rt30).heap.push (.tuple ([dv25, dv27, dv29] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py_WINFUNCTYPE_L112_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 k_3 arg0 arg1 arg4 g4 arg2 m8 .null call10 m15 .null call17 g23 dv25 dv27 dv29 res31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) hp_26 hp_27 hp_28 hp_29 hp_30 hp_31 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt8 : Rt) (rt10 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (arg1 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py__check_size_L143_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "struct" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "calcsize" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt4) f "sizeof" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (impv3) ((withSelf (.null) [arg1])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteCompare 119 (call7) (call9) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt2 rt4 rt8 rt10 k_1 mod1 impv3 arg1 g5 arg0 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hp_6 hlg_7 hcall_0 hp_11 hcall_1 hp_15 hp_16 hp_17 hcm_18
  let rt6 := rt4
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py__check_size_L143_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 k_1 mod1 impv3 arg1 g5 arg0 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt30 : Rt) (rt31 : Rt) (rt41 : Rt) (rt42 : Rt) (g1 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (m11 : Val) (call13 : Val) (g15 : Val) (a18 : Val) (g21 : Val) (a24 : Val) (g25 : Val) (g27 : Val) (call29 : Val) (g32 : Val) (a35 : Val) (g36 : Val) (g38 : Val) (call40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py__reset_cache_L341_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_pointer_type_cache_fallback" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "clear" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteGlobalRead (rt7) f "_c_functype_cache" (g8)) →
    (ConcreteMethodRead (rt7) (g8) "clear" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteGlobalRead (rt14) f "_os" (g15)) →
    (ConcreteAttrRead2 (rt14) (g15) "name" (a18)) →
    (ConcreteCompare 88 (a18) (.str "nt") (.bool false)) →
    (ConcreteGlobalRead (rt14) f "c_wchar_p" (g21)) →
    (ConcreteAttrRead2 (rt14) (g21) "from_param" (a24)) →
    (ConcreteGlobalRead (rt14) f "POINTER" (g25)) →
    (ConcreteGlobalRead (rt14) f "c_wchar" (g27)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [g27])) ([]) (rt14) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteAttrWrite (rt30) (rt31) (call29) "from_param" (a24)) →
    (ConcreteGlobalRead (rt31) f "c_char_p" (g32)) →
    (ConcreteAttrRead2 (rt31) (g32) "from_param" (a35)) →
    (ConcreteGlobalRead (rt31) f "POINTER" (g36)) →
    (ConcreteGlobalRead (rt31) f "c_char" (g38)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [g38])) ([]) (rt31) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (ConcreteAttrWrite (rt41) (rt42) (call40) "from_param" (a35)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt7 rt14 rt30 rt31 rt41 rt42 g1 m4 call6 g8 m11 call13 g15 a18 g21 a24 g25 g27 call29 g32 a35 g36 g38 call40 h0 hc hip hst hown hrec hexc hlg_0 hgm_1 hcall_0 hp_5 hlg_6 hgm_7 hcall_1 hp_11 hlg_12 hga_13 hcm_14 hlg_15 hga_16 hlg_17 hlg_18 hcall_2 hp_22 hsa_23 hlg_24 hga_25 hlg_26 hlg_27 hcall_3 hp_31 hsa_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt23 := rt22
  let rt26 := rt23
  let rt28 := rt26
  let rt33 := rt31
  let rt34 := rt33
  let rt37 := rt34
  let rt39 := rt37
  have hw := (PyLean.Bytecode.Wave22n.w22n_Lib_ctypes___init___py__reset_cache_L341_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt19 rt22 rt23 rt26 rt28 rt30 rt31 rt33 rt34 rt37 rt39 rt41 rt42 g1 m4 .null call6 g8 m11 .null call13 g15 a18 g21 a24 g25 g27 call29 g32 a35 g36 g38 call40
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes___init___py___getattr___L678_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "__version__") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "__version__", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "1.1.0") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes___init___py___getattr___L678_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt17 : Rt) (rt26 : Rt) (rt31 : Rt) (k_4 : Val) (g1 : Val) (g3 : Val) (fmt5 : Val) (arg0 : Val) (g7 : Val) (g9 : Val) (callkw12 : Val) (g14 : Val) (call16 : Val) (a21 : Val) (m23 : Val) (call25 : Val) (m28 : Val) (call30 : Val) (kw11 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_ld_headers_L97_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "Popen" (g1)) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "AIX_ABI" (g3)) →
    (∀ sv, (g3 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (g3) (.null) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt6) (fmt5)) →
    (ConcreteGlobalRead ({ rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) }) f "PIPE" (g7)) →
    (ConcreteGlobalRead ({ rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) }) f "DEVNULL" (g9)) →
    (kwNames (k_4) ({ rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) }) = .ok kw11 ({ rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [.ref (rt6).heap.size, .bool true, g7, g9])) (kw11) ({ rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) }) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "get_ld_header" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [callkw12])) ([]) (rt13) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt17) (call16) false) →
    (ConcreteAttrRead2 (rt17) (callkw12) "stdout" (a21)) →
    (ConcreteMethodRead (rt17) (a21) "close" (m23)) →
    (ConcreteExtCall2 ext (m23) ((withSelf (.null) [])) ([]) (rt17) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteMethodRead (rt26) (callkw12) "wait" (m28)) →
    (ConcreteExtCall2 ext (m28) ((withSelf (.null) [])) ([]) (rt26) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt6 rt13 rt17 rt26 rt31 k_4 g1 g3 fmt5 arg0 g7 g9 callkw12 g14 call16 a21 m23 call25 m28 call30 kw11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hp_4 hfm_5 hlg_6 hlg_7 hp_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 hp_19 htr_20 hga_21 hgm_22 hcall_2 hp_26 hgm_27 hcall_3 hp_31
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt2
  let rt8 := { rt6 with heap := (rt6).heap.push (.list ([.str "/usr/bin/dump", .str (String.join (([Val.str "-X", fmt5] : List Val).map fun | Val.str sv => sv | _ => "")), .str "-H", arg0] : List Val).toArray) }
  let rt10 := rt8
  let rt15 := rt13
  let rt19 := rt17
  let rt20 := rt19
  let rt22 := rt20
  let rt27 := rt26
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_ld_headers_L97_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt13 rt15 rt17 rt19 rt20 rt22 rt26 rt27 rt31 k_4 g1 g3 fmt5 arg0 g7 g9 callkw12 g14 call16 a21 m23 .null call25 m28 .null call30 kw11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_31

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_legacy_L147_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "AIX_ABI" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_legacy_L147_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (rt6 : Rt) (rt12 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt23 : Rt) (k_3 : Val) (arg0 : Val) (dv2 : Val) (fmt4 : Val) (g7 : Val) (g9 : Val) (fn11 : Val) (arg1 : Val) (call14 : Val) (call16 : Val) (call18 : Val) (g20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_one_match_L133_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (∀ sv, (dv2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (dv2) (.null) (rt3) (rt5) (fmt4)) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (.str (String.join (([Val.str "\\[(", fmt4, Val.str ")\\]"] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt5) = .ok () rt6) →
    (ConcreteGlobalRead (rt6) f "list" (g7)) →
    (ConcreteGlobalRead (rt6) f "filter" (g9)) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn11 rt12) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn11) : RM Unit) (rt12) = .ok () rt13) →
    (ConcreteExtCall2 ext (fn11) ((withSelf (arg1) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [.none, call14])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call16])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt19) f "len" (g20)) →
    (ConcreteExtCall2 ext (g20) ((withSelf (.null) [call18])) ([]) (rt19) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteCompare 88 (call22) (Val.int 1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt1 rt3 rt5 rt6 rt12 rt13 rt15 rt17 rt19 rt23 k_3 arg0 dv2 fmt4 g7 g9 fn11 arg1 call14 call16 call18 g20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hfm_7 hp_8 hlg_9 hlg_10 hp_11 hp_12 hcall_0 hp_16 hcall_1 hp_20 hcall_2 hp_24 hp_25 hlg_26 hcall_3 hp_30 hcm_31
  let rt8 := rt6
  let rt10 := rt8
  let rt21 := rt19
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__aix_py_get_one_match_L133_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt6 rt8 rt10 rt12 rt13 rt15 rt17 rt19 rt21 rt23 rt24 k_3 arg0 dv2 fmt4 g7 g9 fn11 arg1 call14 call16 call18 g20 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (concrete_loadGlobal_of_read _ _ _ _ hlg_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_padding_spec_L326_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 58 (arg0) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.str "") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hcm_1
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_padding_spec_L326_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_1)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (res5 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_round_down_L14_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 188 (arg0) (Val.int 0) (.bool true)) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (arg0) (arg1) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (res5) (arg1) (res7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (res7) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt arg0 arg1 res5 res7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3 hbo_4 hbo_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_round_down_L14_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt8 arg0 arg1 res5 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (res5 : Val) (res7 : Val) (res9 : Val) (res11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_round_up_L19_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 188 (arg0) (Val.int 0) (.bool true)) →
    (ConcreteCompare 148 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (arg1) (res5)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (res5) (Val.int 1) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 2 (res7) (arg1) (res9)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (res9) (arg1) (res11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (res11) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt arg0 arg1 res5 res7 res9 res11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hcm_3 hbo_4 hbo_5 hbo_6 hbo_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes__layout_py_round_up_L19_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 rt8 rt10 rt12 arg0 arg1 res5 res7 res9 res11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_macholib___init___py___getattr___L9_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "__version__") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "__version__", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "1.0") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_macholib___init___py___getattr___L9_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_9 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__findLib_gcc_L215_code k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 k_9 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__findLib_gcc_L215_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_9 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_8 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__findLib_ld_L413_code k_8)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_31_thm : b_31_spec := by
  intro P f rt rt2 k_8 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__findLib_ld_L413_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_8 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (k_3 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_build_version_L10_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sys" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "version" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "find" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "MSC v."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call8) (.int (-1)) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (Val.int 6) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt9 k_3 g1 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7 hp_8 hcm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_build_version_L10_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 k_3 g1 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt14 : Rt) (rt16 : Rt) (g1 : Val) (a4 : Val) (res5 : Val) (call7 : Val) (g9 : Val) (arg0 : Val) (g11 : Val) (call13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_module_filename_L94_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "wintypes" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "WCHAR" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (a4) (.int (32767)) (res5)) →
    (ConcreteExtCall2 ext (res5) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_k32_get_module_file_name" (g9)) →
    (ConcreteGlobalRead (rt8) f "len" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call7])) ([]) (rt8) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, call7, call13])) ([]) (rt14) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt8 rt14 rt16 g1 a4 res5 call7 g9 arg0 g11 call13 call15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hbo_3 hcall_0 hp_7 hp_8 hlg_9 hlg_10 hcall_1 hp_14 hcall_2 hp_18 htr_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt8
  let rt12 := rt10
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_module_filename_L94_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt18 g1 a4 res5 call7 g9 arg0 g11 call13 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt20 : Rt) (rt28 : Rt) (rt34 : Rt) (rt36 : Rt) (rt50 : Rt) (rt56 : Rt) (k_2 : Val) (g1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (a16 : Val) (res17 : Val) (call19 : Val) (g21 : Val) (g23 : Val) (a26 : Val) (call27 : Val) (g29 : Val) (a32 : Val) (call33 : Val) (call35 : Val) (a40 : Val) (g41 : Val) (a44 : Val) (g45 : Val) (a48 : Val) (call49 : Val) (res51 : Val) (g53 : Val) (call55 : Val) (sl59 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_module_handles_L100_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_enum_process_modules" (g1)) →
    ((g1 : Val) ≠ Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_current_process" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "wintypes" (g7)) →
    (ConcreteAttrRead2 (rt6) (g7) "DWORD" (a10)) →
    (ConcreteExtCall2 ext (a10) ((withSelf (.null) [])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "wintypes" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "HMODULE" (a16)) →
    (ConcreteBinOp2 (rt12) 5 (a16) (.int (1024)) (res17)) →
    (ConcreteExtCall2 ext (res17) ((withSelf (.null) [])) ([]) (rt12) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "_enum_process_modules" (g21)) →
    (ConcreteGlobalRead (rt20) f "ctypes" (g23)) →
    (ConcreteAttrRead2 (rt20) (g23) "sizeof" (a26)) →
    (ConcreteExtCall2 ext (a26) ((withSelf (.null) [call19])) ([]) (rt20) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteGlobalRead (rt28) f "ctypes" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "byref" (a32)) →
    (ConcreteExtCall2 ext (a32) ((withSelf (.null) [call11])) ([]) (rt28) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [call5, call19, call27, call33])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteTruthy (rt36) (call35) true) →
    (ConcreteAttrRead2 (rt36) (call11) "value" (a40)) →
    (ConcreteGlobalRead (rt36) f "ctypes" (g41)) →
    (ConcreteAttrRead2 (rt36) (g41) "sizeof" (a44)) →
    (ConcreteGlobalRead (rt36) f "wintypes" (g45)) →
    (ConcreteAttrRead2 (rt36) (g45) "HMODULE" (a48)) →
    (ConcreteExtCall2 ext (a44) ((withSelf (.null) [a48])) ([]) (rt36) (rt50) (call49)) →
    (rt50.pendingExc = .null) →
    (ConcreteBinOp2 (rt50) 2 (a40) (call49) (res51)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt50) f "len" (g53)) →
    (ConcreteExtCall2 ext (g53) ((withSelf (.null) [call19])) ([]) (rt50) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteCompare 58 (res51) (call55) (.bool true)) →
    (ConcreteGetItem ({ rt56 with heap := (rt56).heap.push (.slice (.none) (res51) .none) }) (call19) (.ref (rt56).heap.size) (sl59)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (sl59) { { rt56 with heap := (rt56).heap.push (.slice (.none) (res51) .none) } with pyRecursionRemaining := ({ rt56 with heap := (rt56).heap.push (.slice (.none) (res51) .none) }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt12 rt20 rt28 rt34 rt36 rt50 rt56 k_2 g1 g3 call5 g7 a10 call11 g13 a16 res17 call19 g21 g23 a26 call27 g29 a32 call33 call35 a40 g41 a44 g45 a48 call49 res51 g53 call55 sl59 h0 hc hip hst hown hrec hexc hlg_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 hp_14 hp_15 hlg_16 hga_17 hbo_18 hcall_2 hp_22 hp_23 hlg_24 hlg_25 hga_26 hcall_3 hp_30 hlg_31 hga_32 hcall_4 hp_36 hcall_5 hp_40 htr_41 hga_42 hlg_43 hga_44 hlg_45 hga_46 hcall_6 hp_50 hbo_51 hp_52 hlg_53 hcall_7 hp_57 hcm_58 hgi_59
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  let rt22 := rt20
  let rt24 := rt22
  let rt25 := rt24
  let rt30 := rt28
  let rt31 := rt30
  let rt38 := rt36
  let rt39 := rt38
  let rt42 := rt39
  let rt43 := rt42
  let rt46 := rt43
  let rt47 := rt46
  let rt52 := rt50
  let rt54 := rt52
  let rt57 := rt56
  let rt60 := { rt57 with heap := (rt57).heap.push (.slice (.none) (res51) .none) }
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__get_module_handles_L100_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt31 rt34 rt36 rt38 rt39 rt42 rt43 rt46 rt47 rt50 rt52 rt54 rt56 rt57 rt60 k_2 g1 g3 call5 g7 a10 call11 g13 a16 res17 call19 g21 g23 a26 call27 g29 a32 call33 call35 a40 g41 a44 g45 a48 call49 res51 g53 call55 sl59
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_51) hp_52 (concrete_loadGlobal_of_read _ _ _ _ hlg_53) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_57 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_58) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_59)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (rt21 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (sm5 : Val) (sself6 : Val) (sm8 : Val) (sself9 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (cmp19 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__is_wasm_L184_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "open" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "br"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 1) (rt4) (rt7) (some (sm5, sself6))) →
    (ConcreteExtLookupSpecial ext (call3) (specialName 0) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt12) (call11) "read" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [Val.int 4])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteCompare 72 (call16) (.bytes [0, 97, 115, 109]) (cmp19)) →
    (ConcreteExtCall2 ext (sm5) ((withSelf (sself6) [.none, .none, .none])) ([]) (rt17) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (cmp19) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt7 rt10 rt12 rt17 rt21 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 call16 cmp19 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hcm_19 hcall_3 hp_23
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt13 := rt12
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py__is_wasm_L184_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt7 rt10 rt12 rt13 rt17 rt18 rt21 g1 arg0 call3 sm5 sself6 sm8 sself9 call11 m14 .null call16 cmp19 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_19) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_dllist_L157_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_libc" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_dllist_L157_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_find_library_L138_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 6 (.str "lib%s.dylib") (arg0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_find_library_L138_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt24 : Rt) (rt26 : Rt) (k_1 : Val) (k_14 : Val) (mod1 : Val) (impv3 : Val) (g5 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (g17 : Val) (g19 : Val) (g21 : Val) (call23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_test_L455_code k_1 k_14)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "ctypes" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "cdll" (rt2) (rt4) (impv3)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "os" (g5)) →
    (ConcreteAttrRead2 (rt4) (g5) "name" (a8)) →
    (ConcreteCompare 88 (a8) (.str "nt") (.bool false)) →
    (ConcreteGlobalRead (rt4) f "os" (g11)) →
    (ConcreteAttrRead2 (rt4) (g11) "name" (a14)) →
    (ConcreteCompare 88 (a14) (.str "posix") (.bool false)) →
    (ConcreteGlobalRead (rt4) f "dllist" (g17)) →
    (ConcreteGlobalRead (rt4) f "print" (g19)) →
    (ConcreteGlobalRead (rt4) f "dllist" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [])) ([]) (rt4) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [call23])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt2 rt4 rt24 rt26 k_1 k_14 mod1 impv3 g5 a8 g11 a14 g17 g19 g21 call23 call25 h0 hc hip hst hown hrec hexc him_0 hlz_1 hif_2 hp_3 hlg_4 hga_5 hcm_6 hlg_7 hga_8 hcm_9 hlg_10 hlg_11 hlg_12 hcall_0 hp_16 hcall_1 hp_20
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  let rt15 := rt13
  let rt18 := rt15
  let rt20 := rt18
  let rt22 := rt20
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_ctypes_util_py_test_L455_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 rt18 rt20 rt22 rt24 rt26 k_1 k_14 mod1 impv3 g5 a8 g11 a14 g17 g19 g21 call23 call25
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_0 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_1) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_20

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (res7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_curses_ascii_py_unctrl_L89_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ctoi" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteCompare 88 (call3) (Val.int 127) (.bool true)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 1 (call3) (Val.int 128) (res7)) →
    (ConcreteTruthy (rt4) (res7) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.str "^?") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt4 g1 arg0 call3 res7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hcm_7 hp_8 hbo_9 htr_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_curses_ascii_py_unctrl_L89_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 g1 arg0 call3 res7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (m9 : Val) (arg1 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_curses_textpad_py_Textbox__end_of_line_L88_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_update_max_yx" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "maxx" (a7)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "_char_at" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg1, a7])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteCompare 119 (call11) (.str " ") (.bool false)) →
    (ConcreteCompare 88 (a7) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (a7) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt5 rt12 arg0 m2 call4 a7 m9 arg1 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hp_8 hgm_9 hcall_1 hp_13 hcm_14 hcm_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt13 := rt12
  let rt15 := rt13
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_curses_textpad_py_Textbox__end_of_line_L88_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 rt13 rt15 arg0 m2 .null call4 a7 m9 .null arg1 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_curses_textpad_py_Textbox__insert_printable_char_L102_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_update_max_yx" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_curses_textpad_py_Textbox__insert_printable_char_L102_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt40 : Rt) (rt44 : Rt) (rt48 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (a14 : Val) (a18 : Val) (a22 : Val) (a26 : Val) (a30 : Val) (a34 : Val) (a38 : Val) (a42 : Val) (a46 : Val) (fmt47 : Val) (cv3 : String) (cv7 : String) (cv11 : String) (cv15 : String) (cv19 : String) (cv23 : String) (cv27 : String) (cv31 : String) (cv35 : String) (cv39 : String) (cv43 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_Field___repr___L305_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a2)) →
    (ConcreteExtRepr ext (a2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (ConcreteAttrRead2 (rt4) (arg0) "type" (a6)) →
    (ConcreteExtRepr ext (a6) (rt4) (rt8) (.str cv7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "default" (a10)) →
    (ConcreteExtRepr ext (a10) (rt8) (rt12) (.str cv11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "default_factory" (a14)) →
    (ConcreteExtRepr ext (a14) (rt12) (rt16) (.str cv15)) →
    (ConcreteAttrRead2 (rt16) (arg0) "init" (a18)) →
    (ConcreteExtRepr ext (a18) (rt16) (rt20) (.str cv19)) →
    (ConcreteAttrRead2 (rt20) (arg0) "repr" (a22)) →
    (ConcreteExtRepr ext (a22) (rt20) (rt24) (.str cv23)) →
    (ConcreteAttrRead2 (rt24) (arg0) "hash" (a26)) →
    (ConcreteExtRepr ext (a26) (rt24) (rt28) (.str cv27)) →
    (ConcreteAttrRead2 (rt28) (arg0) "compare" (a30)) →
    (ConcreteExtRepr ext (a30) (rt28) (rt32) (.str cv31)) →
    (ConcreteAttrRead2 (rt32) (arg0) "metadata" (a34)) →
    (ConcreteExtRepr ext (a34) (rt32) (rt36) (.str cv35)) →
    (ConcreteAttrRead2 (rt36) (arg0) "kw_only" (a38)) →
    (ConcreteExtRepr ext (a38) (rt36) (rt40) (.str cv39)) →
    (ConcreteAttrRead2 (rt40) (arg0) "doc" (a42)) →
    (ConcreteExtRepr ext (a42) (rt40) (rt44) (.str cv43)) →
    (ConcreteAttrRead2 (rt44) (arg0) "_field_type" (a46)) →
    (∀ sv, (a46 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a46) (.null) (rt44) (rt48) (fmt47)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 64) f none rt = .ok (.str (String.join (([Val.str "Field(name=", Val.str cv3, Val.str ",type=", Val.str cv7, Val.str ",default=", Val.str cv11, Val.str ",default_factory=", Val.str cv15, Val.str ",init=", Val.str cv19, Val.str ",repr=", Val.str cv23, Val.str ",hash=", Val.str cv27, Val.str ",compare=", Val.str cv31, Val.str ",metadata=", Val.str cv35, Val.str ",kw_only=", Val.str cv39, Val.str ",doc=", Val.str cv43, Val.str ",_field_type=", fmt47, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt4 rt8 rt12 rt16 rt20 rt24 rt28 rt32 rt36 rt40 rt44 rt48 arg0 a2 a6 a10 a14 a18 a22 a26 a30 a34 a38 a42 a46 fmt47 cv3 cv7 cv11 cv15 cv19 cv23 cv27 cv31 cv35 cv39 cv43 h0 hc hip hst hown hrec hexc hp_0 hga_1 hrp_2 hga_3 hrp_4 hga_5 hrp_6 hga_7 hrp_8 hga_9 hrp_10 hga_11 hrp_12 hga_13 hrp_14 hga_15 hrp_16 hga_17 hrp_18 hga_19 hrp_20 hga_21 hrp_22 hga_23 hp_24 hfm_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt9 := rt8
  let rt13 := rt12
  let rt17 := rt16
  let rt21 := rt20
  let rt25 := rt24
  let rt29 := rt28
  let rt33 := rt32
  let rt37 := rt36
  let rt41 := rt40
  let rt45 := rt44
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_Field___repr___L305_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt28 rt29 rt32 rt33 rt36 rt37 rt40 rt41 rt44 rt45 rt48 arg0 a2 a6 a10 a14 a18 a22 a26 a30 a34 a38 a42 a46 fmt47 cv3 cv7 cv11 cv15 cv19 cv23 cv27 cv31 cv35 cv39 cv43
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) hp_24 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_25)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (arg0 : Val) (arg1 : Val) (mp4 : Val) (mp8 : Val) (mp12 : Val) (mp16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__FuncBuilder___init___L430_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "names" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "src" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "globals" (arg1)) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (ConcreteAttrWrite (rt5) (rt7) (arg0) "locals" (mp4)) →
    (mkDict (rt7) = .ok mp8 rt9) →
    (ConcreteAttrWrite (rt9) (rt11) (arg0) "overwrite_errors" (mp8)) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (ConcreteAttrWrite (rt13) (rt15) (arg0) "unconditional_adds" (mp12)) →
    (mkDict (rt15) = .ok mp16 rt17) →
    (ConcreteAttrWrite (rt17) (rt19) (arg0) "method_annotations" (mp16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 24) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 arg0 arg1 mp4 mp8 mp12 mp16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hsa_2 hsa_3 hsa_4 hp_5 hsa_7 hp_8 hsa_10 hp_11 hsa_13 hp_14 hsa_16
  let rt6 := rt5
  let rt10 := rt9
  let rt14 := rt13
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__FuncBuilder___init___L430_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt9 rt10 rt11 rt13 rt14 rt15 rt17 rt18 rt19 arg0 arg1 mp4 mp8 mp12 mp16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_2) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4) hp_5 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) hp_8 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) hp_11 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) hp_14 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt16 : Rt) (rt21 : Rt) (rt30 : Rt) (rt32 : Rt) (rt34 : Rt) (rt36 : Rt) (arg4 : Val) (arg6 : Val) (arg7 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val) (arg9 : Val) (m13 : Val) (arg2 : Val) (call15 : Val) (m18 : Val) (arg3 : Val) (call20 : Val) (a23 : Val) (m25 : Val) (arg8 : Val) (fmt29 : Val) (fmt31 : Val) (fmt33 : Val) (call35 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__FuncBuilder_add_fn_L439_code)) →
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
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    ((arg4 : Val) = Val.none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg6) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg7) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "names" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "append" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ((arg9 : Val) = Val.none) →
    (ConcreteMethodRead (rt11) (.str ",") "join" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg2])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt16) (.str "\n") "join" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg3])) ([]) (rt16) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt21) (arg0) "src" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "append" (m25)) →
    (ConcreteTruthy (rt21) (arg8) false) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt21) (rt30) (fmt29)) →
    (∀ sv, (call15 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call15) (.null) (rt30) (rt32) (fmt31)) →
    (∀ sv, (call20 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call20) (.null) (rt32) (rt34) (fmt33)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [.str (String.join (([Val.str "", Val.str " def ", fmt29, Val.str "(", fmt31, Val.str "):\n", fmt33] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt34) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 50) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt11 rt16 rt21 rt30 rt32 rt34 rt36 arg4 arg6 arg7 arg0 a6 m8 arg1 call10 arg9 m13 arg2 call15 m18 arg3 call20 a23 m25 arg8 fmt29 fmt31 fmt33 call35 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 htr_10 htr_11 hga_12 hgm_13 hcall_0 hp_17 hp_18 hgm_19 hcall_1 hp_23 hp_24 hgm_25 hcall_2 hp_29 hp_30 hga_31 hgm_32 htr_33 hp_34 hfm_35 hp_36 hfm_37 hp_38 hfm_39 hcall_3 hp_43
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  let rt17 := rt16
  let rt22 := rt21
  let rt24 := rt22
  let rt28 := rt24
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__FuncBuilder_add_fn_L439_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 rt12 rt16 rt17 rt21 rt22 rt24 rt28 rt30 rt32 rt34 rt36 arg4 arg6 arg7 arg0 a6 m8 .null arg1 call10 arg9 m13 .null arg2 call15 m18 .null arg3 call20 a23 m25 .null arg8 fmt29 fmt31 fmt33 call35
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_33) hp_34 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_35) hp_36 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_37) hp_38 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_39) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_43

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__dataclass_getstate_L1258_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "fields" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__dataclass_getstate_L1258_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__dataclass_setstate_L1262_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "zip" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__dataclass_setstate_L1262_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (fmt11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__init_param_L644_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "default" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MISSING" (g3)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (g3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "default_factory" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MISSING" (g7)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) (g7) then 1 else 0) ^^^ 0) != 0)) = true) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a10)) →
    (∀ sv, (a10 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a10) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (fmt11)) →
    (((.str "" : Val) == Val.null) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.str (String.join (([fmt11, Val.str ""] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt12 arg0 a2 g3 a6 g7 a10 fmt11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hlg_2 hp_3 hga_4 hlg_5 hp_6 hp_7 hga_8 hp_9 hfm_10 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__init_param_L644_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 arg0 a2 g3 a6 g7 a10 fmt11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_10) hp_11

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt9 : Rt) (rt13 : Rt) (rt15 : Rt) (rt16 : Rt) (k_0 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (fn4 : Val) (dv8 : Val) (a11 : Val) (fmt12 : Val) (arg1 : Val) (fmt14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__make_annotate_function_L529_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg3)) } = rt3) →
    (3 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt3 with heap := (rt3).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, Val.ref (rt1).heap.size, Val.ref (rt2).heap.size] : List Val).toArray) }) = .ok fn4 rt5) →
    ((setFuncAttrBody 8 (.ref (rt3).heap.size) (fn4) : RM Unit) (rt5) = .ok () rt6) →
    (4 < f.fast.size) →
    (ConcreteAttrWrite (rt6) (rt7) (fn4) "__generated_by_dataclasses__" (.bool true)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt9) (dv8) "__qualname__" (a11)) →
    (∀ sv, (a11 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (a11) (.null) (rt9) (rt13) (fmt12)) →
    (∀ sv, (arg1 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg1) (.null) (rt13) (rt15) (fmt14)) →
    (ConcreteAttrWrite (rt15) (rt16) (fn4) "__qualname__" (.str (String.join (([fmt12, Val.str ".", fmt14, Val.str ".__annotate__"] : List Val).map fun | Val.str sv => sv | _ => "")))) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (fn4) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt1 rt2 rt3 rt5 rt6 rt7 rt9 rt13 rt15 rt16 k_0 arg0 arg2 arg3 fn4 dv8 a11 fmt12 arg1 fmt14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hsa_13 hp_14 hp_15 hga_16 hp_17 hfm_18 hp_19 hfm_20 hsa_21
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py__make_annotate_function_L529_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt7 rt9 rt10 rt13 rt15 rt16 k_0 arg0 arg2 arg3 fn4 dv8 a11 fmt12 arg1 fmt14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) hp_14 hp_15 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_16) hp_17 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_18) hp_19 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (k_2 : Val) (ev1 : Val) (g3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_fields_L1465_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "getattr" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "AttributeError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 rt5 rt7 k_2 ev1 g3 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_fields_L1465_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 k_2 ev1 g3
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (k_5 : Val) (k_6 : Val) (k_9 : Val) (arg3 : Val) (arg24 : Val) (arg25 : Val) (arg26 : Val) (dv5 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_make_dataclass_L1649_code k_5 k_6 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (f.fast[24]? = some arg24) →
    (f.fast[25]? = some arg25) →
    (f.fast[26]? = some arg26) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } = rt1) →
    (3 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg24)) } = rt2) →
    (24 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg25)) } = rt3) →
    (25 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg26)) } = rt4) →
    (26 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt4) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    ((dv5 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss (rt6) (rt8) f "set" (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 12 } (ev7) (rt8))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt6 rt8 k_5 k_6 k_9 arg3 arg24 arg25 arg26 dv5 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlge_15
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dataclasses_py_make_dataclass_L1649_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt6 rt8 k_5 k_6 k_9 arg3 arg24 arg25 arg26 dv5 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_15)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (g7 : Val) (m10 : Val) (arg0 : Val) (arg2 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dbm___init___py_open_L53_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_defaultmod" (g1)) →
    ((g1 : Val) ≠ Val.none) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "n") true) →
    (5 < f.fast.size) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str "c") true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_defaultmod" (g7)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "open" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt13 k_2 g1 arg1 g7 m10 arg0 arg2 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hp_4 hct_5 hp_6 hct_7 hlg_8 hp_9 hgm_10 hcall_0 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dbm___init___py_open_L53_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt13 k_2 g1 arg1 g7 m10 .null arg0 arg2 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_5) hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt16 : Rt) (k_3 : Val) (k_5 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (a8 : Val) (callkw10 : Val) (m13 : Val) (call15 : Val) (kw9 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dbm_dumb_py__Database__create_L72_code k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "n") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_io" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "open" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_datfile" (a8)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw9 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [a8, .str "r", .str "Latin-1"])) (kw9) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (callkw10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt11) (callkw10) "close" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt11 rt16 k_3 k_5 arg1 g3 a6 arg0 a8 callkw10 m13 call15 kw9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dbm_dumb_py__Database__create_L72_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt16 k_3 k_5 arg1 g3 a6 arg0 a8 callkw10 m13 .null call15 kw9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16

private def b_53_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_5 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22o.w22o_Lib_dbm_dumb_py__Database__update_L91_code k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrWriteErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_modified" (.bool false) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_53_thm : b_53_spec := by
  intro P f rt rt2 k_3 k_5 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hsae_1
  have hw := (PyLean.Bytecode.Wave22o.w22o_Lib_dbm_dumb_py__Database__update_L91_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_5 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_setAttr_of_err P HostExt2.empty ctx _ _ _ _ _ _ hsae_1)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dbm_dumb_py__Database___getitem___L144_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dbm_dumb_py__Database___getitem___L144_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt3 : Rt) (rt5 : Rt) (k_2 : Val) (k_3 : Val) (arg0 : Val) (dv2 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dbm_dumb_py__Database_reorganize_L290_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt1) = .ok dv2 rt3) →
    ((dv2 : Val) ≠ Val.null) →
    (ConcreteAttrErr (rt3) (rt5) (dv2) "_readonly" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt1 rt3 rt5 k_2 k_3 arg0 dv2 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgae_5
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dbm_dumb_py__Database_reorganize_L290_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 k_2 k_3 arg0 dv2 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_5)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff__convert_flags_L1948_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_prefix" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff__convert_flags_L1948_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt19 : Rt) (rt20 : Rt) (g1 : Val) (a4 : Val) (res5 : Val) (g7 : Val) (a10 : Val) (res11 : Val) (g13 : Val) (a16 : Val) (res17 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff__make_prefix_L1937_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "HtmlDiff" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_default_prefix" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "from%d_") (a4) (res5)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "HtmlDiff" (g7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "_default_prefix" (a10)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "to%d_") (a10) (res11)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "HtmlDiff" (g13)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g13) "_default_prefix" (a16)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 13 (a16) (Val.int 1) (res17)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt19) (g13) "_default_prefix" (res17)) →
    (ConcreteAttrWrite ({ rt19 with heap := (rt19).heap.push (.list ([res5, res11] : List Val).toArray) }) (rt20) (arg0) "_prefix" (.ref (rt19).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt rt19 rt20 g1 a4 res5 g7 a10 res11 g13 a16 res17 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hbo_3 hp_4 hlg_5 hga_6 hbo_7 hp_8 hlg_9 hga_10 hbo_11 hsa_12 hsa_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt15 := rt14
  let rt18 := rt15
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff__make_prefix_L1937_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt18 rt19 rt20 g1 a4 res5 g7 a10 res11 g13 a16 res17 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_11) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt17 : Rt) (rt24 : Rt) (rt29 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (a8 : Val) (m10 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (callkw13 : Val) (arg7 : Val) (callkw16 : Val) (res18 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (kw12 : List String) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff_make_file_L1757_code k_1 k_2)) →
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
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_file_template" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_styles" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_legend" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "make_table" (m10)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw12 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg1, arg2, arg3, arg4, arg5, arg6])) (kw12) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (kwNames (k_2) (rt14) = .ok kw15 (rt14)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a6, a8, callkw13, arg7])) (kw15) (rt14) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    (ConcreteBinOp2 (rt17) 6 (a2) (callkw16) (res18)) →
    (ConcreteMethodRead (rt17) (res18) "encode" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [arg7, .str "xmlcharrefreplace"])) ([]) (rt17) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteMethodRead (rt24) (call23) "decode" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [arg7])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt14 rt17 rt24 rt29 k_1 k_2 arg0 a2 g3 a6 a8 m10 arg1 arg2 arg3 arg4 arg5 arg6 callkw13 arg7 callkw16 res18 m21 call23 m26 call28 kw12 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hga_8 hlg_9 hga_10 hga_11 hgm_12 hp_13 hcall_0 hp_17 hp_18 hcall_1 hp_22 hbo_23 hgm_24 hcall_2 hp_28 hgm_29 hcall_3 hp_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt19 := rt17
  let rt20 := rt19
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff_make_file_L1757_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt9 rt14 rt17 rt19 rt20 rt24 rt25 rt29 k_1 k_2 arg0 a2 g3 a6 a8 m10 .null arg1 arg2 arg3 arg4 arg5 arg6 callkw13 arg7 callkw16 res18 m21 .null call23 m26 .null call28 kw12 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_7 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff_make_table_L1995_code k_1 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_make_prefix" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 k_1 k_7 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_HtmlDiff_make_table_L1995_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_7 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (arg0 : Val) (res1 : Val) (arg1 : Val) (res3 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__format_range_context_L1183_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (Val.int 1) (res1)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (arg1) (arg0) (res3)) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res3) true) →
    (ConcreteCompare 58 (res3) (Val.int 1) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "{}") "format" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [res1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt13 arg0 res1 arg1 res3 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hp_3 hbo_4 hp_5 htr_6 hcm_7 hgm_8 hcall_0 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__format_range_context_L1183_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 rt13 arg0 res1 arg1 res3 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (res1 : Val) (arg1 : Val) (res3 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__format_range_unified_L1090_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (Val.int 1) (res1)) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 (arg1) (arg0) (res3)) →
    (3 < f.fast.size) →
    (ConcreteCompare 88 (res3) (Val.int 1) (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "{}") "format" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [res1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt11 arg0 res1 arg1 res3 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hbo_2 hp_3 hbo_4 hp_5 hcm_6 hgm_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__format_range_unified_L1090_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt11 arg0 res1 arg1 res3 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (k_1 : Val) (m2 : Val) (fn4 : Val) (g6 : Val) (arg0 : Val) (arg1 : Val) (call8 : Val) (call10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__keep_original_ws_L718_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "") "join" (m2)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn4 rt5) →
    (ConcreteGlobalRead (rt5) f "zip" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [arg0, arg1])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn4) ((withSelf (call8) [])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt9 rt11 rt13 k_1 m2 fn4 g6 arg0 arg1 call8 call10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hlg_4 hcall_0 hp_8 hcall_1 hp_12 hcall_2 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py__keep_original_ws_L718_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 k_1 m2 .null fn4 g6 arg0 arg1 call8 call10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_get_close_matches_L667_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 148 (arg2) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_difflib_py_get_close_matches_L667_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt24 : Rt) (rt36 : Rt) (rt44 : Rt) (rt52 : Rt) (rt54 : Rt) (rt56 : Rt) (rt69 : Rt) (rt80 : Rt) (rt93 : Rt) (rt98 : Rt) (rt103 : Rt) (rt105 : Rt) (k_2 : Val) (k_3 : Val) (k_4 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (g19 : Val) (a22 : Val) (call23 : Val) (a26 : Val) (a30 : Val) (g33 : Val) (call35 : Val) (g37 : Val) (a40 : Val) (a42 : Val) (call43 : Val) (g45 : Val) (g47 : Val) (g49 : Val) (call51 : Val) (call53 : Val) (call55 : Val) (res57 : Val) (g59 : Val) (a62 : Val) (a64 : Val) (a66 : Val) (callkw68 : Val) (g70 : Val) (a73 : Val) (a75 : Val) (a77 : Val) (callkw79 : Val) (g81 : Val) (a84 : Val) (a86 : Val) (a88 : Val) (m90 : Val) (call92 : Val) (a95 : Val) (callkw97 : Val) (m100 : Val) (call102 : Val) (call104 : Val) (kw67 : List String) (kw78 : List String) (kw96 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_Bytecode_dis_L1106_code k_2 k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "codeobj" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "current_offset" (a4)) →
    ((a4 : Val) = Val.none) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "StringIO" (a8)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (call9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "_get_code_array" (g19)) →
    (ConcreteAttrRead2 (rt18) (arg0) "adaptive" (a22)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [a2, a22])) ([]) (rt18) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteAttrRead2 (rt24) (arg0) "show_offsets" (a26)) →
    (ConcreteTruthy (rt24) (a26) false) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt24) (arg0) "show_positions" (a30)) →
    (ConcreteTruthy (rt24) (a30) true) →
    (ConcreteGlobalRead (rt24) f "_get_positions_width" (g33)) →
    (ConcreteExtCall2 ext (g33) ((withSelf (.null) [a2])) ([]) (rt24) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt36) f "_make_labels_map" (g37)) →
    (ConcreteAttrRead2 (rt36) (a2) "co_code" (a40)) →
    (ConcreteAttrRead2 (rt36) (arg0) "exception_entries" (a42)) →
    (ConcreteExtCall2 ext (g37) ((withSelf (.null) [a40, a42])) ([]) (rt36) (rt44) (call43)) →
    (rt44.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt44) f "len" (g45)) →
    (ConcreteGlobalRead (rt44) f "str" (g47)) →
    (ConcreteGlobalRead (rt44) f "len" (g49)) →
    (ConcreteExtCall2 ext (g49) ((withSelf (.null) [call43])) ([]) (rt44) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [call51])) ([]) (rt52) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteExtCall2 ext (g45) ((withSelf (.null) [call53])) ([]) (rt54) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteBinOp2 (rt56) 0 (Val.int 4) (call55) (res57)) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt56) f "Formatter" (g59)) →
    (ConcreteAttrRead2 (rt56) (arg0) "_line_offset" (a62)) →
    (ConcreteAttrRead2 (rt56) (arg0) "show_caches" (a64)) →
    (ConcreteAttrRead2 (rt56) (arg0) "show_positions" (a66)) →
    (kwNames (k_2) (rt56) = .ok kw67 (rt56)) →
    (ConcreteExtCall2 ext (g59) ((withSelf (.null) [call17, call35, Val.int 0, res57, a62, a64, a66])) (kw67) (rt56) (rt69) (callkw68)) →
    (rt69.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt69) f "ArgResolver" (g70)) →
    (ConcreteAttrRead2 (rt69) (a2) "co_consts" (a73)) →
    (ConcreteAttrRead2 (rt69) (a2) "co_names" (a75)) →
    (ConcreteAttrRead2 (rt69) (a2) "_varname_from_oparg" (a77)) →
    (kwNames (k_3) (rt69) = .ok kw78 (rt69)) →
    (ConcreteExtCall2 ext (g70) ((withSelf (.null) [a73, a75, a77, call43])) (kw78) (rt69) (rt80) (callkw79)) →
    (rt80.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt80) f "_disassemble_bytes" (g81)) →
    (ConcreteAttrRead2 (rt80) (arg0) "_linestarts" (a84)) →
    (ConcreteAttrRead2 (rt80) (arg0) "_line_offset" (a86)) →
    (ConcreteAttrRead2 (rt80) (arg0) "exception_entries" (a88)) →
    (ConcreteMethodRead (rt80) (a2) "co_positions" (m90)) →
    (ConcreteExtCall2 ext (m90) ((withSelf (.null) [])) ([]) (rt80) (rt93) (call92)) →
    (rt93.pendingExc = .null) →
    (ConcreteAttrRead2 (rt93) (a2) "co_code" (a95)) →
    (kwNames (k_4) (rt93) = .ok kw96 (rt93)) →
    (ConcreteExtCall2 ext (g81) ((withSelf (.null) [call23, a84, a86, .int (-1), a88, call92, a95, callkw79, callkw68])) (kw96) (rt93) (rt98) (callkw97)) →
    (rt98.pendingExc = .null) →
    (ConcreteMethodRead (rt98) (call17) "getvalue" (m100)) →
    (ConcreteExtCall2 ext (m100) ((withSelf (.null) [])) ([]) (rt98) (rt103) (call102)) →
    (rt103.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt103) (rt105) (call104)) →
    (rt105.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 113) f none rt = .ok (call102) { rt105 with pyRecursionRemaining := (rt105).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt10 rt13 rt16 rt18 rt24 rt36 rt44 rt52 rt54 rt56 rt69 rt80 rt93 rt98 rt103 rt105 k_2 k_3 k_4 arg0 a2 a4 g5 a8 call9 sm11 sself12 sm14 sself15 call17 g19 a22 call23 a26 a30 g33 call35 g37 a40 a42 call43 g45 g47 g49 call51 call53 call55 res57 g59 a62 a64 a66 callkw68 g70 a73 a75 a77 callkw79 g81 a84 a86 a88 m90 call92 a95 callkw97 m100 call102 call104 kw67 kw78 kw96 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hp_5 hlg_6 hga_7 hcall_0 hp_11 hls_12 hls_13 hcall_1 hp_17 hp_18 hlg_19 hga_20 hcall_2 hp_24 hp_25 hga_26 htr_27 hp_28 hga_29 htr_30 hlg_31 hcall_3 hp_35 hp_36 hlg_37 hga_38 hga_39 hcall_4 hp_43 hp_44 hlg_45 hlg_46 hlg_47 hcall_5 hp_51 hcall_6 hp_55 hcall_7 hp_59 hbo_60 hp_61 hlg_62 hga_63 hga_64 hga_65 hp_66 hcall_8 hp_70 hp_71 hlg_72 hga_73 hga_74 hga_75 hp_76 hcall_9 hp_80 hp_81 hlg_82 hga_83 hga_84 hga_85 hgm_86 hcall_10 hp_90 hga_91 hp_92 hcall_11 hp_96 hgm_97 hcall_12 hp_101 hcall_13 hp_105
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt20 := rt18
  let rt21 := rt20
  let rt25 := rt24
  let rt28 := rt25
  let rt29 := rt28
  let rt32 := rt29
  let rt34 := rt32
  let rt38 := rt36
  let rt39 := rt38
  let rt41 := rt39
  let rt46 := rt44
  let rt48 := rt46
  let rt50 := rt48
  let rt58 := rt56
  let rt60 := rt58
  let rt61 := rt60
  let rt63 := rt61
  let rt65 := rt63
  let rt71 := rt69
  let rt72 := rt71
  let rt74 := rt72
  let rt76 := rt74
  let rt82 := rt80
  let rt83 := rt82
  let rt85 := rt83
  let rt87 := rt85
  let rt89 := rt87
  let rt94 := rt93
  let rt99 := rt98
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_Bytecode_dis_L1106_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 rt13 rt16 rt18 rt20 rt21 rt24 rt25 rt28 rt29 rt32 rt34 rt36 rt38 rt39 rt41 rt44 rt46 rt48 rt50 rt52 rt54 rt56 rt58 rt60 rt61 rt63 rt65 rt69 rt71 rt72 rt74 rt76 rt80 rt82 rt83 rt85 rt87 rt89 rt93 rt94 rt98 rt99 rt103 rt105 k_2 k_3 k_4 arg0 a2 a4 g5 a8 call9 sm11 sself12 sm14 sself15 call17 g19 a22 call23 a26 a30 g33 call35 g37 a40 a42 call43 g45 g47 g49 call51 call53 call55 res57 g59 a62 a64 a66 callkw68 g70 a73 a75 a77 callkw79 g81 a84 a86 a88 m90 .null call92 a95 callkw97 m100 .null call102 call104 kw67 kw78 kw96
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_12) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_35 hp_36 (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_43 hp_44 (concrete_loadGlobal_of_read _ _ _ _ hlg_45) (concrete_loadGlobal_of_read _ _ _ _ hlg_46) (concrete_loadGlobal_of_read _ _ _ _ hlg_47) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_51 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_55 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_59 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_60) hp_61 (concrete_loadGlobal_of_read _ _ _ _ hlg_62) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) hp_66 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_70 hp_71 (concrete_loadGlobal_of_read _ _ _ _ hlg_72) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_73) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_75) hp_76 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_80 hp_81 (concrete_loadGlobal_of_read _ _ _ _ hlg_82) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_83) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_84) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_85) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_86) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_90 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_91) hp_92 (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_96 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_97) (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_101 (concreteExtCall2_methodParts hcall_13 _) (concreteExtCall2_isFunction hcall_13 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_13) hp_105

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt18 : Rt) (rt27 : Rt) (rt36 : Rt) (rt45 : Rt) (rt54 : Rt) (rt63 : Rt) (rt72 : Rt) (rt76 : Rt) (rt101 : Rt) (m2 : Val) (arg0 : Val) (a5 : Val) (res6 : Val) (call8 : Val) (m11 : Val) (a14 : Val) (res15 : Val) (call17 : Val) (m20 : Val) (a23 : Val) (res24 : Val) (call26 : Val) (m29 : Val) (a32 : Val) (res33 : Val) (call35 : Val) (m38 : Val) (a41 : Val) (res42 : Val) (call44 : Val) (m47 : Val) (a50 : Val) (res51 : Val) (call53 : Val) (m56 : Val) (a59 : Val) (res60 : Val) (call62 : Val) (m65 : Val) (g67 : Val) (a70 : Val) (call71 : Val) (res73 : Val) (call75 : Val) (a78 : Val) (a82 : Val) (a86 : Val) (a90 : Val) (a94 : Val) (m98 : Val) (call100 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__format_code_info_L246_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m2)) →
    (ConcreteAttrRead2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "co_name" (a5)) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) 6 (.str "Name:              %s") (a5) (res6)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [res6])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m11)) →
    (ConcreteAttrRead2 (rt9) (arg0) "co_filename" (a14)) →
    (ConcreteBinOp2 (rt9) 6 (.str "Filename:          %s") (a14) (res15)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [res15])) ([]) (rt9) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m20)) →
    (ConcreteAttrRead2 (rt18) (arg0) "co_argcount" (a23)) →
    (ConcreteBinOp2 (rt18) 6 (.str "Argument count:    %s") (a23) (res24)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [res24])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteMethodRead (rt27) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m29)) →
    (ConcreteAttrRead2 (rt27) (arg0) "co_posonlyargcount" (a32)) →
    (ConcreteBinOp2 (rt27) 6 (.str "Positional-only arguments: %s") (a32) (res33)) →
    (ConcreteExtCall2 ext (m29) ((withSelf (.null) [res33])) ([]) (rt27) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteMethodRead (rt36) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m38)) →
    (ConcreteAttrRead2 (rt36) (arg0) "co_kwonlyargcount" (a41)) →
    (ConcreteBinOp2 (rt36) 6 (.str "Kw-only arguments: %s") (a41) (res42)) →
    (ConcreteExtCall2 ext (m38) ((withSelf (.null) [res42])) ([]) (rt36) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteMethodRead (rt45) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m47)) →
    (ConcreteAttrRead2 (rt45) (arg0) "co_nlocals" (a50)) →
    (ConcreteBinOp2 (rt45) 6 (.str "Number of locals:  %s") (a50) (res51)) →
    (ConcreteExtCall2 ext (m47) ((withSelf (.null) [res51])) ([]) (rt45) (rt54) (call53)) →
    (rt54.pendingExc = .null) →
    (ConcreteMethodRead (rt54) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m56)) →
    (ConcreteAttrRead2 (rt54) (arg0) "co_stacksize" (a59)) →
    (ConcreteBinOp2 (rt54) 6 (.str "Stack size:        %s") (a59) (res60)) →
    (ConcreteExtCall2 ext (m56) ((withSelf (.null) [res60])) ([]) (rt54) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteMethodRead (rt63) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (m65)) →
    (ConcreteGlobalRead (rt63) f "pretty_flags" (g67)) →
    (ConcreteAttrRead2 (rt63) (arg0) "co_flags" (a70)) →
    (ConcreteExtCall2 ext (g67) ((withSelf (.null) [a70])) ([]) (rt63) (rt72) (call71)) →
    (rt72.pendingExc = .null) →
    (ConcreteBinOp2 (rt72) 6 (.str "Flags:             %s") (call71) (res73)) →
    (ConcreteExtCall2 ext (m65) ((withSelf (.null) [res73])) ([]) (rt72) (rt76) (call75)) →
    (rt76.pendingExc = .null) →
    (ConcreteAttrRead2 (rt76) (arg0) "co_consts" (a78)) →
    (ConcreteTruthy (rt76) (a78) false) →
    (ConcreteAttrRead2 (rt76) (arg0) "co_names" (a82)) →
    (ConcreteTruthy (rt76) (a82) false) →
    (ConcreteAttrRead2 (rt76) (arg0) "co_varnames" (a86)) →
    (ConcreteTruthy (rt76) (a86) false) →
    (ConcreteAttrRead2 (rt76) (arg0) "co_freevars" (a90)) →
    (ConcreteTruthy (rt76) (a90) false) →
    (ConcreteAttrRead2 (rt76) (arg0) "co_cellvars" (a94)) →
    (ConcreteTruthy (rt76) (a94) false) →
    (ConcreteMethodRead (rt76) (.str "\n") "join" (m98)) →
    (ConcreteExtCall2 ext (m98) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt76) (rt101) (call100)) →
    (rt101.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 95) f none rt = .ok (call100) { rt101 with pyRecursionRemaining := (rt101).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt9 rt18 rt27 rt36 rt45 rt54 rt63 rt72 rt76 rt101 m2 arg0 a5 res6 call8 m11 a14 res15 call17 m20 a23 res24 call26 m29 a32 res33 call35 m38 a41 res42 call44 m47 a50 res51 call53 m56 a59 res60 call62 m65 g67 a70 call71 res73 call75 a78 a82 a86 a90 a94 m98 call100 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hga_3 hbo_4 hcall_0 hp_8 hgm_9 hga_10 hbo_11 hcall_1 hp_15 hgm_16 hga_17 hbo_18 hcall_2 hp_22 hgm_23 hga_24 hbo_25 hcall_3 hp_29 hgm_30 hga_31 hbo_32 hcall_4 hp_36 hgm_37 hga_38 hbo_39 hcall_5 hp_43 hgm_44 hga_45 hbo_46 hcall_6 hp_50 hgm_51 hlg_52 hga_53 hcall_7 hp_57 hbo_58 hcall_8 hp_62 hga_63 htr_64 hga_65 htr_66 hga_67 htr_68 hga_69 htr_70 hga_71 htr_72 hgm_73 hcall_9 hp_77
  let rt1 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt4 := rt1
  let rt7 := rt4
  let rt10 := rt9
  let rt13 := rt10
  let rt16 := rt13
  let rt19 := rt18
  let rt22 := rt19
  let rt25 := rt22
  let rt28 := rt27
  let rt31 := rt28
  let rt34 := rt31
  let rt37 := rt36
  let rt40 := rt37
  let rt43 := rt40
  let rt46 := rt45
  let rt49 := rt46
  let rt52 := rt49
  let rt55 := rt54
  let rt58 := rt55
  let rt61 := rt58
  let rt64 := rt63
  let rt68 := rt64
  let rt69 := rt68
  let rt74 := rt72
  let rt77 := rt76
  let rt80 := rt77
  let rt81 := rt80
  let rt84 := rt81
  let rt85 := rt84
  let rt88 := rt85
  let rt89 := rt88
  let rt92 := rt89
  let rt93 := rt92
  let rt96 := rt93
  let rt97 := rt96
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__format_code_info_L246_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt7 rt9 rt10 rt13 rt16 rt18 rt19 rt22 rt25 rt27 rt28 rt31 rt34 rt36 rt37 rt40 rt43 rt45 rt46 rt49 rt52 rt54 rt55 rt58 rt61 rt63 rt64 rt68 rt69 rt72 rt74 rt76 rt77 rt80 rt81 rt84 rt85 rt88 rt89 rt92 rt93 rt96 rt97 rt101 m2 .null arg0 a5 res6 call8 m11 .null a14 res15 call17 m20 .null a23 res24 call26 m29 .null a32 res33 call35 m38 .null a41 res42 call44 m47 .null a50 res51 call53 m56 .null a59 res60 call62 m65 .null g67 a70 call71 res73 call75 a78 a82 a86 a90 a94 m98 .null call100
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_30) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_43 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_46) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_50 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_57 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_58) (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_63) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_66) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_67) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_70) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_71) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_72) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_73) (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_77

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt20 : Rt) (rt26 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g7 : Val) (call9 : Val) (a14 : Val) (g15 : Val) (g17 : Val) (call19 : Val) (g23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__get_code_object_L192_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "__func__"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    (ConcreteGlobalRead (rt4) f "hasattr" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [arg0, .str "__code__"])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrRead2 (rt10) (arg0) "__code__" (a14)) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "isinstance" (g15)) →
    (ConcreteGlobalRead (rt10) f "str" (g17)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a14, g17])) ([]) (rt10) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteTruthy (rt20) (call19) false) →
    (ConcreteGlobalRead (rt20) f "hasattr" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [a14, .str "co_code"])) ([]) (rt20) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (a14) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt4 rt10 rt20 rt26 g1 arg0 call3 g7 call9 a14 g15 g17 call19 g23 call25 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6 hlg_7 hcall_1 hp_11 htr_12 hga_13 hp_14 hlg_15 hlg_16 hcall_2 hp_20 htr_21 hlg_22 hcall_3 hp_26 htr_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt12 := rt10
  let rt13 := rt12
  let rt16 := rt13
  let rt18 := rt16
  let rt22 := rt20
  let rt24 := rt22
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__get_code_object_L192_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 g1 arg0 call3 g7 call9 a14 g15 g17 call19 g23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (g1 : Val) (g5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__get_const_value_L689_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasconst" (g1)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) (arg0) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LOAD_SMALL_INT" (g5)) →
    (ConcreteCompare 88 (arg0) (g5) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (arg1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt arg0 g1 g5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hct_3 hlg_4 hcm_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__get_const_value_L689_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt7 arg0 g1 g5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5)

private def b_68_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__make_labels_map_L862_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_68_thm : b_68_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py__make_labels_map_L862_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt8 : Rt) (rt12 : Rt) (rt18 : Rt) (rt25 : Rt) (rt33 : Rt) (rt35 : Rt) (rt37 : Rt) (rt46 : Rt) (rt57 : Rt) (rt63 : Rt) (rt68 : Rt) (rt73 : Rt) (k_1 : Val) (k_3 : Val) (k_4 : Val) (k_5 : Val) (g1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (call7 : Val) (g9 : Val) (call11 : Val) (arg6 : Val) (g15 : Val) (call17 : Val) (g19 : Val) (a22 : Val) (callkw24 : Val) (g26 : Val) (g28 : Val) (g30 : Val) (call32 : Val) (call34 : Val) (call36 : Val) (res38 : Val) (g40 : Val) (arg2 : Val) (arg5 : Val) (arg3 : Val) (callkw45 : Val) (g47 : Val) (a50 : Val) (a52 : Val) (a54 : Val) (callkw56 : Val) (g58 : Val) (g60 : Val) (arg4 : Val) (call62 : Val) (arg1 : Val) (m65 : Val) (call67 : Val) (a70 : Val) (callkw72 : Val) (kw23 : List String) (kw44 : List String) (kw55 : List String) (kw71 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_disassemble_L822_code k_1 k_3 k_4 k_5)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "findlinestarts" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "_parse_exception_table" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteTruthy (rt12) (arg6) false) →
    (ConcreteGlobalRead (rt12) f "_get_lineno_width" (g15)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [call7])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteGlobalRead (rt18) f "_make_labels_map" (g19)) →
    (ConcreteAttrRead2 (rt18) (arg0) "co_code" (a22)) →
    (kwNames (k_1) (rt18) = .ok kw23 (rt18)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [a22, call11])) (kw23) (rt18) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt25) f "len" (g26)) →
    (ConcreteGlobalRead (rt25) f "str" (g28)) →
    (ConcreteGlobalRead (rt25) f "len" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [callkw24])) ([]) (rt25) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [call32])) ([]) (rt33) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteExtCall2 ext (g26) ((withSelf (.null) [call34])) ([]) (rt35) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteBinOp2 (rt37) 0 (Val.int 4) (call36) (res38)) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt37) f "Formatter" (g40)) →
    (ConcreteTruthy (rt37) (arg5) false) →
    (kwNames (k_3) (rt37) = .ok kw44 (rt37)) →
    (ConcreteExtCall2 ext (g40) ((withSelf (.null) [arg2, call17, Val.int 0, res38, arg3, arg6])) (kw44) (rt37) (rt46) (callkw45)) →
    (rt46.pendingExc = .null) →
    (12 < f.fast.size) →
    (ConcreteGlobalRead (rt46) f "ArgResolver" (g47)) →
    (ConcreteAttrRead2 (rt46) (arg0) "co_consts" (a50)) →
    (ConcreteAttrRead2 (rt46) (arg0) "co_names" (a52)) →
    (ConcreteAttrRead2 (rt46) (arg0) "_varname_from_oparg" (a54)) →
    (kwNames (k_4) (rt46) = .ok kw55 (rt46)) →
    (ConcreteExtCall2 ext (g47) ((withSelf (.null) [a50, a52, a54, callkw24])) (kw55) (rt46) (rt57) (callkw56)) →
    (rt57.pendingExc = .null) →
    (13 < f.fast.size) →
    (ConcreteGlobalRead (rt57) f "_disassemble_bytes" (g58)) →
    (ConcreteGlobalRead (rt57) f "_get_code_array" (g60)) →
    (ConcreteExtCall2 ext (g60) ((withSelf (.null) [arg0, arg4])) ([]) (rt57) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteMethodRead (rt63) (arg0) "co_positions" (m65)) →
    (ConcreteExtCall2 ext (m65) ((withSelf (.null) [])) ([]) (rt63) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (ConcreteAttrRead2 (rt68) (arg0) "co_code" (a70)) →
    (kwNames (k_5) (rt68) = .ok kw71 (rt68)) →
    (ConcreteExtCall2 ext (g58) ((withSelf (.null) [call62, arg1, call7, call11, call67, a70, callkw56, callkw45])) (kw71) (rt68) (rt73) (callkw72)) →
    (rt73.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 76) f none rt = .ok (.none) { rt73 with pyRecursionRemaining := (rt73).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt6 rt8 rt12 rt18 rt25 rt33 rt35 rt37 rt46 rt57 rt63 rt68 rt73 k_1 k_3 k_4 k_5 g1 g3 arg0 call5 call7 g9 call11 arg6 g15 call17 g19 a22 callkw24 g26 g28 g30 call32 call34 call36 res38 g40 arg2 arg5 arg3 callkw45 g47 a50 a52 a54 callkw56 g58 g60 arg4 call62 arg1 m65 call67 a70 callkw72 kw23 kw44 kw55 kw71 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hlg_8 hcall_0 hp_12 hcall_1 hp_16 hp_17 hlg_18 hcall_2 hp_22 hp_23 htr_24 hlg_25 hcall_3 hp_29 hp_30 hlg_31 hga_32 hp_33 hcall_4 hp_37 hp_38 hlg_39 hlg_40 hlg_41 hcall_5 hp_45 hcall_6 hp_49 hcall_7 hp_53 hbo_54 hp_55 hlg_56 htr_57 hp_58 hcall_8 hp_62 hp_63 hlg_64 hga_65 hga_66 hga_67 hp_68 hcall_9 hp_72 hp_73 hlg_74 hlg_75 hcall_10 hp_79 hgm_80 hcall_11 hp_84 hga_85 hp_86 hcall_12 hp_90
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt10 := rt8
  let rt14 := rt12
  let rt16 := rt14
  let rt20 := rt18
  let rt21 := rt20
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt39 := rt37
  let rt41 := rt39
  let rt43 := rt41
  let rt48 := rt46
  let rt49 := rt48
  let rt51 := rt49
  let rt53 := rt51
  let rt59 := rt57
  let rt61 := rt59
  let rt64 := rt63
  let rt69 := rt68
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_disassemble_L822_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt46 rt48 rt49 rt51 rt53 rt57 rt59 rt61 rt63 rt64 rt68 rt69 rt73 k_1 k_3 k_4 k_5 g1 g3 arg0 call5 call7 g9 call11 arg6 g15 call17 g19 a22 callkw24 g26 g28 g30 call32 call34 call36 res38 g40 arg2 arg5 arg3 callkw45 g47 a50 a52 a54 callkw56 g58 g60 arg4 call62 arg1 m65 .null call67 a70 callkw72 kw23 kw44 kw55 kw71
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) hp_33 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concrete_loadGlobal_of_read _ _ _ _ hlg_41) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_45 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_53 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54) hp_55 (concrete_loadGlobal_of_read _ _ _ _ hlg_56) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_57) hp_58 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_62 hp_63 (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_65) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_66) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_67) hp_68 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_72 hp_73 (concrete_loadGlobal_of_read _ _ _ _ hlg_74) (concrete_loadGlobal_of_read _ _ _ _ hlg_75) (concreteExtCall2_methodParts hcall_10 _) (concreteExtCall2_isFunction hcall_10 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_10) hp_79 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_80) (concreteExtCall2_methodParts hcall_11 _) (concreteExtCall2_isFunction hcall_11 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_11) hp_84 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_85) hp_86 (concreteExtCall2_methodParts hcall_12 _) (concreteExtCall2_isFunction hcall_12 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_12) hp_90

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt12 : Rt) (rt26 : Rt) (rt29 : Rt) (rt35 : Rt) (rt40 : Rt) (rt43 : Rt) (k_1 : Val) (k_2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (call11 : Val) (arg1 : Val) (a14 : Val) (g15 : Val) (a18 : Val) (a20 : Val) (a22 : Val) (g23 : Val) (call25 : Val) (callkw28 : Val) (g30 : Val) (g32 : Val) (arg3 : Val) (call34 : Val) (m37 : Val) (call39 : Val) (callkw42 : Val) (kw27 : List String) (kw41 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_get_instructions_L659_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_code_object" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "dict" (g5)) →
    (ConcreteGlobalRead (rt4) f "findlinestarts" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [call3])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [call9])) ([]) (rt10) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt12) (call3) "co_code" (a14)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "ArgResolver" (g15)) →
    (ConcreteAttrRead2 (rt12) (call3) "co_consts" (a18)) →
    (ConcreteAttrRead2 (rt12) (call3) "co_names" (a20)) →
    (ConcreteAttrRead2 (rt12) (call3) "_varname_from_oparg" (a22)) →
    (ConcreteGlobalRead (rt12) f "_make_labels_map" (g23)) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [a14])) ([]) (rt12) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (kwNames (k_1) (rt26) = .ok kw27 (rt26)) →
    (ConcreteExtCall2 ext (g15) ((withSelf (.null) [a18, a20, a22, call25])) (kw27) (rt26) (rt29) (callkw28)) →
    (rt29.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt29) f "_get_instructions_bytes" (g30)) →
    (ConcreteGlobalRead (rt29) f "_get_code_array" (g32)) →
    (ConcreteExtCall2 ext (g32) ((withSelf (.null) [call3, arg3])) ([]) (rt29) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteMethodRead (rt35) (call3) "co_positions" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (kwNames (k_2) (rt40) = .ok kw41 (rt40)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [call34, call11, Val.int 0, call39, a14, callkw28])) (kw41) (rt40) (rt43) (callkw42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (callkw42) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt4 rt10 rt12 rt26 rt29 rt35 rt40 rt43 k_1 k_2 g1 arg0 call3 g5 g7 call9 call11 arg1 a14 g15 a18 a20 a22 g23 call25 callkw28 g30 g32 arg3 call34 m37 call39 callkw42 kw27 kw41 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hlg_9 hlg_10 hcall_1 hp_14 hcall_2 hp_18 hp_19 hp_20 hp_21 hga_22 hp_23 hlg_24 hga_25 hga_26 hga_27 hlg_28 hcall_3 hp_32 hp_33 hcall_4 hp_37 hp_38 hlg_39 hlg_40 hcall_5 hp_44 hgm_45 hcall_6 hp_49 hp_50 hcall_7 hp_54
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt13 := rt12
  let rt16 := rt13
  let rt17 := rt16
  let rt19 := rt17
  let rt21 := rt19
  let rt24 := rt21
  let rt31 := rt29
  let rt33 := rt31
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_get_instructions_L659_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt19 rt21 rt24 rt26 rt29 rt31 rt33 rt35 rt36 rt40 rt43 k_1 k_2 g1 arg0 call3 g5 g7 call9 call11 arg1 a14 g15 a18 a20 a22 g23 call25 callkw28 g30 g32 arg3 call34 m37 .null call39 callkw42 kw27 kw41
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 hp_20 hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 hp_33 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 hp_38 (concrete_loadGlobal_of_read _ _ _ _ hlg_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_49 hp_50 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_54

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt13 : Rt) (rt19 : Rt) (rt25 : Rt) (rt31 : Rt) (rt37 : Rt) (rt43 : Rt) (rt58 : Rt) (rt62 : Rt) (rt75 : Rt) (k_5 : Val) (k_18 : Val) (k_19 : Val) (k_23 : Val) (mod1 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (callkw12 : Val) (m15 : Val) (callkw18 : Val) (m21 : Val) (callkw24 : Val) (m27 : Val) (callkw30 : Val) (m33 : Val) (callkw36 : Val) (m39 : Val) (arg0 : Val) (callkw42 : Val) (a45 : Val) (g48 : Val) (a51 : Val) (a53 : Val) (m55 : Val) (call57 : Val) (g59 : Val) (call61 : Val) (g63 : Val) (a66 : Val) (a68 : Val) (a70 : Val) (a72 : Val) (callkw74 : Val) (kw11 : List String) (kw17 : List String) (kw23 : List String) (kw29 : List String) (kw35 : List String) (kw41 : List String) (kw73 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_main_L1146_code k_5 k_18 k_19 k_23)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "argparse" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "ArgumentParser" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt7) (call6) "add_argument" (m9)) →
    (kwNames (k_5) (rt7) = .ok kw11 (rt7)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [.str "-C", .str "--show-caches", .str "store_true", .str "show inline caches"])) (kw11) (rt7) (rt13) (callkw12)) →
    (rt13.pendingExc = .null) →
    (ConcreteMethodRead (rt13) (call6) "add_argument" (m15)) →
    (kwNames (k_5) (rt13) = .ok kw17 (rt13)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.str "-O", .str "--show-offsets", .str "store_true", .str "show instruction offsets"])) (kw17) (rt13) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call6) "add_argument" (m21)) →
    (kwNames (k_5) (rt19) = .ok kw23 (rt19)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [.str "-P", .str "--show-positions", .str "store_true", .str "show instruction positions"])) (kw23) (rt19) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (ConcreteMethodRead (rt25) (call6) "add_argument" (m27)) →
    (kwNames (k_5) (rt25) = .ok kw29 (rt25)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [.str "-S", .str "--specialized", .str "store_true", .str "show specialized bytecode"])) (kw29) (rt25) (rt31) (callkw30)) →
    (rt31.pendingExc = .null) →
    (ConcreteMethodRead (rt31) (call6) "add_argument" (m33)) →
    (kwNames (k_18) (rt31) = .ok kw35 (rt31)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [.str "infile", .str "?", .str "-"])) (kw35) (rt31) (rt37) (callkw36)) →
    (rt37.pendingExc = .null) →
    (ConcreteMethodRead (rt37) (call6) "parse_args" (m39)) →
    (kwNames (k_19) (rt37) = .ok kw41 (rt37)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [arg0])) (kw41) (rt37) (rt43) (callkw42)) →
    (rt43.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt43) (callkw42) "infile" (a45)) →
    (ConcreteCompare 88 (a45) (.str "-") (.bool true)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt43) f "sys" (g48)) →
    (ConcreteAttrRead2 (rt43) (g48) "stdin" (a51)) →
    (ConcreteAttrRead2 (rt43) (a51) "buffer" (a53)) →
    (ConcreteMethodRead (rt43) (a53) "read" (m55)) →
    (ConcreteExtCall2 ext (m55) ((withSelf (.null) [])) ([]) (rt43) (rt58) (call57)) →
    (rt58.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt58) f "compile" (g59)) →
    (((call57 : Val) == Val.null) = false) →
    (ConcreteExtCall2 ext (g59) ((withSelf (.null) [call57, .str "<stdin>", .str "exec"])) ([]) (rt58) (rt62) (call61)) →
    (rt62.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt62) f "dis" (g63)) →
    (ConcreteAttrRead2 (rt62) (callkw42) "show_caches" (a66)) →
    (ConcreteAttrRead2 (rt62) (callkw42) "specialized" (a68)) →
    (ConcreteAttrRead2 (rt62) (callkw42) "show_offsets" (a70)) →
    (ConcreteAttrRead2 (rt62) (callkw42) "show_positions" (a72)) →
    (kwNames (k_23) (rt62) = .ok kw73 (rt62)) →
    (ConcreteExtCall2 ext (g63) ((withSelf (.null) [call61, a66, a68, a70, a72])) (kw73) (rt62) (rt75) (callkw74)) →
    (rt75.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 94) f none rt = .ok (.none) { rt75 with pyRecursionRemaining := (rt75).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt2 rt7 rt13 rt19 rt25 rt31 rt37 rt43 rt58 rt62 rt75 k_5 k_18 k_19 k_23 mod1 m4 call6 m9 callkw12 m15 callkw18 m21 callkw24 m27 callkw30 m33 callkw36 m39 arg0 callkw42 a45 g48 a51 a53 m55 call57 g59 call61 g63 a66 a68 a70 a72 callkw74 kw11 kw17 kw23 kw29 kw35 kw41 kw73 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hgm_9 hp_10 hcall_1 hp_14 hgm_15 hp_16 hcall_2 hp_20 hgm_21 hp_22 hcall_3 hp_26 hgm_27 hp_28 hcall_4 hp_32 hgm_33 hp_34 hcall_5 hp_38 hgm_39 hp_40 hcall_6 hp_44 hp_45 hga_46 hcm_47 hp_48 hlg_49 hga_50 hga_51 hgm_52 hcall_7 hp_56 hp_57 hlg_58 hp_59 hcall_8 hp_63 hp_64 hlg_65 hga_66 hga_67 hga_68 hga_69 hp_70 hcall_9 hp_74
  let rt3 := rt2
  let rt8 := rt7
  let rt14 := rt13
  let rt20 := rt19
  let rt26 := rt25
  let rt32 := rt31
  let rt38 := rt37
  let rt44 := rt43
  let rt46 := rt44
  let rt49 := rt46
  let rt50 := rt49
  let rt52 := rt50
  let rt54 := rt52
  let rt60 := rt58
  let rt64 := rt62
  let rt65 := rt64
  let rt67 := rt65
  let rt69 := rt67
  let rt71 := rt69
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_dis_py_main_L1146_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt8 rt13 rt14 rt19 rt20 rt25 rt26 rt31 rt32 rt37 rt38 rt43 rt44 rt46 rt49 rt50 rt52 rt54 rt58 rt60 rt62 rt64 rt65 rt67 rt69 rt71 rt75 k_5 k_18 k_19 k_23 mod1 m4 .null call6 m9 .null callkw12 m15 .null callkw18 m21 .null callkw24 m27 .null callkw30 m33 .null callkw36 m39 .null arg0 callkw42 a45 g48 a51 a53 m55 .null call57 g59 call61 g63 a66 a68 a70 a72 callkw74 kw11 kw17 kw23 kw29 kw35 kw41 kw73
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_27) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 hp_45 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_46) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_47) hp_48 (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_51) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_52) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_56 hp_57 (concrete_loadGlobal_of_read _ _ _ _ hlg_58) hp_59 (concreteExtCall2_methodParts hcall_8 _) (concreteExtCall2_isFunction hcall_8 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_8) hp_63 hp_64 (concrete_loadGlobal_of_read _ _ _ _ hlg_65) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_66) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_67) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_68) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_69) hp_70 (concreteExtCall2_methodParts hcall_9 _) (concreteExtCall2_isFunction hcall_9 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_9) hp_74

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (rt25 : Rt) (rt31 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (res9 : Val) (g13 : Val) (call15 : Val) (g19 : Val) (a22 : Val) (callkw24 : Val) (m27 : Val) (callkw30 : Val) (a33 : Val) (a35 : Val) (kw23 : List String) (kw29 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestCase_runTest_L2392_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dt_test" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_dt_optionflags" (a4)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_test_result" (a6)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "REPORTING_FLAGS" (g7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 (a4) (g7) (res9)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res9) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [a6, .str "failfast", .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteGlobalRead (rt16) f "_DocTestCaseRunner" (g19)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_dt_checker" (a22)) →
    (kwNames (k_1) (rt16) = .ok kw23 (rt16)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [a4, a22, .bool false, arg0, a6])) (kw23) (rt16) (rt25) (callkw24)) →
    (rt25.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt25) (callkw24) "run" (m27)) →
    (kwNames (k_2) (rt25) = .ok kw29 (rt25)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [a2, .bool false])) (kw29) (rt25) (rt31) (callkw30)) →
    (rt31.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 (rt31) (callkw30) "skipped" (a33)) →
    (ConcreteAttrRead2 (rt31) (callkw30) "attempted" (a35)) →
    (ConcreteCompare 88 (a33) (a35) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt16 rt25 rt31 k_1 k_2 arg0 a2 a4 a6 g7 res9 g13 call15 g19 a22 callkw24 m27 callkw30 a33 a35 kw23 kw29 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hga_5 hp_6 hlg_7 hbo_8 htr_9 hlg_10 hcall_0 hp_14 htr_15 hlg_16 hga_17 hp_18 hcall_1 hp_22 hp_23 hgm_24 hp_25 hcall_2 hp_29 hp_30 hga_31 hga_32 hcm_33
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt21 := rt20
  let rt26 := rt25
  let rt32 := rt31
  let rt34 := rt32
  let rt36 := rt34
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestCase_runTest_L2392_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt25 rt26 rt31 rt32 rt34 rt36 k_1 k_2 arg0 a2 a4 a6 g7 res9 g13 call15 g19 a22 callkw24 m27 .null callkw30 a33 a35 kw23 kw29
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) hp_25 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 hp_30 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33)

private def b_73_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser__min_indent_L801_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_INDENT_RE" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_73_thm : b_73_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser__min_indent_L801_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_74_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser__parse_example_L717_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_74_thm : b_74_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22p.w22p_Lib_doctest_py_DocTestParser__parse_example_L717_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard186_bridge_count : Nat := 75
def shard186_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard186_bridge_thm : shard186_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-186"
    pyFile := "Lib/configparser.py"
    pyFns := ["libBridgesExt_shard_186"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (51 ok, 24 err; 30 pure, 45 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt186.lean"
    status := .proven
    prop := ``shard186_bridge_spec
    thm := some ``shard186_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt186
