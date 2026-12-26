import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22ag
import PyLean.Bytecode.Wave22ah
import PyLean.Bytecode.Wave22ai

/-!
PyLean.Tier2.LibBridgesExt161 — Auto-generated ConcreteBridgeExt2 Shards (Shard 161, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt161

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork__get_networks_key_L911_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "network_address" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "netmask" (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, a4, a6] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([a2, a4, a6] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P f rt arg0 a2 a4 a6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork__get_networks_key_L911_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg0 a2 a4 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (cmp12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork__is_subnet_of_L1028_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "version" (a4)) →
    (ConcreteCompare 119 (a2) (a4) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "network_address" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "network_address" (a10)) →
    (ConcreteCompare 42 (a8) (a10) (cmp12)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (cmp12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 18) f none rt = .ok (cmp12) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P f rt arg0 a2 arg1 a4 a8 a10 cmp12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hcm_4 hga_5 hga_6 hcm_7 htr_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork__is_subnet_of_L1028_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt9 rt11 rt14 arg0 a2 arg1 a4 a8 a10 cmp12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_8)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a4 : Val) (a8 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork_compare_networks_L863_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "version" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "version" (a4)) →
    (ConcreteCompare 119 (a2) (a4) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "network_address" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "network_address" (a10)) →
    (ConcreteCompare 18 (a8) (a10) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (.int (-1)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P f rt arg0 a2 arg1 a4 a8 a10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hcm_4 hga_5 hga_6 hcm_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork_compare_networks_L863_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 rt7 rt9 rt11 arg0 a2 arg1 a4 a8 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork_is_link_local_L1060_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "network_address" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "is_link_local" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseNetwork_is_link_local_L1060_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt6 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt11 : Rt) (rt24 : Rt) (rt26 : Rt) (arg1 : Val) (m4 : Val) (call6 : Val) (g8 : Val) (call10 : Val) (g14 : Val) (m17 : Val) (g19 : Val) (arg0 : Val) (a22 : Val) (call23 : Val) (call25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseV4__ip_int_from_string_L1180_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) true) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "len" (g8)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [call6])) ([]) (rt7) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteCompare 119 (call10) (Val.int 4) (.bool false)) →
    (ConcreteGlobalRead (rt11) f "int" (g14)) →
    (ConcreteMethodRead (rt11) (g14) "from_bytes" (m17)) →
    (ConcreteGlobalRead (rt11) f "map" (g19)) →
    (ConcreteAttrRead2 (rt11) (arg0) "_parse_octet" (a22)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [a22, call6])) ([]) (rt11) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call23, .str "big"])) ([]) (rt24) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt7 rt11 rt24 rt26 arg1 m4 call6 g8 call10 g14 m17 g19 arg0 a22 call23 call25 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hgm_3 hcall_0 hp_7 hp_8 hlg_9 hcall_1 hp_13 hcm_14 hlg_15 hgm_16 hlg_17 hga_18 hcall_2 hp_22 hcall_3 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt9 := rt7
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt20 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseV4__ip_int_from_string_L1180_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt11 rt12 rt15 rt16 rt20 rt21 rt24 rt26 arg1 m4 .null call6 g8 call10 g14 m17 .null g19 arg0 a22 call23 call25
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseV6__string_from_ip_int_L1836_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "int" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__BaseV6__string_from_ip_int_L1836_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py___getattr___L2425_code k_1 k_2 k_6)) →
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
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py___getattr___L2425_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt13 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__split_optional_netmask_L153_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (call3) "split" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "/"])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [call8])) ([]) (rt9) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteCompare 148 (call12) (Val.int 2) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call8) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt4 rt9 rt13 g1 arg0 call3 m6 call8 g10 call12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10 hp_11 hlg_12 hcall_2 hp_16 hcm_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt11 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_ipaddress_py__split_optional_netmask_L153_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt14 g1 arg0 call3 m6 .null call8 g10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_16 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_17)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_json___init___py___getattr___L389_code k_1 k_2 k_6)) →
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
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "2.0.9") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_json___init___py___getattr___L389_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py__getline_from_code_L47_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_getlines_from_code" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 1) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.str "") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 g1 arg0 call3 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hcm_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py__getline_from_code_L47_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 call3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py__register_code_L327_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py__register_code_L327_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (arg2 : Val) (call3 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py_getline_L22_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getlines" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteCompare 58 (Val.int 1) (arg1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.str "") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt4 g1 arg0 arg2 call3 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hcm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ag.w22ag_Lib_linecache_py_getline_L22_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg0 arg2 call3 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_9)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (res3 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__append_modifier_L375_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "euro") (.bool false)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (arg0) (.str "@") (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (arg1) (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (res5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt arg1 arg0 res3 res5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hbo_3 hbo_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__append_modifier_L375_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 arg1 arg0 res3 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (ev1 : Val) (g3 : Val) (g5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__getdefaultlocale_L565_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (∀ (fr : Frame), ConcreteExtImportNameErr ext fr "_locale" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "ImportError" (g3)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) f "AttributeError" (g5)) →
    (checkExceptTypeValid (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) ({ setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) with heap := (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok () rt7) →
    (givenMatches (ev1) 8 (.ref (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))).heap.size) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt2 rt7 rt9 ev1 g3 g5 h0 hc hip hst hown hrec hexc hime_0 hlg_1 hlg_2 hp_3 hp_4
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__getdefaultlocale_L565_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt9 ev1 g3 g5
  exact hw h0 hc hip hst hown hrec hexc (fun ctx fr => concreteOMExt2_importName_of_err P ext ctx (hime_0 fr)) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4

private def b_14_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__localize_L191_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str ".") false) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (Val.int 0) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 16) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P f rt k_1 arg0 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hp_3 htr_4 htr_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__localize_L191_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 k_1 arg0 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_5)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_6 : Val) (k_10 : Val) (k_11 : Val) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__parse_localename_L471_code k_6 k_10 k_11)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "normalize" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt4) (call3) (.str "@") false) →
    (2 < f.fast.size) →
    (ConcreteContains (rt4) (call3) (.str ".") false) →
    (ConcreteCompare 88 (call3) (.str "C") (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (k_10) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt4 k_6 k_10 k_11 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hct_7 hp_8 hct_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__parse_localename_L471_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 k_6 k_10 k_11 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) hp_8 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt6 : Rt) (rt8 : Rt) (k_1 : Val) (mp1 : Val) (fn4 : Val) (ev7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__print_locale_L1946_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([mp1] : List Val).toArray) }) = .ok fn4 rt5) →
    ((setFuncAttrBody 1 (.ref (rt2).heap.size) (fn4) : RM Unit) (rt5) = .ok () rt6) →
    (1 < f.fast.size) →
    (ConcreteExtCall2Err ext (fn4) ((withSelf (.null) [])) ([]) (rt6) (rt8) (ev7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 12 } (ev7) (rt8))
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt2 rt5 rt6 rt8 k_1 mp1 fn4 ev7 h0 hc hip hst hown hrec hexc hp_0 hp_2 hp_3 hp_4 hp_5 hcall_0
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__print_locale_L1946_wp.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt6 rt8 k_1 mp1 fn4 ev7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 hp_3 hp_4 hp_5 (concreteExtCall2Err_methodParts hcall_0 _) (concreteExtCall2Err_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_err P ext ctx hcall_0)

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt22 : Rt) (rt24 : Rt) (rt29 : Rt) (arg0 : Val) (g3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val) (g9 : Val) (a12 : Val) (a14 : Val) (m16 : Val) (m19 : Val) (call21 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (g30 : Val) (g34 : Val) (res36 : Val) (res38 : Val) (res40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__replace_encoding_L352_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str ".") false) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "encodings" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "normalize_encoding" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "encodings" (g9)) →
    (ConcreteAttrRead2 (rt8) (g9) "aliases" (a12)) →
    (ConcreteAttrRead2 (rt8) (a12) "aliases" (a14)) →
    (ConcreteMethodRead (rt8) (a14) "get" (m16)) →
    (ConcreteMethodRead (rt8) (call7) "lower" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt8) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [call21, call7])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt24) (call23) "lower" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt29) f "locale_encoding_alias" (g30)) →
    (ConcreteContains (rt29) (g30) (call28) true) →
    (ConcreteGlobalRead (rt29) f "locale_encoding_alias" (g34)) →
    (ConcreteBinOp2 (rt29) 26 (g34) (call28) (res36)) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt29) 0 (arg0) (.str ".") (res38)) →
    (ConcreteBinOp2 (rt29) 0 (res38) (res36) (res40)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (res40) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt8 rt22 rt24 rt29 arg0 g3 a6 arg1 call7 g9 a12 a14 m16 m19 call21 call23 m26 call28 g30 g34 res36 res38 res40 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hga_13 hgm_14 hgm_15 hcall_1 hp_19 hcall_2 hp_23 hp_24 hp_25 hgm_26 hcall_3 hp_30 hp_31 hlg_32 hct_33 hlg_34 hbo_35 hp_36 hbo_37 hbo_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  let rt15 := rt13
  let rt18 := rt15
  let rt25 := rt24
  let rt31 := rt29
  let rt33 := rt31
  let rt35 := rt33
  let rt37 := rt35
  let rt39 := rt37
  let rt41 := rt39
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__replace_encoding_L352_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt13 rt15 rt18 rt22 rt24 rt25 rt29 rt31 rt33 rt35 rt37 rt39 rt41 arg0 g3 a6 arg1 call7 g9 a12 a14 m16 .null m19 .null call21 call23 m26 .null call28 g30 g34 res36 res38 res40
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_30 hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) hp_36 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_37) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_38)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (arg1 : Val) (g3 : Val) (arg0 : Val) (call5 : Val) (res7 : Val) (res11 : Val) (sl13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__strip_padding_L168_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteBinOp2 (rt6) 10 (call5) (Val.int 1) (res7)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg1) false) →
    (ConcreteBinOp2 (rt6) 0 (res7) (Val.int 1) (res11)) →
    (ConcreteGetItem ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 0) (res11) .none) }) (arg0) (.ref (rt6).heap.size) (sl13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (sl13) { { rt6 with heap := (rt6).heap.push (.slice (Val.int 0) (res11) .none) } with pyRecursionRemaining := ({ rt6 with heap := (rt6).heap.push (.slice (Val.int 0) (res11) .none) }).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt6 arg1 g3 arg0 call5 res7 res11 sl13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hlg_4 hcall_0 hp_8 hbo_9 hp_10 htr_11 hbo_12 hgi_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := { rt12 with heap := (rt12).heap.push (.slice (Val.int 0) (res11) .none) }
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__strip_padding_L168_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 arg1 g3 arg0 call5 res7 res11 sl13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_13)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (rt16 : Rt) (rt18 : Rt) (rt22 : Rt) (rt28 : Rt) (rt30 : Rt) (g1 : Val) (g3 : Val) (call5 : Val) (g7 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (call17 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (g25 : Val) (call27 : Val) (call29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__test_L334_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "setlocale" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "LC_ALL" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [g3, .str ""])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "format_string" (g7)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [.str "%d", .int (123456789), Val.int 1])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "print" (g11)) →
    (ConcreteGlobalRead (rt10) f "atoi" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call9])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call9, .str "is", call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteGlobalRead (rt18) f "str" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [.float (UInt64.ofNat 4614253070214989087)])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "print" (g23)) →
    (ConcreteGlobalRead (rt22) f "atof" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [call21])) ([]) (rt22) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (ConcreteExtCall2 ext (g23) ((withSelf (.null) [call21, .str "is", call27])) ([]) (rt28) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt6 rt10 rt16 rt18 rt22 rt28 rt30 g1 g3 call5 g7 call9 g11 g13 call15 call17 g19 call21 g23 g25 call27 call29 h0 hc hip hst hown hrec hexc hlg_0 hlg_1 hcall_0 hp_5 hlg_6 hcall_1 hp_10 hp_11 hlg_12 hlg_13 hcall_2 hp_17 hcall_3 hp_21 hlg_22 hcall_4 hp_26 hp_27 hlg_28 hlg_29 hcall_5 hp_33 hcall_6 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt12
  let rt20 := rt18
  let rt24 := rt22
  let rt26 := rt24
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py__test_L334_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 g1 g3 call5 g7 call9 g11 g13 call15 call17 g19 call21 g23 g25 call27 call29
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_33 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_37

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt23 : Rt) (rt52 : Rt) (rt57 : Rt) (k_6 : Val) (g1 : Val) (call3 : Val) (arg3 : Val) (res7 : Val) (g11 : Val) (g13 : Val) (arg0 : Val) (call15 : Val) (fmt17 : Val) (fmt19 : Val) (arg2 : Val) (callkw22 : Val) (res24 : Val) (res26 : Val) (arg1 : Val) (cmp31 : Val) (res34 : Val) (cmp37 : Val) (res40 : Val) (res44 : Val) (res46 : Val) (m49 : Val) (call51 : Val) (m54 : Val) (call56 : Val) (kw21 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_currency_L255_code k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "localeconv" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt4) (arg3) false) →
    (ConcreteBinOp2 (rt4) 26 (call3) (.str "frac_digits") (res7)) →
    (5 < f.fast.size) →
    (ConcreteCompare 88 (res7) (Val.int 127) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "_localize" (g11)) →
    (ConcreteGlobalRead (rt4) f "abs" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg0])) ([]) (rt4) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (∀ sv, (res7 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (res7) (.null) (rt16) (rt18) (fmt17)) →
    (ConcreteExtFormat ext (call15) (.str (String.join (([Val.str ".", fmt17, Val.str "f"] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt18) (rt20) (fmt19)) →
    (kwNames (k_6) (rt20) = .ok kw21 (rt20)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [fmt19, arg2, .bool true])) (kw21) (rt20) (rt23) (callkw22)) →
    (rt23.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt23) 0 (.str "<") (callkw22) (res24)) →
    (ConcreteBinOp2 (rt23) 0 (res24) (.str ">") (res26)) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt23) (arg1) false) →
    (ConcreteCompare 2 (arg0) (Val.int 0) (cmp31)) →
    (ConcreteTruthy (rt23) (cmp31) false) →
    (ConcreteBinOp2 (rt23) 26 (call3) (.str "p_sign_posn") (res34)) →
    (10 < f.fast.size) →
    (ConcreteCompare 2 (arg0) (Val.int 0) (cmp37)) →
    (ConcreteTruthy (rt23) (cmp37) false) →
    (ConcreteBinOp2 (rt23) 26 (call3) (.str "positive_sign") (res40)) →
    (11 < f.fast.size) →
    (ConcreteCompare 88 (res34) (Val.int 0) (.bool true)) →
    (ConcreteBinOp2 (rt23) 0 (.str "(") (res26) (res44)) →
    (ConcreteBinOp2 (rt23) 0 (res44) (.str ")") (res46)) →
    (6 < f.fast.size) →
    (ConcreteMethodRead (rt23) (res46) "replace" (m49)) →
    (ConcreteExtCall2 ext (m49) ((withSelf (.null) [.str "<", .str ""])) ([]) (rt23) (rt52) (call51)) →
    (rt52.pendingExc = .null) →
    (ConcreteMethodRead (rt52) (call51) "replace" (m54)) →
    (ConcreteExtCall2 ext (m54) ((withSelf (.null) [.str ">", .str ""])) ([]) (rt52) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 82) f none rt = .ok (call56) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt4 rt16 rt18 rt20 rt23 rt52 rt57 k_6 g1 call3 arg3 res7 g11 g13 arg0 call15 fmt17 fmt19 arg2 callkw22 res24 res26 arg1 cmp31 res34 cmp37 res40 res44 res46 m49 call51 m54 call56 kw21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 htr_10 hbo_11 hp_12 hcm_13 hlg_14 hlg_15 hcall_1 hp_19 hp_20 hfm_21 hfm_22 hp_23 hcall_2 hp_27 hp_28 hbo_29 hbo_30 hp_31 htr_32 hcm_33 htr_34 hbo_35 hp_36 hcm_37 htr_38 hbo_39 hp_40 hcm_41 hbo_42 hbo_43 hp_44 hgm_45 hcall_3 hp_49 hgm_50 hcall_4 hp_54
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  let rt14 := rt12
  let rt25 := rt23
  let rt27 := rt25
  let rt29 := rt27
  let rt30 := rt29
  let rt33 := rt30
  let rt35 := rt33
  let rt36 := rt35
  let rt39 := rt36
  let rt41 := rt39
  let rt42 := rt41
  let rt45 := rt42
  let rt47 := rt45
  let rt48 := rt47
  let rt53 := rt52
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_currency_L255_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt23 rt25 rt27 rt29 rt30 rt33 rt35 rt36 rt39 rt41 rt42 rt45 rt47 rt48 rt52 rt53 rt57 k_6 g1 call3 arg3 res7 g11 g13 arg0 call15 fmt17 fmt19 arg2 callkw22 res24 res26 arg1 cmp31 res34 cmp37 res40 res44 res46 m49 .null call51 m54 .null call56 kw21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_21) (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_22) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 hp_28 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_29) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_30) hp_31 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_32) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_33) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_35) hp_36 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_37) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) hp_40 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_41) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_49 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_50) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_54

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (call3 : Val) (res5 : Val) (res9 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_delocalize_L306_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "localeconv" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteBinOp2 (rt4) 26 (call3) (.str "thousands_sep") (res5)) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt4) (res5) false) →
    (ConcreteBinOp2 (rt4) 26 (call3) (.str "decimal_point") (res9)) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt4) (res9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 g1 call3 res5 res9 arg0 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hbo_7 hp_8 htr_9 hbo_10 hp_11 htr_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_delocalize_L306_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 call3 res5 res9 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_format_string_L211_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_percent_re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_format_string_L211_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_getlocale_L591_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_setlocale" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "LC_ALL" (g5)) →
    (ConcreteCompare 88 (arg0) (g5) (.bool false)) →
    (ConcreteGlobalRead (rt4) f "_parse_localename" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [call3])) ([]) (rt4) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt4 rt12 g1 arg0 call3 g5 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hlg_7 hcm_8 hlg_9 hcall_1 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_getlocale_L591_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 g1 arg0 call3 g5 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt22 : Rt) (k_4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_normalize_L388_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lower" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteContains (rt5) (call4) (.str ":") false) →
    (ConcreteContains (rt5) (call4) (.str "@") false) →
    (2 < f.fast.size) →
    (ConcreteContains (rt5) (call4) (.str ".") false) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt5) (.str "") false) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt5) (.str "") false) →
    (ConcreteGlobalRead (rt5) f "locale_alias" (g16)) →
    (ConcreteMethodRead (rt5) (g16) "get" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [call4, .none])) ([]) (rt5) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    ((call21 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 44) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt5 rt22 k_4 arg0 m2 call4 g16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hct_7 hct_8 hp_9 hct_10 hp_11 hp_12 hp_13 htr_14 hp_15 htr_16 hlg_17 hgm_18 hcall_1 hp_22 hp_23 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_locale_py_normalize_L388_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt18 rt22 k_4 arg0 m2 .null call4 g16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_7) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_8) hp_9 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_10) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14) hp_15 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 hp_23 hp_24

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_BufferingFormatter_format_L762_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteCompare 148 (call3) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (.str "") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt4 g1 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hcm_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_BufferingFormatter_format_L762_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 g1 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7)

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Filter_filter_L803_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "nlen" (a2)) →
    (ConcreteCompare 88 (a2) (Val.int 0) (.bool true)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hcm_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Filter_filter_L803_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt19 : Rt) (rt24 : Rt) (rt29 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (arg1 : Val) (res7 : Val) (g9 : Val) (a12 : Val) (res13 : Val) (res15 : Val) (callkw18 : Val) (m21 : Val) (call23 : Val) (m26 : Val) (call28 : Val) (sl30 : Val) (kw17 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Formatter_formatException_L658_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "StringIO" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteBinOp2 (rt6) 26 (arg1) (Val.int 2) (res7)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "traceback" (g9)) →
    (ConcreteAttrRead2 (rt6) (g9) "print_exception" (a12)) →
    (ConcreteBinOp2 (rt6) 26 (arg1) (Val.int 0) (res13)) →
    (ConcreteBinOp2 (rt6) 26 (arg1) (Val.int 1) (res15)) →
    (kwNames (k_1) (rt6) = .ok kw17 (rt6)) →
    (ConcreteExtCall2 ext (a12) ((withSelf (.null) [res13, res15, res7, .none, call5])) (kw17) (rt6) (rt19) (callkw18)) →
    (rt19.pendingExc = .null) →
    (ConcreteMethodRead (rt19) (call5) "getvalue" (m21)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [])) ([]) (rt19) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt24) (call5) "close" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt24) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (ConcreteGetItem ({ rt29 with heap := (rt29).heap.push (.slice (.int (-1)) (.none) .none) }) (call23) (.ref (rt29).heap.size) (sl30)) →
    (ConcreteCompare 88 (sl30) (.str "\n") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 43) f none rt = .ok (call23) { { rt29 with heap := (rt29).heap.push (.slice (.int (-1)) (.none) .none) } with pyRecursionRemaining := ({ rt29 with heap := (rt29).heap.push (.slice (.int (-1)) (.none) .none) }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt6 rt19 rt24 rt29 k_1 g1 a4 call5 arg1 res7 g9 a12 res13 res15 callkw18 m21 call23 m26 call28 sl30 kw17 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hbo_8 hp_9 hlg_10 hga_11 hbo_12 hbo_13 hp_14 hcall_1 hp_18 hgm_19 hcall_2 hp_23 hp_24 hgm_25 hcall_3 hp_29 hgi_30 hcm_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  let rt20 := rt19
  let rt25 := rt24
  let rt31 := { rt29 with heap := (rt29).heap.push (.slice (.int (-1)) (.none) .none) }
  let rt32 := rt31
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Formatter_formatException_L658_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt14 rt16 rt19 rt20 rt24 rt25 rt29 rt31 rt32 k_1 g1 a4 call5 arg1 res7 g9 a12 res13 res15 callkw18 m21 .null call23 m26 .null call28 sl30 kw17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_30) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_31)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_2 : Val) (k_4 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Handler_handleError_L1063_code k_2 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "raiseExceptions" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt k_2 k_4 g1 h0 hc hip hst hown hrec hexc hlg_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Handler_handleError_L1063_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_2 k_4 g1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_1)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt11 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt27 : Rt) (rt28 : Rt) (rt39 : Rt) (rt42 : Rt) (rt43 : Rt) (rt44 : Rt) (rt45 : Rt) (rt46 : Rt) (rt47 : Rt) (rt50 : Rt) (rt57 : Rt) (rt68 : Rt) (rt73 : Rt) (rt74 : Rt) (rt79 : Rt) (rt84 : Rt) (rt85 : Rt) (g1 : Val) (a4 : Val) (call5 : Val) (arg1 : Val) (arg0 : Val) (arg5 : Val) (arg6 : Val) (g12 : Val) (arg2 : Val) (call14 : Val) (arg3 : Val) (g19 : Val) (a22 : Val) (m24 : Val) (call26 : Val) (g29 : Val) (a32 : Val) (m34 : Val) (a37 : Val) (call38 : Val) (res40 : Val) (arg7 : Val) (arg9 : Val) (arg4 : Val) (arg8 : Val) (res48 : Val) (res51 : Val) (res53 : Val) (res55 : Val) (a59 : Val) (g62 : Val) (res64 : Val) (res66 : Val) (g69 : Val) (g75 : Val) (g80 : Val) (g86 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_LogRecord___init___L295_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "time_ns" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "name" (arg1)) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "msg" (arg5)) →
    (ConcreteTruthy (rt8) (arg6) false) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "args" (arg6)) →
    (ConcreteGlobalRead (rt11) f "getLevelName" (g12)) →
    (ConcreteExtCall2 ext (g12) ((withSelf (.null) [arg2])) ([]) (rt11) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrWrite (rt15) (rt16) (arg0) "levelname" (call14)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "levelno" (arg2)) →
    (ConcreteAttrWrite (rt17) (rt18) (arg0) "pathname" (arg3)) →
    (ConcreteGlobalRead (rt18) f "os" (g19)) →
    (ConcreteAttrRead2 (rt18) (g19) "path" (a22)) →
    (ConcreteMethodRead (rt18) (a22) "basename" (m24)) →
    (ConcreteExtCall2 ext (m24) ((withSelf (.null) [arg3])) ([]) (rt18) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteAttrWrite (rt27) (rt28) (arg0) "filename" (call26)) →
    (ConcreteGlobalRead (rt28) f "os" (g29)) →
    (ConcreteAttrRead2 (rt28) (g29) "path" (a32)) →
    (ConcreteMethodRead (rt28) (a32) "splitext" (m34)) →
    (ConcreteAttrRead2 (rt28) (arg0) "filename" (a37)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [a37])) ([]) (rt28) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteBinOp2 (rt39) 26 (call38) (Val.int 0) (res40)) →
    (ConcreteAttrWrite (rt39) (rt42) (arg0) "module" (res40)) →
    (ConcreteAttrWrite (rt42) (rt43) (arg0) "exc_info" (arg7)) →
    (ConcreteAttrWrite (rt43) (rt44) (arg0) "exc_text" (.none)) →
    (ConcreteAttrWrite (rt44) (rt45) (arg0) "stack_info" (arg9)) →
    (ConcreteAttrWrite (rt45) (rt46) (arg0) "lineno" (arg4)) →
    (ConcreteAttrWrite (rt46) (rt47) (arg0) "funcName" (arg8)) →
    (ConcreteBinOp2 (rt47) 11 (call5) (.float (UInt64.ofNat 4741671816366391296)) (res48)) →
    (ConcreteAttrWrite (rt47) (rt50) (arg0) "created" (res48)) →
    (ConcreteBinOp2 (rt50) 6 (call5) (.int (1000000000)) (res51)) →
    (ConcreteBinOp2 (rt50) 2 (res51) (.int (1000000)) (res53)) →
    (ConcreteBinOp2 (rt50) 0 (res53) (.float (UInt64.ofNat 0)) (res55)) →
    (ConcreteAttrWrite (rt50) (rt57) (arg0) "msecs" (res55)) →
    (ConcreteAttrRead2 (rt57) (arg0) "msecs" (a59)) →
    (ConcreteCompare 88 (a59) (.float (UInt64.ofNat 4651998512748167168)) (.bool false)) →
    (ConcreteGlobalRead (rt57) f "_startTime" (g62)) →
    (ConcreteBinOp2 (rt57) 10 (call5) (g62) (res64)) →
    (ConcreteBinOp2 (rt57) 11 (res64) (.float (UInt64.ofNat 4696837146684686336)) (res66)) →
    (ConcreteAttrWrite (rt57) (rt68) (arg0) "relativeCreated" (res66)) →
    (ConcreteGlobalRead (rt68) f "logThreads" (g69)) →
    (ConcreteTruthy (rt68) (g69) false) →
    (ConcreteAttrWrite (rt68) (rt73) (arg0) "thread" (.none)) →
    (ConcreteAttrWrite (rt73) (rt74) (arg0) "threadName" (.none)) →
    (ConcreteGlobalRead (rt74) f "logMultiprocessing" (g75)) →
    (ConcreteTruthy (rt74) (g75) false) →
    (ConcreteAttrWrite (rt74) (rt79) (arg0) "processName" (.none)) →
    (ConcreteGlobalRead (rt79) f "logProcesses" (g80)) →
    (ConcreteTruthy (rt79) (g80) false) →
    (ConcreteAttrWrite (rt79) (rt84) (arg0) "process" (.none)) →
    (ConcreteAttrWrite (rt84) (rt85) (arg0) "taskName" (.none)) →
    (ConcreteGlobalRead (rt85) f "logAsyncioTasks" (g86)) →
    (ConcreteTruthy (rt85) (g86) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 110) f none rt = .ok (.none) { rt85 with pyRecursionRemaining := (rt85).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt6 rt7 rt8 rt11 rt15 rt16 rt17 rt18 rt27 rt28 rt39 rt42 rt43 rt44 rt45 rt46 rt47 rt50 rt57 rt68 rt73 rt74 rt79 rt84 rt85 g1 a4 call5 arg1 arg0 arg5 arg6 g12 arg2 call14 arg3 g19 a22 m24 call26 g29 a32 m34 a37 call38 res40 arg7 arg9 arg4 arg8 res48 res51 res53 res55 a59 g62 res64 res66 g69 g75 g80 g86 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hga_11 hcall_0 hp_15 hp_16 hsa_17 hsa_18 htr_19 hsa_20 hlg_21 hcall_1 hp_25 hsa_26 hsa_27 hsa_28 hlg_29 hga_30 hgm_31 hcall_2 hp_35 hsa_36 hlg_37 hga_38 hgm_39 hga_40 hcall_3 hp_44 hbo_45 hsa_46 hsa_47 hsa_48 hsa_49 hsa_50 hsa_51 hbo_52 hsa_53 hbo_54 hbo_55 hbo_56 hsa_57 hga_58 hcm_59 hlg_60 hbo_61 hbo_62 hsa_63 hlg_64 htr_65 hsa_66 hsa_67 hlg_68 htr_69 hsa_70 hlg_71 htr_72 hsa_73 hsa_74 hlg_75 htr_76
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt10 := rt8
  let rt13 := rt11
  let rt20 := rt18
  let rt21 := rt20
  let rt23 := rt21
  let rt30 := rt28
  let rt31 := rt30
  let rt33 := rt31
  let rt36 := rt33
  let rt41 := rt39
  let rt49 := rt47
  let rt52 := rt50
  let rt54 := rt52
  let rt56 := rt54
  let rt58 := rt57
  let rt60 := rt58
  let rt63 := rt60
  let rt65 := rt63
  let rt67 := rt65
  let rt70 := rt68
  let rt72 := rt70
  let rt76 := rt74
  let rt78 := rt76
  let rt81 := rt79
  let rt83 := rt81
  let rt87 := rt85
  let rt89 := rt87
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_LogRecord___init___L295_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt8 rt10 rt11 rt13 rt15 rt16 rt17 rt18 rt20 rt21 rt23 rt27 rt28 rt30 rt31 rt33 rt36 rt39 rt41 rt42 rt43 rt44 rt45 rt46 rt47 rt49 rt50 rt52 rt54 rt56 rt57 rt58 rt60 rt63 rt65 rt67 rt68 rt70 rt72 rt73 rt74 rt76 rt78 rt79 rt81 rt83 rt84 rt85 rt87 rt89 g1 a4 call5 arg1 arg0 arg5 arg6 g12 arg2 call14 arg3 g19 a22 m24 .null call26 g29 a32 m34 .null a37 call38 res40 arg7 arg9 arg4 arg8 res48 res51 res53 res55 a59 g62 res64 res66 g69 g75 g80 g86
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_27) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_39) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_40) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_44 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_47) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_48) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_50) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_51) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_52) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_53) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_54) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_55) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_56) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_57) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_58) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_59) (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_61) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_62) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_63) (concrete_loadGlobal_of_read _ _ _ _ hlg_64) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_65) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_66) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_67) (concrete_loadGlobal_of_read _ _ _ _ hlg_68) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_69) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_70) (concrete_loadGlobal_of_read _ _ _ _ hlg_71) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_72) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_73) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_74) (concrete_loadGlobal_of_read _ _ _ _ hlg_75) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_76)

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (rt18 : Rt) (g1 : Val) (arg4 : Val) (arg0 : Val) (m8 : Val) (a11 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg5 : Val) (call12 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger__log_L1649_code)) →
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
    (8 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_srcfile" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) false) →
    (11 < f.fast.size) →
    (10 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) false) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "makeRecord" (m8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "name" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11, arg1, .str "(unknown file)", Val.int 0, arg2, arg3, arg4, .str "(unknown function)", arg5, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (12 < f.fast.size) →
    (ConcreteMethodRead (rt13) (arg0) "handle" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [call12])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt13 rt18 g1 arg4 arg0 m8 a11 arg1 arg2 arg3 arg5 call12 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 htr_8 hp_9 hp_10 hp_11 htr_12 hgm_13 hga_14 hcall_0 hp_18 hp_19 hgm_20 hcall_1 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger__log_L1649_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt13 rt14 rt18 g1 arg4 arg0 m8 .null a11 arg1 arg2 arg3 arg5 call12 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger_callHandlers_L1733_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) false) →
    (ConcreteCompare 88 (Val.int 0) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hcm_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger_callHandlers_L1733_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt9 : Rt) (k_0 : Val) (k_1 : Val) (arg0 : Val) (arg2 : Val) (fn3 : Val) (dv6 : Val) (ev8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger_getChildren_L1815_code k_0 k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg2)) } = rt2) →
    (2 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt2) = .ok fn3 rt4) →
    (cellSet (Val.ref (rt1).heap.size) (fn3) (rt4) = .ok () rt5) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt5) = .ok dv6 rt7) →
    ((dv6 : Val) ≠ Val.null) →
    (ConcreteAttrErr (rt7) (rt9) (dv6) "manager" (ev8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .error (.exc (ev8)) (excFinalRt P { f with instrPtr := 8 } (ev8) (rt9))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt1 rt2 rt4 rt5 rt7 rt9 k_0 k_1 arg0 arg2 fn3 dv6 ev8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hgae_10
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Logger_getChildren_L1815_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt4 rt5 rt7 rt9 k_0 k_1 arg0 arg2 fn3 dv6 ev8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_10)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg1 : Val) (a2 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager__fixupParents_L1418_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "name" (a2)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "rfind" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (ConcreteCompare 148 (call6) (Val.int 0) (.bool false)) →
    (ConcreteTruthy (rt7) (.none) true) →
    (ConcreteAttrWrite (rt7) (rt12) (arg1) "parent" (.none)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt7 rt12 arg1 a2 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hcm_10 htr_11 hsa_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager__fixupParents_L1418_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 arg1 a2 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt28 : Rt) (rt29 : Rt) (rt32 : Rt) (rt37 : Rt) (rt39 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (arg0 : Val) (a20 : Val) (a24 : Val) (call27 : Val) (a31 : Val) (m34 : Val) (call36 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager_getLogger_L1370_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) true) →
    (ConcreteGlobalRead (rt6) f "_lock" (g9)) →
    (ConcreteExtLookupSpecial ext (g9) (specialName 1) (rt6) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (g9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrRead2 (rt18) (arg0) "loggerDict" (a20)) →
    (ConcreteContains (rt18) (a20) (arg1) false) →
    (ConcreteAttrRead2 (rt18) (arg0) "loggerClass" (a24)) →
    (ConcreteTruthy (rt18) (a24) true) →
    (ConcreteExtCall2 ext (a24) ((withSelf (.null) [arg1])) ([]) (rt18) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrWrite (rt28) (rt29) (call27) "manager" (arg0)) →
    (ConcreteAttrRead2 (rt29) (arg0) "loggerDict" (a31)) →
    (ConcreteSetItem (rt29) (rt32) (a31) (arg1) (call27)) →
    (ConcreteMethodRead (rt32) (arg0) "_fixupParents" (m34)) →
    (ConcreteExtCall2 ext (m34) ((withSelf (.null) [call27])) ([]) (rt32) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 49) f none rt = .ok (call27) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt13 rt16 rt18 rt28 rt29 rt32 rt37 rt39 g1 arg1 g3 call5 g9 sm11 sself12 sm14 sself15 call17 arg0 a20 a24 call27 a31 m34 call36 call38 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hlg_10 hls_11 hls_12 hcall_1 hp_16 hga_17 hct_18 hga_19 htr_20 hcall_2 hp_24 hp_25 hsa_26 hga_27 hsi_28 hgm_29 hcall_3 hp_33 hcall_4 hp_37
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt19 := rt18
  let rt22 := rt19
  let rt23 := rt22
  let rt26 := rt23
  let rt30 := rt29
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager_getLogger_L1370_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt13 rt16 rt18 rt19 rt22 rt23 rt26 rt28 rt29 rt30 rt32 rt33 rt37 rt39 g1 arg1 g3 call5 g9 sm11 sself12 sm14 sself15 call17 arg0 a20 a24 call27 a31 m34 .null call36 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_27) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_28) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager_setLoggerClass_L1401_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Logger" (g1)) →
    (ConcreteCompare 119 (arg1) (g1) (.bool false)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (arg0) "loggerClass" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt5 arg1 g1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hsa_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_Manager_setLoggerClass_L1401_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg1 g1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_4)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt16 : Rt) (rt24 : Rt) (rt26 : Rt) (rt28 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (g7 : Val) (a10 : Val) (call11 : Val) (g13 : Val) (call15 : Val) (a20 : Val) (a22 : Val) (cv23 : String) (cv25 : String) (cv27 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StreamHandler___repr___L1181_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getLevelName" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "level" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "getattr" (g7)) →
    (ConcreteAttrRead2 (rt6) (arg0) "stream" (a10)) →
    (ConcreteExtCall2 ext (g7) ((withSelf (.null) [a10, .str "name", .str ""])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "str" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [call11])) ([]) (rt12) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteAttrRead2 (rt16) (arg0) "__class__" (a20)) →
    (ConcreteAttrRead2 (rt16) (a20) "__name__" (a22)) →
    (ConcreteExtStr ext (a22) (rt16) (rt24) (.str cv23)) →
    (ConcreteExtStr ext (call15) (rt24) (rt26) (.str cv25)) →
    (ConcreteExtStr ext (call5) (rt26) (rt28) (.str cv27)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv23, Val.str " ", Val.str cv25, Val.str "(", Val.str cv27, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt6 rt12 rt16 rt24 rt26 rt28 g1 arg0 a4 call5 g7 a10 call11 g13 call15 a20 a22 cv23 cv25 cv27 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13 hp_14 hlg_15 hcall_2 hp_19 hp_20 htr_21 hga_22 hga_23 hst_24 hst_25 hst_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StreamHandler___repr___L1181_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt21 rt24 rt26 rt28 g1 arg0 a4 call5 g7 a10 call11 g13 call15 a20 a22 cv23 cv25 cv27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_24) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_25) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_26)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt10 : Rt) (rt12 : Rt) (rt17 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (g8 : Val) (m14 : Val) (arg1 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StreamHandler_emit_L1142_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "format" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "RecursionError" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    (ConcreteGlobalRead (rt7) f "Exception" (g8)) →
    (checkExceptTypeValid (g8) (rt7) = .ok () rt10) →
    (givenMatches (ev1) 8 (g8) (rt10) = .ok true rt12) →
    (ConcreteMethodRead (rt12) (arg0) "handleError" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg1])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17)).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt2 rt5 rt7 rt10 rt12 rt17 arg0 ev1 g3 g8 m14 arg1 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2 hlg_3 hp_4 hp_5 hlg_6 hp_7 hp_8 hgm_9 hcall_0 hp_13
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt9 := rt7
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StreamHandler_emit_L1142_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt13 rt17 arg0 ev1 g3 g8 m14 .null arg1 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StringTemplateStyle_validate_L521_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Template" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_38_thm : b_38_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_StringTemplateStyle_validate_L521_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt23 : Rt) (rt25 : Rt) (rt27 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (m14 : Val) (g16 : Val) (a19 : Val) (arg0 : Val) (g20 : Val) (call22 : Val) (call24 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py__addHandlerRef_L902_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_handlerList" (g11)) →
    (ConcreteMethodRead (rt10) (g11) "append" (m14)) →
    (ConcreteGlobalRead (rt10) f "weakref" (g16)) →
    (ConcreteAttrRead2 (rt10) (g16) "ref" (a19)) →
    (ConcreteGlobalRead (rt10) f "_removeHandlerRef" (g20)) →
    (ConcreteExtCall2 ext (a19) ((withSelf (.null) [arg0, g20])) ([]) (rt10) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call22])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt5 rt8 rt10 rt23 rt25 rt27 g1 sm3 sself4 sm6 sself7 call9 g11 m14 g16 a19 arg0 g20 call22 call24 call26 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hls_2 hls_3 hcall_0 hp_7 hlg_8 hgm_9 hlg_10 hga_11 hlg_12 hcall_1 hp_16 hcall_2 hp_20 hcall_3 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  let rt13 := rt12
  let rt17 := rt13
  let rt18 := rt17
  let rt21 := rt18
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py__addHandlerRef_L902_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt12 rt13 rt17 rt18 rt21 rt23 rt25 rt27 g1 sm3 sself4 sm6 sself7 call9 g11 m14 .null g16 a19 arg0 g20 call22 call24 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt17 : Rt) (rt19 : Rt) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (g11 : Val) (m14 : Val) (arg0 : Val) (call16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py__register_at_fork_reinit_lock_L262_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "_at_fork_reinit_lock_weakset" (g11)) →
    (ConcreteMethodRead (rt10) (g11) "add" (m14)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [arg0])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt17) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt5 rt8 rt10 rt17 rt19 g1 sm3 sself4 sm6 sself7 call9 g11 m14 arg0 call16 call18 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hls_2 hls_3 hcall_0 hp_7 hlg_8 hgm_9 hcall_1 hp_13 hcall_2 hp_17
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py__register_at_fork_reinit_lock_L262_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt12 rt13 rt17 rt19 g1 sm3 sself4 sm6 sself7 call9 g11 m14 .null arg0 call16 call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (rt25 : Rt) (rt35 : Rt) (rt39 : Rt) (k_5 : Val) (k_14 : Val) (k_26 : Val) (g1 : Val) (sm3 : Val) (sself4 : Val) (sm6 : Val) (sself7 : Val) (call9 : Val) (arg0 : Val) (m12 : Val) (call14 : Val) (m17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (g28 : Val) (g30 : Val) (a33 : Val) (call34 : Val) (call38 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_basicConfig_L2017_code k_5 k_14 k_26)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_lock" (g1)) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (some (sm3, sself4))) →
    (ConcreteExtLookupSpecial ext (g1) (specialName 0) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "pop" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [.str "force", .bool false])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt15) (arg0) "pop" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [.str "encoding", .none])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt20) (arg0) "pop" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [.str "errors", .str "backslashreplace"])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt25) (call14) false) →
    (ConcreteGlobalRead (rt25) f "len" (g28)) →
    (ConcreteGlobalRead (rt25) f "root" (g30)) →
    (ConcreteAttrRead2 (rt25) (g30) "handlers" (a33)) →
    (ConcreteExtCall2 ext (g28) ((withSelf (.null) [a33])) ([]) (rt25) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (ConcreteCompare 88 (call34) (Val.int 0) (.bool false)) →
    (ConcreteExtCall2 ext (sm3) ((withSelf (sself4) [.none, .none, .none])) ([]) (rt35) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt5 rt8 rt10 rt15 rt20 rt25 rt35 rt39 k_5 k_14 k_26 g1 sm3 sself4 sm6 sself7 call9 arg0 m12 call14 m17 call19 m22 call24 g28 g30 a33 call34 call38 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hls_2 hls_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hp_19 hgm_20 hcall_3 hp_24 hp_25 htr_26 hlg_27 hlg_28 hga_29 hcall_4 hp_33 hcm_34 hcall_5 hp_38
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt11 := rt10
  let rt16 := rt15
  let rt21 := rt20
  let rt27 := rt25
  let rt29 := rt27
  let rt31 := rt29
  let rt32 := rt31
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_basicConfig_L2017_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt10 rt11 rt15 rt16 rt20 rt21 rt25 rt27 rt29 rt31 rt32 rt35 rt36 rt39 k_5 k_14 k_26 g1 sm3 sself4 sm6 sself7 call9 arg0 m12 .null call14 m17 .null call19 m22 .null call24 g28 g30 a33 call34 call38
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_2) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_24 hp_25 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_26) (concrete_loadGlobal_of_read _ _ _ _ hlg_27) (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_38

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_critical_L2170_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_critical_L2170_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (ev1 : Val) (g3 : Val) (a9 : Val) (a11 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_currentframe_L166_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "Exception" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "Exception" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (ev1) "__traceback__" (a9)) →
    (ConcreteAttrRead2 (rt7) (a9) "tb_frame" (a11)) →
    (ConcreteAttrRead2 (rt7) (a11) "f_back" (a13)) →
    (0 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 19) f none rt = .ok (a13) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 rt5 rt7 ev1 g3 a9 a11 a13 h0 hc hip hst hown hrec hexc hlge_0 hlg_1 hp_2 hp_3 hp_4 hga_5 hga_6 hga_7 hp_8 hp_9 hp_10
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt8 := rt7
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_currentframe_L166_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt5 rt7 rt8 rt10 rt12 ev1 g3 a9 a11 a13
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0) (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) hp_8 hp_9 hp_10

private def b_44_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_error_L2186_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_44_thm : b_44_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_error_L2186_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_45_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (g1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_setLoggerClass_L1327_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Logger" (g1)) →
    (ConcreteCompare 119 (arg0) (g1) (.bool false)) →
    ((dictSetStr f.globals "_loggerClass" (arg0) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P f rt rt5 arg0 g1 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcm_2 hp_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_setLoggerClass_L1327_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg0 g1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) hp_3

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_warning_L2204_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ah.w22ah_Lib_logging___init___py_warning_L2204_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_3 : Val) (k_8 : Val) (k_9 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py___getattr___L2359_code k_2 k_3 k_8 k_9)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (k_8) (arg0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 k_2 k_3 k_8 k_9 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py___getattr___L2359_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_3 k_8 k_9 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_debug_L2229_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_debug_L2229_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_info_L2219_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_info_L2219_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_log_L2239_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_50_thm : b_50_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging___init___py_log_L2239_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (rt21 : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val) (sl13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (res22 : Val) (res24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_cfg_convert_L419_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "WORD_PATTERN" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "match" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call6 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt7) (call6) "end" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteGetItem ({ rt12 with heap := (rt12).heap.push (.slice (call11) (.none) .none) }) (arg1) (.ref (rt12).heap.size) (sl13)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt12 with heap := (rt12).heap.push (.slice (call11) (.none) .none) }) (arg0) "config" (a16)) →
    (ConcreteMethodRead ({ rt12 with heap := (rt12).heap.push (.slice (call11) (.none) .none) }) (call6) "groups" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [])) ([]) ({ rt12 with heap := (rt12).heap.push (.slice (call11) (.none) .none) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteBinOp2 (rt21) 26 (call20) (Val.int 0) (res22)) →
    (ConcreteBinOp2 (rt21) 26 (a16) (res22) (res24)) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt21) (sl13) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (res24) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt7 rt12 rt21 arg1 arg0 a2 m4 call6 m9 call11 sl13 a16 m18 call20 res22 res24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hgm_4 hcall_0 hp_8 hp_9 hp_10 hgm_11 hcall_1 hp_15 hgi_16 hp_17 hga_18 hgm_19 hcall_2 hp_23 hbo_24 hbo_25 hp_26 htr_27
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt14 := { rt12 with heap := (rt12).heap.push (.slice (call11) (.none) .none) }
  let rt15 := rt14
  let rt17 := rt15
  let rt23 := rt21
  let rt25 := rt23
  let rt27 := rt25
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_cfg_convert_L419_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt17 rt21 rt23 rt25 rt27 arg1 arg0 a2 m4 .null call6 m9 .null call11 sl13 a16 m18 .null call20 res22 res24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_16) hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_24) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_27)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_configure_custom_L481_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "pop" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 k_3 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_configure_custom_L481_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt20 : Rt) (rt21 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (g17 : Val) (call19 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_convert_L453_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ConvertingDict" (g3)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "isinstance" (g9)) →
    (ConcreteGlobalRead (rt6) f "dict" (g11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg1, g11])) ([]) (rt6) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteTruthy (rt14) (call13) true) →
    (ConcreteGlobalRead (rt14) f "ConvertingDict" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [arg1])) ([]) (rt14) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrWrite (rt20) (rt21) (call19) "configurator" (arg0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (call19) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt6 rt14 rt20 rt21 g1 arg1 g3 call5 g9 g11 call13 g17 call19 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hlg_16 hcall_2 hp_20 hp_21 hsa_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt18 := rt16
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_BaseConfigurator_convert_L453_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 g1 arg1 g3 call5 g9 g11 call13 g17 call19 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 hp_21 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22)

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_DictConfigurator__configure_queue_handler_L754_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteContainsErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg2) (.str "queue") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hcte_1
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_DictConfigurator__configure_queue_handler_L754_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_err P HostExt2.empty ctx _ _ _ _ _ hcte_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt21 : Rt) (rt26 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (g10 : Val) (a13 : Val) (g14 : Val) (a17 : Val) (res18 : Val) (call20 : Val) (g22 : Val) (a25 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py__clearExistingHandlers_L288_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "_handlers" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "clear" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "logging" (g10)) →
    (ConcreteAttrRead2 (rt9) (g10) "shutdown" (a13)) →
    (ConcreteGlobalRead (rt9) f "logging" (g14)) →
    (ConcreteAttrRead2 (rt9) (g14) "_handlerList" (a17)) →
    (ConcreteBinOp2 (rt9) 26 (a17) (k_1) (res18)) →
    (ConcreteExtCall2 ext (a13) ((withSelf (.null) [res18])) ([]) (rt9) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteGlobalRead (rt21) f "logging" (g22)) →
    (ConcreteAttrRead2 (rt21) (g22) "_handlerList" (a25)) →
    (ConcreteDelItem (rt21) (rt26) (a25) (k_1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt9 rt21 rt26 k_1 g1 a4 m6 call8 g10 a13 g14 a17 res18 call20 g22 a25 h0 hc hip hst hown hrec hexc hlg_0 hga_1 hgm_2 hcall_0 hp_6 hlg_7 hga_8 hlg_9 hga_10 hbo_11 hcall_1 hp_15 hlg_16 hga_17 hdi_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt19 := rt16
  let rt23 := rt21
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py__clearExistingHandlers_L288_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt11 rt12 rt15 rt16 rt19 rt21 rt23 rt24 rt26 k_1 g1 a4 m6 .null call8 g10 a13 g14 a17 res18 call20 g22 a25
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_18)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 : Val) (k_12 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py__install_loggers_L201_code k_7 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg0) (.str "loggers") (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_56_thm : b_56_spec := by
  intro P f rt rt2 k_7 k_12 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py__install_loggers_L201_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_7 k_12 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt16 : Rt) (rt22 : Rt) (rt29 : Rt) (rt32 : Rt) (rt34 : Rt) (rt38 : Rt) (rt42 : Rt) (rt46 : Rt) (rt48 : Rt) (k_4 : Val) (mod1 : Val) (g3 : Val) (arg0 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (a14 : Val) (call15 : Val) (g19 : Val) (call21 : Val) (g23 : Val) (a26 : Val) (sm27 : Val) (sself28 : Val) (sm30 : Val) (sself31 : Val) (call33 : Val) (g35 : Val) (call37 : Val) (g39 : Val) (call41 : Val) (g43 : Val) (arg2 : Val) (call45 : Val) (call47 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_fileConfig_L54_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "configparser" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "isinstance" (g3)) →
    (ConcreteGlobalRead (rt2) f "str" (g5)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0, g5])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteAttrRead2 (rt8) (mod1) "RawConfigParser" (a14)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, a14])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt16) f "_create_formatters" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt22) f "logging" (g23)) →
    (ConcreteAttrRead2 (rt22) (g23) "_lock" (a26)) →
    (ConcreteExtLookupSpecial ext (a26) (specialName 1) (rt22) (rt29) (some (sm27, sself28))) →
    (ConcreteExtLookupSpecial ext (a26) (specialName 0) (rt29) (rt32) (some (sm30, sself31))) →
    (ConcreteExtCall2 ext (sm30) ((withSelf (sself31) [])) ([]) (rt32) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteGlobalRead (rt34) f "_clearExistingHandlers" (g35)) →
    (ConcreteExtCall2 ext (g35) ((withSelf (.null) [])) ([]) (rt34) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteGlobalRead (rt38) f "_install_handlers" (g39)) →
    (ConcreteExtCall2 ext (g39) ((withSelf (.null) [arg0, call21])) ([]) (rt38) (rt42) (call41)) →
    (rt42.pendingExc = .null) →
    (8 < f.fast.size) →
    (ConcreteGlobalRead (rt42) f "_install_loggers" (g43)) →
    (ConcreteExtCall2 ext (g43) ((withSelf (.null) [arg0, call41, arg2])) ([]) (rt42) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm27) ((withSelf (sself28) [.none, .none, .none])) ([]) (rt46) (rt48) (call47)) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 53) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt2 rt8 rt16 rt22 rt29 rt32 rt34 rt38 rt42 rt46 rt48 k_4 mod1 g3 arg0 g5 call7 g11 a14 call15 g19 call21 g23 a26 sm27 sself28 sm30 sself31 call33 g35 call37 g39 call41 g43 arg2 call45 call47 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hlg_4 hlg_5 hcall_0 hp_9 htr_10 hlg_11 hga_12 hcall_1 hp_16 htr_17 hp_18 hlg_19 hcall_2 hp_23 hp_24 hlg_25 hga_26 hls_27 hls_28 hcall_3 hp_32 hlg_33 hcall_4 hp_37 hlg_38 hcall_5 hp_42 hp_43 hlg_44 hcall_6 hp_48 hcall_7 hp_52
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt13 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt25 := rt24
  let rt36 := rt34
  let rt40 := rt38
  let rt44 := rt42
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_config_py_fileConfig_L54_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 rt25 rt29 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 k_4 mod1 g3 arg0 g5 call7 g11 a14 call15 g19 call21 g23 a26 sm27 sself28 sm30 sself31 call33 g35 call37 g39 call41 g43 arg2 call45 call47
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) hp_18 (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_26) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_27) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_28) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_42 hp_43 (concrete_loadGlobal_of_read _ _ _ _ hlg_44) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_48 (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_52

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (callkw9 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_BaseRotatingHandler___init___L60_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "FileHandler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw8 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5])) (kw8) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "mode" (arg2)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "encoding" (arg3)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "errors" (arg5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt10 rt11 rt12 rt13 k_1 g1 a4 m6 arg0 arg1 arg2 arg3 arg4 arg5 callkw9 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hlg_6 hga_7 hgm_8 hp_9 hcall_0 hp_13 hsa_14 hsa_15 hsa_16
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_BaseRotatingHandler___init___L60_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt10 rt11 rt12 rt13 k_1 g1 a4 m6 .null arg0 arg1 arg2 arg3 arg4 arg5 callkw9 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler___init___L1147_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "logging" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler___init___L1147_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt13 : Rt) (rt16 : Rt) (rt19 : Rt) (rt21 : Rt) (rt30 : Rt) (rt32 : Rt) (mod1 : Val) (arg2 : Val) (fmt3 : Val) (arg0 : Val) (fmt5 : Val) (m8 : Val) (a11 : Val) (call12 : Val) (sm14 : Val) (sself15 : Val) (sm17 : Val) (sself18 : Val) (call20 : Val) (arg1 : Val) (m25 : Val) (a28 : Val) (call29 : Val) (call31 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler__add_source_to_registry_L1180_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "winreg" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    (∀ sv, (arg2 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg2) (.null) (rt2) (rt4) (fmt3)) →
    (∀ sv, (arg0 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (arg0) (.null) (rt4) (rt6) (fmt5)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt6) (mod1) "CreateKey" (m8)) →
    (ConcreteAttrRead2 (rt6) (mod1) "HKEY_LOCAL_MACHINE" (a11)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [a11, .str (String.join (([Val.str "SYSTEM\\CurrentControlSet\\Services\\EventLog\\", fmt3, Val.str "\\", fmt5] : List Val).map fun | Val.str sv => sv | _ => ""))])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call12) (specialName 1) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtLookupSpecial ext (call12) (specialName 0) (rt16) (rt19) (some (sm17, sself18))) →
    (ConcreteExtCall2 ext (sm17) ((withSelf (sself18) [])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteTruthy (rt21) (arg1) false) →
    (ConcreteMethodRead (rt21) (mod1) "SetValueEx" (m25)) →
    (ConcreteAttrRead2 (rt21) (mod1) "REG_DWORD" (a28)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call20, .str "TypesSupported", Val.int 0, a28, Val.int 7])) ([]) (rt21) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [.none, .none, .none])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt2 rt4 rt6 rt13 rt16 rt19 rt21 rt30 rt32 mod1 arg2 fmt3 arg0 fmt5 m8 a11 call12 sm14 sself15 sm17 sself18 call20 arg1 m25 a28 call29 call31 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 hp_5 hfm_6 hp_7 hfm_8 hp_9 hgm_10 hga_11 hcall_0 hp_15 hls_16 hls_17 hcall_1 hp_21 hp_22 htr_23 hgm_24 hga_25 hcall_2 hp_29 hcall_3 hp_33
  let rt7 := rt6
  let rt10 := rt7
  let rt23 := rt21
  let rt24 := rt23
  let rt27 := rt24
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler__add_source_to_registry_L1180_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt13 rt16 rt19 rt21 rt23 rt24 rt27 rt30 rt32 mod1 arg2 fmt3 arg0 fmt5 m8 .null a11 call12 sm14 sself15 sm17 sself18 call20 arg1 m25 .null a28 call29 call31
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) hp_7 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_8) hp_9 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 hp_22 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler_close_L1244_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Handler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "close" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt9 g1 a4 m6 arg0 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hgm_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_NTEventLogHandler_close_L1244_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 g1 a4 m6 .null arg0 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (call5 : Val) (m8 : Val) (call10 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_QueueListener__monitor_L1623_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "queue" (a2)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [a2, .str "task_done"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "dequeue" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.bool true])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_sentinel" (a13)) →
    (((((if pyIs (rt11) (call10) (a13) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteTruthy (rt11) (call5) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt6 rt11 arg0 a2 g3 call5 m8 call10 a13 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hga_15 hp_16 htr_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt7 := rt6
  let rt12 := rt11
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_QueueListener__monitor_L1623_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt11 rt12 rt15 arg0 a2 g3 call5 m8 .null call10 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17)

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (k_3 : Val) (arg3 : Val) (arg2 : Val) (g5 : Val) (m8 : Val) (arg0 : Val) (arg1 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (callkw11 : Val) (arg4 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler___init___L130_code k_3)) →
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
    (ConcreteCompare 148 (arg3) (Val.int 0) (.bool false)) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (.str "b") true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BaseRotatingHandler" (g5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "__init__" (m8)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw10 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1, arg2, arg5, arg6, arg7])) (kw10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "maxBytes" (arg3)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "backupCount" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt12 rt13 rt14 k_3 arg3 arg2 g5 m8 arg0 arg1 arg5 arg6 arg7 callkw11 arg4 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hcm_8 hct_9 hlg_10 hgm_11 hp_12 hcall_0 hp_16 hsa_17 hsa_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler___init___L130_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt12 rt13 rt14 k_3 arg3 arg2 g5 m8 .null arg0 arg1 arg5 arg6 arg7 callkw11 arg4 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) hp_12 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler_doRollover_L166_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stream" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "backupCount" (a6)) →
    (ConcreteCompare 148 (a6) (Val.int 0) (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "delay" (a10)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P f rt arg0 a2 a6 a10 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hga_3 hcm_4 hga_5 htr_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler_doRollover_L166_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt7 rt9 rt12 arg0 a2 a6 a10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_6)

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler_shouldRollover_L189_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stream" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "maxBytes" (a4)) →
    (ConcreteCompare 148 (a4) (Val.int 0) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hcm_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_RotatingFileHandler_shouldRollover_L189_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 rt5 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4)

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (ev1 : Val) (g3 : Val) (m9 : Val) (arg1 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SocketHandler_emit_L690_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "makePickle" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) f "Exception" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (ConcreteMethodRead (rt7) (arg0) "handleError" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [arg1])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt2 rt5 rt7 rt12 arg0 ev1 g3 m9 arg1 call11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2 hlg_3 hp_4 hp_5 hgm_6 hcall_0 hp_10
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SocketHandler_emit_L690_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 rt12 arg0 ev1 g3 m9 .null arg1 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P ext ctx _ _ _ _ _ hgme_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (rt23 : Rt) (rt29 : Rt) (rt37 : Rt) (rt39 : Rt) (arg1 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (m20 : Val) (call22 : Val) (g24 : Val) (a27 : Val) (call28 : Val) (g30 : Val) (a33 : Val) (g34 : Val) (call36 : Val) (call38 : Val) (res40 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SocketHandler_makePickle_L654_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "exc_info" (a2)) →
    (2 < f.fast.size) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "__dict__" (a8)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a8])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg1) "getMessage" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteSetItem (rt15) (rt16) (call9) (.str "msg") (call14)) →
    (ConcreteSetItem (rt16) (rt17) (call9) (.str "args") (.none)) →
    (ConcreteSetItem (rt17) (rt18) (call9) (.str "exc_info") (.none)) →
    (ConcreteMethodRead (rt18) (call9) "pop" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [.str "message", .none])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteGlobalRead (rt23) f "pickle" (g24)) →
    (ConcreteAttrRead2 (rt23) (g24) "dumps" (a27)) →
    (ConcreteExtCall2 ext (a27) ((withSelf (.null) [call9, Val.int 1])) ([]) (rt23) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt29) f "struct" (g30)) →
    (ConcreteAttrRead2 (rt29) (g30) "pack" (a33)) →
    (ConcreteGlobalRead (rt29) f "len" (g34)) →
    (ConcreteExtCall2 ext (g34) ((withSelf (.null) [call28])) ([]) (rt29) (rt37) (call36)) →
    (rt37.pendingExc = .null) →
    (ConcreteExtCall2 ext (a33) ((withSelf (.null) [.str ">L", call36])) ([]) (rt37) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteBinOp2 (rt39) 0 (call38) (call28) (res40)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 52) f none rt = .ok (res40) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt10 rt15 rt16 rt17 rt18 rt23 rt29 rt37 rt39 arg1 a2 g5 a8 call9 m12 call14 m20 call22 g24 a27 call28 g30 a33 g34 call36 call38 res40 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 htr_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15 hsi_16 hsi_17 hsi_18 hgm_19 hcall_2 hp_23 hlg_24 hga_25 hcall_3 hp_29 hp_30 hlg_31 hga_32 hlg_33 hcall_4 hp_37 hcall_5 hp_41 hp_42 hbo_43
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt11 := rt10
  let rt19 := rt18
  let rt25 := rt23
  let rt26 := rt25
  let rt31 := rt29
  let rt32 := rt31
  let rt35 := rt32
  let rt41 := rt39
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SocketHandler_makePickle_L654_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt10 rt11 rt15 rt16 rt17 rt18 rt19 rt23 rt25 rt26 rt29 rt31 rt32 rt35 rt37 rt39 rt41 arg1 a2 g5 a8 call9 m12 .null call14 m20 .null call22 g24 a27 call28 g30 a33 g34 call36 call38 res40
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_16) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_17) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_23 (concrete_loadGlobal_of_read _ _ _ _ hlg_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_37 (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_41 hp_42 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_43)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (m16 : Val) (call18 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SysLogHandler___init___L866_code)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "Handler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "__init__" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "address" (arg1)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "facility" (arg2)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "socktype" (arg3)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "timeout" (arg4)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "socket" (.none)) →
    (ConcreteMethodRead (rt14) (arg0) "createSocket" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt9 rt10 rt11 rt12 rt13 rt14 rt19 g1 a4 m6 arg0 call8 arg1 arg2 arg3 arg4 m16 call18 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hga_6 hgm_7 hcall_0 hp_11 hsa_12 hsa_13 hsa_14 hsa_15 hsa_16 hgm_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SysLogHandler___init___L866_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt11 rt12 rt13 rt14 rt15 rt19 g1 a4 m6 .null arg0 call8 arg1 arg2 arg3 arg4 m16 .null call18
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt13 : Rt) (rt18 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (g7 : Val) (call9 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SysLogHandler_createSocket_L916_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "address" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "socktype" (a4)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g5)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g7)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [a2, g7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteTruthy (rt10) (call9) true) →
    (ConcreteAttrWrite (rt10) (rt13) (arg0) "unixsocket" (.bool true)) →
    (ConcreteMethodRead (rt13) (arg0) "_connect_unixsocket" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [a2])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt10 rt13 rt18 arg0 a2 a4 g5 g7 call9 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hsa_12 hgm_13 hcall_1 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt12 := rt10
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_SysLogHandler_createSocket_L916_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt12 rt13 rt14 rt18 arg0 a2 a4 g5 g7 call9 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt14 : Rt) (rt19 : Rt) (rt20 : Rt) (rt21 : Rt) (rt22 : Rt) (rt23 : Rt) (rt28 : Rt) (rt29 : Rt) (rt39 : Rt) (rt40 : Rt) (rt45 : Rt) (rt56 : Rt) (rt66 : Rt) (rt68 : Rt) (rt73 : Rt) (rt74 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (arg5 : Val) (call5 : Val) (g7 : Val) (m10 : Val) (arg0 : Val) (arg1 : Val) (arg6 : Val) (arg9 : Val) (callkw13 : Val) (arg2 : Val) (m16 : Val) (call18 : Val) (arg4 : Val) (arg7 : Val) (arg8 : Val) (a25 : Val) (g30 : Val) (a33 : Val) (g34 : Val) (a37 : Val) (call38 : Val) (a42 : Val) (arg3 : Val) (res43 : Val) (a47 : Val) (g48 : Val) (a51 : Val) (m53 : Val) (call55 : Val) (g59 : Val) (g61 : Val) (a64 : Val) (call65 : Val) (call67 : Val) (m70 : Val) (call72 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler___init___L223_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "text_encoding" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt6) f "BaseRotatingHandler" (g7)) →
    (ConcreteMethodRead (rt6) (g7) "__init__" (m10)) →
    (kwNames (k_1) (rt6) = .ok kw12 (rt6)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [arg0, arg1, .str "a", call5, arg6, arg9])) (kw12) (rt6) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    (ConcreteMethodRead (rt14) (arg2) "upper" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteAttrWrite (rt19) (rt20) (arg0) "when" (call18)) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "backupCount" (arg4)) →
    (ConcreteAttrWrite (rt21) (rt22) (arg0) "utc" (arg7)) →
    (ConcreteAttrWrite (rt22) (rt23) (arg0) "atTime" (arg8)) →
    (ConcreteAttrRead2 (rt23) (arg0) "when" (a25)) →
    (ConcreteCompare 88 (a25) (.str "S") (.bool true)) →
    (ConcreteAttrWrite (rt23) (rt28) (arg0) "interval" (Val.int 1)) →
    (ConcreteAttrWrite (rt28) (rt29) (arg0) "suffix" (.str "%Y-%m-%d_%H-%M-%S")) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt29) f "re" (g30)) →
    (ConcreteAttrRead2 (rt29) (g30) "compile" (a33)) →
    (ConcreteGlobalRead (rt29) f "re" (g34)) →
    (ConcreteAttrRead2 (rt29) (g34) "ASCII" (a37)) →
    (ConcreteExtCall2 ext (a33) ((withSelf (.null) [.str "(?<!\\d)\\d{4}-\\d{2}-\\d{2}_\\d{2}-\\d{2}-\\d{2}(?!\\d)", a37])) ([]) (rt29) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteAttrWrite (rt39) (rt40) (arg0) "extMatch" (call38)) →
    (ConcreteAttrRead2 (rt40) (arg0) "interval" (a42)) →
    (ConcreteBinOp2 (rt40) 5 (a42) (arg3) (res43)) →
    (ConcreteAttrWrite (rt40) (rt45) (arg0) "interval" (res43)) →
    (ConcreteAttrRead2 (rt45) (arg0) "baseFilename" (a47)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt45) f "os" (g48)) →
    (ConcreteAttrRead2 (rt45) (g48) "path" (a51)) →
    (ConcreteMethodRead (rt45) (a51) "exists" (m53)) →
    (ConcreteExtCall2 ext (m53) ((withSelf (.null) [a47])) ([]) (rt45) (rt56) (call55)) →
    (rt56.pendingExc = .null) →
    (ConcreteTruthy (rt56) (call55) false) →
    (ConcreteGlobalRead (rt56) f "int" (g59)) →
    (ConcreteGlobalRead (rt56) f "time" (g61)) →
    (ConcreteAttrRead2 (rt56) (g61) "time" (a64)) →
    (ConcreteExtCall2 ext (a64) ((withSelf (.null) [])) ([]) (rt56) (rt66) (call65)) →
    (rt66.pendingExc = .null) →
    (ConcreteExtCall2 ext (g59) ((withSelf (.null) [call65])) ([]) (rt66) (rt68) (call67)) →
    (rt68.pendingExc = .null) →
    (11 < f.fast.size) →
    (ConcreteMethodRead (rt68) (arg0) "computeRollover" (m70)) →
    (ConcreteExtCall2 ext (m70) ((withSelf (.null) [call67])) ([]) (rt68) (rt73) (call72)) →
    (rt73.pendingExc = .null) →
    (ConcreteAttrWrite (rt73) (rt74) (arg0) "rolloverAt" (call72)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 82) f none rt = .ok (.none) { rt74 with pyRecursionRemaining := (rt74).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt6 rt14 rt19 rt20 rt21 rt22 rt23 rt28 rt29 rt39 rt40 rt45 rt56 rt66 rt68 rt73 rt74 k_1 g1 a4 arg5 call5 g7 m10 arg0 arg1 arg6 arg9 callkw13 arg2 m16 call18 arg4 arg7 arg8 a25 g30 a33 g34 a37 call38 a42 arg3 res43 a47 g48 a51 m53 call55 g59 g61 a64 call65 call67 m70 call72 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hlg_10 hga_11 hcall_0 hp_15 hp_16 hlg_17 hgm_18 hp_19 hcall_1 hp_23 hgm_24 hcall_2 hp_28 hsa_29 hsa_30 hsa_31 hsa_32 hga_33 hcm_34 hsa_35 hsa_36 hp_37 hlg_38 hga_39 hlg_40 hga_41 hcall_3 hp_45 hsa_46 hga_47 hbo_48 hsa_49 hga_50 hp_51 hlg_52 hga_53 hgm_54 hcall_4 hp_58 htr_59 hlg_60 hlg_61 hga_62 hcall_5 hp_66 hcall_6 hp_70 hp_71 hgm_72 hcall_7 hp_76 hsa_77
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt15 := rt14
  let rt24 := rt23
  let rt26 := rt24
  let rt31 := rt29
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  let rt41 := rt40
  let rt44 := rt41
  let rt46 := rt45
  let rt49 := rt46
  let rt50 := rt49
  let rt52 := rt50
  let rt58 := rt56
  let rt60 := rt58
  let rt62 := rt60
  let rt63 := rt62
  let rt69 := rt68
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler___init___L223_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt9 rt14 rt15 rt19 rt20 rt21 rt22 rt23 rt24 rt26 rt28 rt29 rt31 rt32 rt35 rt36 rt39 rt40 rt41 rt44 rt45 rt46 rt49 rt50 rt52 rt56 rt58 rt60 rt62 rt63 rt66 rt68 rt69 rt73 rt74 k_1 g1 a4 arg5 call5 g7 m10 .null arg0 arg1 arg6 arg9 callkw13 arg2 m16 .null call18 arg4 arg7 arg8 a25 g30 a33 g34 a37 call38 a42 arg3 res43 a47 g48 a51 m53 .null call55 g59 g61 a64 call65 call67 m70 .null call72 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_29) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) hp_37 (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concrete_loadGlobal_of_read _ _ _ _ hlg_40) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_41) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_45 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_48) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) hp_51 (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_54) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_58 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_59) (concrete_loadGlobal_of_read _ _ _ _ hlg_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_62) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_66 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_70 hp_71 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_72) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_76 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_77)

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler_getFilesToDelete_L386_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "os" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler_getFilesToDelete_L386_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (call9 : Val) (arg0 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler_shouldRollover_L367_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "time" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (arg0) "rolloverAt" (a12)) →
    (ConcreteCompare 188 (call9) (a12) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.bool false) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt8 rt10 g1 g3 a6 call7 call9 arg0 a12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 hga_13 hcm_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_TimedRotatingFileHandler_shouldRollover_L367_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt11 rt13 g1 g3 a6 call7 call9 arg0 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_14)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (rt19 : Rt) (k_1 : Val) (arg2 : Val) (g3 : Val) (a6 : Val) (m8 : Val) (arg0 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (callkw11 : Val) (m16 : Val) (call18 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_WatchedFileHandler___init___L483_code k_1)) →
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
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (.str "b") true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "logging" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "FileHandler" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "__init__" (m8)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw10 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg0, arg1, arg2, arg3, arg4, arg5])) (kw10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "dev" (.int (-1))) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "ino" (.int (-1))) →
    (ConcreteMethodRead (rt14) (arg0) "_statstream" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt12 rt13 rt14 rt19 k_1 arg2 g3 a6 m8 arg0 arg1 arg3 arg4 arg5 callkw11 m16 call18 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hct_6 hlg_7 hga_8 hgm_9 hp_10 hcall_0 hp_14 hsa_15 hsa_16 hgm_17 hcall_1 hp_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_logging_handlers_py_WatchedFileHandler___init___L483_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt12 rt13 rt14 rt15 rt19 k_1 arg2 g3 a6 m8 .null arg0 arg1 arg3 arg4 arg5 callkw11 m16 .null call18 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) hp_10 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt21 : Rt) (rt27 : Rt) (rt30 : Rt) (rt31 : Rt) (k_3 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) (arg0 : Val) (arg2 : Val) (arg4 : Val) (arg5 : Val) (arg3 : Val) (g8 : Val) (g10 : Val) (arg1 : Val) (g12 : Val) (g14 : Val) (g16 : Val) (a19 : Val) (call20 : Val) (g24 : Val) (call26 : Val) (a33 : Val) (g34 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile___init___L49_code k_3 k_9 k_10 k_11)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_fp" (.none)) →
    (ConcreteAttrWrite (rt1) (rt2) (arg0) "_closefp" (.bool false)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_mode" (.none)) →
    (ConcreteContains (rt3) (k_10) (arg2) true) →
    (ConcreteCompare 119 (arg4) (.int (-1)) (.bool false)) →
    ((arg5 : Val) = Val.none) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt3) f "_MODE_READ" (g8)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "isinstance" (g10)) →
    (ConcreteGlobalRead (rt3) f "str" (g12)) →
    (ConcreteGlobalRead (rt3) f "bytes" (g14)) →
    (ConcreteGlobalRead (rt3) f "os" (g16)) →
    (ConcreteAttrRead2 (rt3) (g16) "PathLike" (a19)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [arg1, .ref (rt3).heap.size])) ([]) ({ rt3 with heap := (rt3).heap.push (.tuple ([g12, g14, a19] : List Val).toArray) }) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteTruthy (rt21) (call20) false) →
    (ConcreteGlobalRead (rt21) f "hasattr" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1, .str "read"])) ([]) (rt21) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) true) →
    (ConcreteAttrWrite (rt27) (rt30) (arg0) "_fp" (arg1)) →
    (ConcreteAttrWrite (rt30) (rt31) (arg0) "_mode" (g8)) →
    (ConcreteAttrRead2 (rt31) (arg0) "_mode" (a33)) →
    (ConcreteGlobalRead (rt31) f "_MODE_READ" (g34)) →
    (ConcreteCompare 88 (a33) (g34) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 54) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt1 rt2 rt3 rt21 rt27 rt30 rt31 k_3 k_9 k_10 k_11 arg0 arg2 arg4 arg5 arg3 g8 g10 arg1 g12 g14 g16 a19 call20 g24 call26 a33 g34 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hct_9 hcm_10 hp_11 hp_12 hlg_13 hp_14 hlg_15 hlg_16 hlg_17 hlg_18 hga_19 hcall_0 hp_23 htr_24 hlg_25 hcall_1 hp_29 htr_30 hsa_31 hsa_32 hga_33 hlg_34 hcm_35
  let rt5 := rt3
  let rt6 := rt5
  let rt9 := rt6
  let rt11 := rt9
  let rt13 := rt11
  let rt15 := rt13
  let rt17 := rt15
  let rt18 := rt17
  let rt23 := rt21
  let rt25 := rt23
  let rt29 := rt27
  let rt32 := rt31
  let rt35 := rt32
  let rt36 := rt35
  have hw := (PyLean.Bytecode.Wave22ai.w22ai_Lib_lzma_py_LZMAFile___init___L49_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt6 rt9 rt11 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 rt30 rt31 rt32 rt35 rt36 k_3 k_9 k_10 k_11 arg0 arg2 arg4 arg5 arg3 g8 g10 arg1 g12 g14 g16 a19 call20 g24 call26 a33 g34
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_9) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concrete_loadGlobal_of_read _ _ _ _ hlg_17) (concrete_loadGlobal_of_read _ _ _ _ hlg_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (concrete_loadGlobal_of_read _ _ _ _ hlg_34) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard161_bridge_count : Nat := 75
def shard161_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard161_bridge_thm : shard161_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-161"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["libBridgesExt_shard_161"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (56 ok, 19 err; 31 pure, 44 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt161.lean"
    status := .proven
    prop := ``shard161_bridge_spec
    thm := some ``shard161_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt161
