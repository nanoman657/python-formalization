import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave22bt
import PyLean.Bytecode.Wave22bu
import PyLean.Bytecode.Wave22bv

/-!
PyLean.Tier2.LibBridgesExt179 — Auto-generated ConcreteBridgeExt2 Shards (Shard 179, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt179

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (k_5 : Val) (arg1 : Val) (res1 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg2 : Val) (arg3 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_findtext_L623_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (k_1) (res1)) →
    (ConcreteCompare 88 (res1) (.str "/") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "findtext" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt11 k_1 k_5 arg1 res1 arg0 a6 m8 arg2 arg3 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hbo_4 hcm_5 hga_6 hgm_7 hcall_0 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_findtext_L623_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 k_1 k_5 arg1 res1 arg0 a6 m8 .null arg2 arg3 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (k_1 : Val) (k_5 : Val) (arg1 : Val) (res1 : Val) (arg0 : Val) (a6 : Val) (m8 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_iterfind_L669_code k_1 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (k_1) (res1)) →
    (ConcreteCompare 88 (res1) (.str "/") (.bool false)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_root" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "iterfind" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt11 k_1 k_5 arg1 res1 arg0 a6 m8 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hcm_4 hga_5 hgm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_iterfind_L669_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt7 rt11 k_1 k_5 arg1 res1 arg0 a6 m8 .null arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt11 : Rt) (rt18 : Rt) (rt19 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (arg2 : Val) (m8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (arg0 : Val) (a21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_parse_L553_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1, .str "read"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt4) (arg1) "read" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.int (65536)])) ([]) (rt4) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt11) (call10) false) →
    (ConcreteMethodRead (rt11) (arg2) "close" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt11) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteAttrWrite (rt18) (rt19) (arg0) "_root" (call17)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_root" (a21)) →
    (ConcreteTruthy (rt19) (.bool false) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (a21) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt4 rt11 rt18 rt19 g1 arg1 call3 arg2 m8 call10 m15 call17 arg0 a21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 htr_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 htr_17 hgm_18 hcall_2 hp_22 hsa_23 hga_24 htr_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  let rt13 := rt11
  let rt14 := rt13
  let rt20 := rt19
  let rt23 := rt20
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_parse_L553_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt18 rt19 rt20 rt23 g1 arg1 call3 arg2 m8 .null call10 m15 .null call17 arg0 a21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_25)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_11 : Val) (k_12 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_write_L691_code k_11 k_12)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_root" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_11 k_12 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_ElementTree_write_L691_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_11 k_12 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt15 : Rt) (k_1 : Val) (g1 : Val) (a4 : Val) (g5 : Val) (callkw8 : Val) (g10 : Val) (arg0 : Val) (a13 : Val) (call14 : Val) (cmp17 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___bool___L199_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "warnings" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "warn" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DeprecationWarning" (g5)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "Testing an element's truth value will always return True in future versions.  Use specific 'len(elem)' or 'elem is not None' test instead.", g5, Val.int 2])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteGlobalRead (rt9) f "len" (g10)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_children" (a13)) →
    (ConcreteExtCall2 ext (g10) ((withSelf (.null) [a13])) ([]) (rt9) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteCompare 103 (call14) (Val.int 0) (cmp17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (cmp17) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt9 rt15 k_1 g1 a4 g5 callkw8 g10 arg0 a13 call14 cmp17 kw7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hp_4 hcall_0 hp_8 hlg_9 hga_10 hcall_1 hp_14 hcm_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt11 := rt9
  let rt12 := rt11
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___bool___L199_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt11 rt12 rt15 rt16 k_1 g1 a4 g5 callkw8 g10 arg0 a13 call14 cmp17 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_15)

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt12 : Rt) (rt15 : Rt) (rt16 : Rt) (k_0 : Val) (arg0 : Val) (m2 : Val) (a5 : Val) (a7 : Val) (call8 : Val) (a11 : Val) (a14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___copy___L189_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "makeelement" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "tag" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "attrib" (a7)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a5, a7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt9) (arg0) "text" (a11)) →
    (ConcreteAttrWrite (rt9) (rt12) (call8) "text" (a11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "tail" (a14)) →
    (ConcreteAttrWrite (rt12) (rt15) (call8) "tail" (a14)) →
    (ConcreteSetItem (rt15) (rt16) (call8) (k_0) (arg0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call8) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt9 rt12 rt15 rt16 k_0 arg0 m2 a5 a7 call8 a11 a14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hga_3 hcall_0 hp_7 hp_8 hga_9 hsa_10 hga_11 hsa_12 hsi_13
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt10 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___copy___L189_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 rt10 rt12 rt13 rt15 rt16 k_0 arg0 m2 .null a5 a7 call8 a11 a14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_13)

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (rt18 : Rt) (g1 : Val) (arg2 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (arg1 : Val) (arg0 : Val) (mp12 : Val) (arg3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___init___L167_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dict" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "frozendict" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteAttrWrite (rt8) (rt11) (arg0) "tag" (arg1)) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (ConcreteExtDictUpdate ext (mp12) (arg2) (rt13) (rt15)) →
    (ConcreteExtDictUpdate ext (mp12) (arg3) (rt15) (rt16)) →
    (ConcreteAttrWrite (rt16) (rt17) (arg0) "attrib" (mp12)) →
    (ConcreteAttrWrite ({ rt17 with heap := (rt17).heap.push (.list ([] : List Val).toArray) }) (rt18) (arg0) "_children" (.ref (rt17).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt8 rt11 rt13 rt15 rt16 rt17 rt18 g1 arg2 g3 g5 call7 arg1 arg0 mp12 arg3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hsa_12 hp_13 hdu_15 hdu_16 hsa_17 hsa_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_Element___init___L167_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt14 rt15 rt16 rt17 rt18 g1 arg2 g3 g5 call7 arg1 arg0 mp12 arg3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) hp_13 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_15) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_18)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (mp1 : Val) (arg2 : Val) (arg3 : Val) (arg0 : Val) (m7 : Val) (arg1 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_SubElement_L419_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (ConcreteExtDictUpdate ext (mp1) (arg2) (rt2) (rt4)) →
    (ConcreteExtDictUpdate ext (mp1) (arg3) (rt4) (rt5)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt5) (arg0) "makeelement" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, mp1])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt10) (arg0) "append" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [call9])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 20) f none rt = .ok (call9) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt2 rt4 rt5 rt10 rt15 mp1 arg2 arg3 arg0 m7 arg1 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hdu_6 hdu_7 hp_8 hgm_9 hcall_0 hp_13 hp_14 hgm_15 hcall_1 hp_19
  let rt3 := rt2
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave22bt.w22bt_Lib_xml_etree_ElementTree_py_SubElement_L419_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt4 rt5 rt6 rt10 rt11 rt15 mp1 arg2 arg3 arg0 m7 .null arg1 call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_6) (fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx hdu_7) hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt7 : Rt) (rt10 : Rt) (rt11 : Rt) (rt14 : Rt) (rt17 : Rt) (rt18 : Rt) (rt19 : Rt) (rt28 : Rt) (rt30 : Rt) (rt32 : Rt) (rt33 : Rt) (rt34 : Rt) (rt35 : Rt) (rt36 : Rt) (rt37 : Rt) (k_1 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg7 : Val) (arg8 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (a23 : Val) (m25 : Val) (call27 : Val) (mp29 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget___init___L1810_code k_1)) →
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
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt1) (arg0) "_write" (arg1)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_data" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_with_comments" (arg2)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_strip_text" (arg3)) →
    (ConcreteTruthy (rt4) (arg7) false) →
    (ConcreteAttrWrite (rt4) (rt7) (arg0) "_exclude_attrs" (.none)) →
    (ConcreteTruthy (rt7) (arg8) false) →
    (ConcreteAttrWrite (rt7) (rt10) (arg0) "_exclude_tags" (.none)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_rewrite_prefixes" (arg4)) →
    (ConcreteTruthy (rt11) (arg5) false) →
    (ConcreteAttrWrite (rt11) (rt14) (arg0) "_qname_aware_tags" (.none)) →
    (ConcreteTruthy (rt14) (arg6) false) →
    (ConcreteAttrWrite (rt14) (rt17) (arg0) "_find_qname_aware_attrs" (.none)) →
    (ConcreteAttrWrite ({ { rt17 with heap := (rt17).heap.push (.list ([k_1] : List Val).toArray) } with heap := ({ rt17 with heap := (rt17).heap.push (.list ([k_1] : List Val).toArray) }).heap.push (.list ([.ref (rt17).heap.size] : List Val).toArray) }) (rt18) (arg0) "_declared_ns_stack" (.ref ({ rt17 with heap := (rt17).heap.push (.list ([k_1] : List Val).toArray) }).heap.size)) →
    (ConcreteAttrWrite ({ rt18 with heap := (rt18).heap.push (.list ([] : List Val).toArray) }) (rt19) (arg0) "_ns_stack" (.ref (rt18).heap.size)) →
    (ConcreteTruthy (rt19) (arg4) true) →
    (ConcreteAttrRead2 (rt19) (arg0) "_ns_stack" (a23)) →
    (ConcreteMethodRead (rt19) (a23) "append" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [.ref (rt19).heap.size])) ([]) ({ rt19 with heap := (rt19).heap.push (.list ([] : List Val).toArray) }) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (mkDict (rt28) = .ok mp29 rt30) →
    (ConcreteAttrWrite (rt30) (rt32) (arg0) "_prefix_map" (mp29)) →
    (ConcreteAttrWrite ({ rt32 with heap := (rt32).heap.push (.list ([.bool false] : List Val).toArray) }) (rt33) (arg0) "_preserve_space" (.ref (rt32).heap.size)) →
    (ConcreteAttrWrite (rt33) (rt34) (arg0) "_pending_start" (.none)) →
    (ConcreteAttrWrite (rt34) (rt35) (arg0) "_root_seen" (.bool false)) →
    (ConcreteAttrWrite (rt35) (rt36) (arg0) "_root_done" (.bool false)) →
    (ConcreteAttrWrite (rt36) (rt37) (arg0) "_ignored_depth" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 75) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt1 rt2 rt3 rt4 rt7 rt10 rt11 rt14 rt17 rt18 rt19 rt28 rt30 rt32 rt33 rt34 rt35 rt36 rt37 k_1 arg1 arg0 arg2 arg3 arg7 arg8 arg4 arg5 arg6 a23 m25 call27 mp29 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hsa_9 hsa_10 hsa_11 hsa_12 htr_13 hsa_14 htr_15 hsa_16 hsa_17 htr_18 hsa_19 htr_20 hsa_21 hsa_22 hsa_23 htr_24 hga_25 hgm_26 hcall_0 hp_30 hp_31 hsa_33 hsa_34 hsa_35 hsa_36 hsa_37 hsa_38
  let rt6 := rt4
  let rt9 := rt7
  let rt13 := rt11
  let rt16 := rt14
  let rt21 := rt19
  let rt22 := rt21
  let rt24 := rt22
  let rt31 := rt30
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget___init___L1810_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt4 rt6 rt7 rt9 rt10 rt11 rt13 rt14 rt16 rt17 rt18 rt19 rt21 rt22 rt24 rt28 rt30 rt31 rt32 rt33 rt34 rt35 rt36 rt37 k_1 arg1 arg0 arg2 arg3 arg7 arg8 arg4 arg5 arg6 a23 m25 .null call27 mp29
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_10) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_21) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_30 hp_31 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_35) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_38)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt7 : Rt) (k_0 : Val) (arg1 : Val) (arg0 : Val) (a2 : Val) (call3 : Val) (a6 : Val) (a9 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget__flush_L1900_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_data" (a2)) →
    (ConcreteExtCall2 ext (arg1) ((withSelf (.null) [a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (arg0) "_data" (a6)) →
    (ConcreteDelItem (rt4) (rt7) (a6) (k_0)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_strip_text" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (ConcreteAttrRead2 (rt7) (arg0) "_pending_start" (a13)) →
    ((a13 : Val) = Val.none) →
    (ConcreteTruthy (rt7) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 rt7 k_0 arg1 arg0 a2 call3 a6 a9 a13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hcall_0 hp_6 hp_7 hga_8 hdi_9 hga_10 htr_11 hga_12 hp_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget__flush_L1900_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt7 rt8 rt11 rt12 rt15 k_0 arg1 arg0 a2 call3 a6 a9 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_delItem_of_del P ext ctx _ _ _ _ hdi_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget__resolve_prefix_name_L1852_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_C14NWriterTarget__resolve_prefix_name_L1852_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt6 : Rt) (rt7 : Rt) (rt8 : Rt) (rt9 : Rt) (rt10 : Rt) (arg0 : Val) (arg2 : Val) (arg4 : Val) (arg3 : Val) (arg5 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder___init___L1435_code)) →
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
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt1) (arg0) "_data" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrWrite ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg0) "_elem" (.ref (rt1).heap.size)) →
    (ConcreteAttrWrite (rt2) (rt3) (arg0) "_last" (.none)) →
    (ConcreteAttrWrite (rt3) (rt4) (arg0) "_root" (.none)) →
    (ConcreteAttrWrite (rt4) (rt5) (arg0) "_tail" (.none)) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt5) (rt6) (arg0) "_comment_factory" (arg2)) →
    (ConcreteAttrWrite (rt6) (rt7) (arg0) "insert_comments" (arg4)) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_pi_factory" (arg3)) →
    (ConcreteAttrWrite (rt8) (rt9) (arg0) "insert_pis" (arg5)) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "_factory" (arg1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 35) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 arg0 arg2 arg4 arg3 arg5 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hsa_6 hsa_7 hsa_8 hsa_9 hsa_10 hp_11 hsa_12 hsa_13 hp_14 hsa_15 hsa_16 hp_17 hsa_18
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder___init___L1435_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 arg0 arg2 arg4 arg3 arg5 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_10) hp_11 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_12) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_13) hp_14 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_16) hp_17 (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_18)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val) (a10 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_close_L1455_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "len" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_elem" (a4)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteCompare 88 (call5) (Val.int 0) (.bool true)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_root" (a10)) →
    ((a10 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 (rt6) (arg0) "_root" (a12)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (a12) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 a10 a12 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6 hcm_7 hga_8 hp_9 hga_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_close_L1455_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt11 g1 arg0 a4 call5 a10 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10)

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt13 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (a7 : Val) (m9 : Val) (call11 : Val) (a15 : Val) (a17 : Val) (arg1 : Val) (a22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_end_L1494_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_flush" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteAttrRead2 (rt5) (arg0) "_elem" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "pop" (m9)) →
    (ConcreteExtCall2 ext (m9) ((withSelf (.null) [])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_last" (call11)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_last" (a15)) →
    (ConcreteAttrRead2 (rt13) (a15) "tag" (a17)) →
    (ConcreteCompare 88 (a17) (arg1) (.bool true)) →
    (ConcreteAttrWrite (rt13) (rt20) (arg0) "_tail" (Val.int 1)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_last" (a22)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (a22) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt5 rt12 rt13 rt20 arg0 m2 call4 a7 m9 call11 a15 a17 arg1 a22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hga_7 hgm_8 hcall_1 hp_12 hsa_13 hga_14 hga_15 hcm_16 hsa_17 hga_18
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt14 := rt13
  let rt16 := rt14
  let rt18 := rt16
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_end_L1494_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt8 rt12 rt13 rt14 rt16 rt18 rt20 rt21 arg0 m2 .null call4 a7 m9 .null call11 a15 a17 arg1 a22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt18 : Rt) (rt25 : Rt) (rt26 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg1 : Val) (arg2 : Val) (call9 : Val) (a13 : Val) (a17 : Val) (a20 : Val) (m22 : Val) (call24 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_start_L1477_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_flush" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg0) "_factory" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [arg1, arg2])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_last" (call9)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt11) (arg0) "_elem" (a13)) →
    (ConcreteTruthy (rt11) (a13) false) →
    (ConcreteAttrRead2 (rt11) (arg0) "_root" (a17)) →
    ((a17 : Val) = Val.none) →
    (ConcreteAttrWrite (rt11) (rt18) (arg0) "_root" (call9)) →
    (ConcreteAttrRead2 (rt18) (arg0) "_elem" (a20)) →
    (ConcreteMethodRead (rt18) (a20) "append" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [call9])) ([]) (rt18) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteAttrWrite (rt25) (rt26) (arg0) "_tail" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 34) f none rt = .ok (call9) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 rt10 rt11 rt18 rt25 rt26 arg0 m2 call4 m7 arg1 arg2 call9 a13 a17 a20 m22 call24 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12 hsa_13 hp_14 hga_15 htr_16 hga_17 hp_18 hsa_19 hga_20 hgm_21 hcall_2 hp_25 hsa_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  let rt19 := rt18
  let rt21 := rt19
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_TreeBuilder_start_L1477_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt12 rt15 rt16 rt18 rt19 rt21 rt25 rt26 arg0 m2 .null call4 m7 .null arg1 arg2 call9 a13 a17 a20 m22 .null call24
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) hp_18 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_26)

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt23 : Rt) (rt27 : Rt) (rt33 : Rt) (rt39 : Rt) (rt45 : Rt) (rt51 : Rt) (rt57 : Rt) (rt63 : Rt) (rt68 : Rt) (rt69 : Rt) (rt70 : Rt) (rt72 : Rt) (rt74 : Rt) (rt79 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (m6 : Val) (arg2 : Val) (call8 : Val) (arg1 : Val) (arg0 : Val) (a15 : Val) (mp17 : Val) (a22 : Val) (g24 : Val) (call26 : Val) (g30 : Val) (call32 : Val) (g36 : Val) (call38 : Val) (g42 : Val) (call44 : Val) (g48 : Val) (call50 : Val) (g54 : Val) (call56 : Val) (g60 : Val) (call62 : Val) (a67 : Val) (mp71 : Val) (a76 : Val) (res77 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser___init___L1547_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "xml.parsers" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "expat" (rt2) (rt4) (impv3)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt4) (impv3) "ParserCreate" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg2, .str "}"])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrWrite (rt9) (rt10) (arg0) "parser" (call8)) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_parser" (call8)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "target" (arg1)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_target" (arg1)) →
    (ConcreteAttrRead2 (rt13) (impv3) "error" (a15)) →
    (ConcreteAttrWrite (rt13) (rt16) (arg0) "_error" (a15)) →
    (mkDict (rt16) = .ok mp17 rt18) →
    (ConcreteAttrWrite (rt18) (rt20) (arg0) "_names" (mp17)) →
    (ConcreteAttrRead2 (rt20) (arg0) "_default" (a22)) →
    (ConcreteAttrWrite (rt20) (rt23) (call8) "DefaultHandlerExpand" (a22)) →
    (ConcreteGlobalRead (rt23) f "hasattr" (g24)) →
    (ConcreteExtCall2 ext (g24) ((withSelf (.null) [arg1, .str "start"])) ([]) (rt23) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    (ConcreteTruthy (rt27) (call26) false) →
    (ConcreteGlobalRead (rt27) f "hasattr" (g30)) →
    (ConcreteExtCall2 ext (g30) ((withSelf (.null) [arg1, .str "end"])) ([]) (rt27) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (ConcreteTruthy (rt33) (call32) false) →
    (ConcreteGlobalRead (rt33) f "hasattr" (g36)) →
    (ConcreteExtCall2 ext (g36) ((withSelf (.null) [arg1, .str "start_ns"])) ([]) (rt33) (rt39) (call38)) →
    (rt39.pendingExc = .null) →
    (ConcreteTruthy (rt39) (call38) false) →
    (ConcreteGlobalRead (rt39) f "hasattr" (g42)) →
    (ConcreteExtCall2 ext (g42) ((withSelf (.null) [arg1, .str "end_ns"])) ([]) (rt39) (rt45) (call44)) →
    (rt45.pendingExc = .null) →
    (ConcreteTruthy (rt45) (call44) false) →
    (ConcreteGlobalRead (rt45) f "hasattr" (g48)) →
    (ConcreteExtCall2 ext (g48) ((withSelf (.null) [arg1, .str "data"])) ([]) (rt45) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    (ConcreteTruthy (rt51) (call50) false) →
    (ConcreteGlobalRead (rt51) f "hasattr" (g54)) →
    (ConcreteExtCall2 ext (g54) ((withSelf (.null) [arg1, .str "comment"])) ([]) (rt51) (rt57) (call56)) →
    (rt57.pendingExc = .null) →
    (ConcreteTruthy (rt57) (call56) false) →
    (ConcreteGlobalRead (rt57) f "hasattr" (g60)) →
    (ConcreteExtCall2 ext (g60) ((withSelf (.null) [arg1, .str "pi"])) ([]) (rt57) (rt63) (call62)) →
    (rt63.pendingExc = .null) →
    (ConcreteTruthy (rt63) (call62) false) →
    (ConcreteAttrRead2 (rt63) (arg0) "_start_doctype" (a67)) →
    (ConcreteAttrWrite (rt63) (rt68) (call8) "StartDoctypeDeclHandler" (a67)) →
    (ConcreteAttrWrite (rt68) (rt69) (call8) "buffer_text" (Val.int 1)) →
    (ConcreteAttrWrite (rt69) (rt70) (call8) "ordered_attributes" (Val.int 1)) →
    (mkDict (rt70) = .ok mp71 rt72) →
    (ConcreteAttrWrite (rt72) (rt74) (arg0) "entity" (mp71)) →
    (ConcreteAttrRead2 (rt74) (impv3) "version_info" (a76)) →
    (ConcreteBinOp2 (rt74) 6 (.str "Expat %d.%d.%d") (a76) (res77)) →
    (ConcreteAttrWrite (rt74) (rt79) (arg0) "version" (res77)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 104) f none rt = .ok (.none) { rt79 with pyRecursionRemaining := (rt79).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt2 rt4 rt9 rt10 rt11 rt12 rt13 rt16 rt18 rt20 rt23 rt27 rt33 rt39 rt45 rt51 rt57 rt63 rt68 rt69 rt70 rt72 rt74 rt79 k_1 mod1 impv3 m6 arg2 call8 arg1 arg0 a15 mp17 a22 g24 call26 g30 call32 g36 call38 g42 call44 g48 call50 g54 call56 g60 call62 a67 mp71 a76 res77 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hlz_4 hif_5 hp_6 hgm_7 hcall_0 hp_11 hp_12 hp_13 hsa_14 hsa_15 hsa_16 hsa_17 hga_18 hsa_19 hp_20 hsa_22 hga_23 hsa_24 hlg_25 hcall_1 hp_29 htr_30 hlg_31 hcall_2 hp_35 htr_36 hlg_37 hcall_3 hp_41 htr_42 hlg_43 hcall_4 hp_47 htr_48 hlg_49 hcall_5 hp_53 htr_54 hlg_55 hcall_6 hp_59 htr_60 hlg_61 hcall_7 hp_65 htr_66 hga_67 hsa_68 hsa_69 hsa_70 hp_71 hsa_73 hga_74 hbo_75 hsa_76
  let rt5 := rt4
  let rt14 := rt13
  let rt19 := rt18
  let rt21 := rt20
  let rt25 := rt23
  let rt29 := rt27
  let rt31 := rt29
  let rt35 := rt33
  let rt37 := rt35
  let rt41 := rt39
  let rt43 := rt41
  let rt47 := rt45
  let rt49 := rt47
  let rt53 := rt51
  let rt55 := rt53
  let rt59 := rt57
  let rt61 := rt59
  let rt65 := rt63
  let rt66 := rt65
  let rt73 := rt72
  let rt75 := rt74
  let rt78 := rt75
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser___init___L1547_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt11 rt12 rt13 rt14 rt16 rt18 rt19 rt20 rt21 rt23 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt45 rt47 rt49 rt51 rt53 rt55 rt57 rt59 rt61 rt63 rt65 rt66 rt68 rt69 rt70 rt72 rt73 rt74 rt75 rt78 rt79 k_1 mod1 impv3 m6 .null arg2 call8 arg1 arg0 a15 mp17 a22 g24 call26 g30 call32 g36 call38 g42 call44 g48 call50 g54 call56 g60 call62 a67 mp71 a76 res77
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_4) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_5) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) hp_20 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_22) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_24) (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) (concrete_loadGlobal_of_read _ _ _ _ hlg_31) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_35 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_36) (concrete_loadGlobal_of_read _ _ _ _ hlg_37) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_41 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_42) (concrete_loadGlobal_of_read _ _ _ _ hlg_43) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_47 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_48) (concrete_loadGlobal_of_read _ _ _ _ hlg_49) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_53 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_54) (concrete_loadGlobal_of_read _ _ _ _ hlg_55) (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_59 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_60) (concrete_loadGlobal_of_read _ _ _ _ hlg_61) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_65 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_66) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_67) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_68) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_69) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_70) hp_71 (fun e => concrete_dictFromItems_nil e _ _) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_73) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_74) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_75) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_76)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_0 : Val) (k_2 : Val) (arg1 : Val) (res1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__default_L1683_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (arg1) (k_0) (res1)) →
    (2 < f.fast.size) →
    (ConcreteCompare 88 (res1) (.str "&") (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 12) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P f rt k_0 k_2 arg1 res1 h0 hc hip hst hown hrec hexc hp_0 hbo_1 hp_2 hcm_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__default_L1683_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_0 k_2 arg1 res1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_1) hp_2 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (k_3 : Val) (k_6 : Val) (k_7 : Val) (k_10 : Val) (k_11 : Val) (k_13 : Val) (k_15 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__setevents_L1592_code k_1 k_3 k_6 k_7 k_10 k_11 k_13 k_15)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_parser" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_1 k_3 k_6 k_7 k_10 k_11 k_13 k_15 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__setevents_L1592_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 k_3 k_6 k_7 k_10 k_11 k_13 k_15 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (call3 : Val) (mp5 : Val) (arg2 : Val) (a11 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__start_L1668_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fixname" (a2)) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (a2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt6) (arg2) false) →
    (ConcreteAttrRead2 (rt6) (arg0) "target" (a11)) →
    (ConcreteMethodRead (rt6) (a11) "start" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [call3, mp5])) ([]) (rt6) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt4 rt6 rt16 arg0 a2 arg1 call3 mp5 arg2 a11 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hcall_0 hp_8 hp_9 hp_10 hp_12 htr_13 hga_14 hgm_15 hcall_1 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser__start_L1668_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt10 rt12 rt16 arg0 a2 arg1 call3 mp5 arg2 a11 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 hp_10 (fun e => concrete_dictFromItems_nil e _ _) hp_12 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_13) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt13 : Rt) (rt14 : Rt) (rt15 : Rt) (rt16 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser_close_L1721_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "parser" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "Parse" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bytes [], .bool true])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead2 (rt7) (arg0) "target" (a9)) →
    (ConcreteAttrRead2 (rt7) (a9) "close" (a11)) →
    (2 < f.fast.size) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [])) ([]) (rt7) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtDelAttr ext (arg0) "parser" (rt13) (rt14)) →
    (ConcreteExtDelAttr ext (arg0) "_parser" (rt14) (rt15)) →
    (ConcreteExtDelAttr ext (arg0) "target" (rt15) (rt16)) →
    (ConcreteExtDelAttr ext (arg0) "_target" (rt16) (rt17)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call12) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt7 rt13 rt14 rt15 rt16 rt17 arg0 a2 m4 call6 a9 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hga_7 hga_8 hp_9 hcall_1 hp_13 hda_14 hda_15 hda_16 hda_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser_close_L1721_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt13 rt14 rt15 rt16 rt17 arg0 a2 m4 .null call6 a9 a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_14) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_15) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_16) (fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx hda_17)

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt21 : Rt) (rt28 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (m11 : Val) (call13 : Val) (a16 : Val) (m18 : Val) (call20 : Val) (a23 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser_flush_L1738_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "parser" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "GetReparseDeferralEnabled" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "parser" (a9)) →
    (ConcreteMethodRead (rt7) (a9) "SetReparseDeferralEnabled" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [.bool false])) ([]) (rt7) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteAttrRead2 (rt14) (arg0) "parser" (a16)) →
    (ConcreteMethodRead (rt14) (a16) "Parse" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [.bytes [], .bool false])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteAttrRead2 (rt21) (arg0) "parser" (a23)) →
    (ConcreteMethodRead (rt21) (a23) "SetReparseDeferralEnabled" (m25)) →
    (ConcreteExtCall2 ext (m25) ((withSelf (.null) [call6])) ([]) (rt21) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt7 rt14 rt21 rt28 arg0 a2 m4 call6 a9 m11 call13 a16 m18 call20 a23 m25 call27 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgm_9 hcall_1 hp_13 hga_14 hgm_15 hcall_2 hp_19 hga_20 hgm_21 hcall_3 hp_25
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt10 := rt8
  let rt15 := rt14
  let rt17 := rt15
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_XMLParser_flush_L1738_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 rt22 rt24 rt28 arg0 a2 m4 .null call6 a9 m11 .null call13 a16 m18 .null call20 a23 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_14) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py___getattr___L2105_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "VERSION") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "VERSION", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "1.3.0") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py___getattr___L2105_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__escape_attrib_L1046_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "&") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "<") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str ">") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\"") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\r") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\n") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\t") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 33) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hct_1 hct_2 hct_3 hct_4 hct_5 hct_6 hct_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__escape_attrib_L1046_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_1) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_7)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__escape_attrib_c14n_L2065_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "&") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "<") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\"") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\t") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\n") false) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (.str "\r") false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 29) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P f rt arg0 h0 hc hip hst hown hrec hexc hp_0 hct_1 hct_2 hct_3 hct_4 hct_5 hct_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__escape_attrib_c14n_L2065_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 rt6 rt8 rt10 rt12 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_1) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_3) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_4) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_5) (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_6)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_3 : Val) (k_4 : Val) (arg1 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (arg0 : Val) (res7 : Val) (call9 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__serialize_html_L923_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tag" (a2)) →
    (5 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "text" (a4)) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Comment" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<!--%s-->") (a4) (res7)) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg1) "tail" (a12)) →
    (ConcreteTruthy (rt10) (a12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt10 k_3 k_4 arg1 a2 a4 g5 arg0 res7 call9 a12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hlg_6 hp_7 hbo_8 hcall_0 hp_12 hga_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__serialize_html_L923_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt11 rt14 k_3 k_4 arg1 a2 a4 g5 arg0 res7 call9 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (k_2 : Val) (k_4 : Val) (k_5 : Val) (arg1 : Val) (a2 : Val) (a4 : Val) (g5 : Val) (arg0 : Val) (res7 : Val) (call9 : Val) (a12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__serialize_xml_L866_code k_2 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tag" (a2)) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "text" (a4)) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Comment" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<!--%s-->") (a4) (res7)) →
    (ConcreteExtCall2 ext (arg0) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrRead2 (rt10) (arg1) "tail" (a12)) →
    (ConcreteTruthy (rt10) (a12) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt10 k_2 k_4 k_5 arg1 a2 a4 g5 arg0 res7 call9 a12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hp_5 hlg_6 hp_7 hbo_8 hcall_0 hp_12 hga_13 htr_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt11 := rt10
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py__serialize_xml_L866_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt8 rt10 rt11 rt14 k_2 k_4 k_5 arg1 a2 a4 g5 arg0 res7 call9 a12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_14)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt9 : Rt) (rt17 : Rt) (k_3 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val) (g4 : Val) (arg0 : Val) (g6 : Val) (call8 : Val) (arg2 : Val) (g14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_indent_L1162_code k_3)) →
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
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } = rt1) →
    (1 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg3)) } = rt2) →
    (3 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg4)) } = rt3) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt3) f "isinstance" (g4)) →
    (ConcreteGlobalRead (rt3) f "ElementTree" (g6)) →
    (ConcreteExtCall2 ext (g4) ((withSelf (.null) [arg0, g6])) ([]) (rt3) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteTruthy (rt9) (call8) false) →
    (ConcreteCompare 18 (arg2) (Val.int 0) (.bool false)) →
    (ConcreteGlobalRead (rt9) f "len" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [arg0])) ([]) (rt9) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (ConcreteTruthy (rt17) (call16) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt1 rt2 rt3 rt9 rt17 k_3 arg1 arg3 arg4 g4 arg0 g6 call8 arg2 g14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hlg_11 hlg_12 hcall_0 hp_16 htr_17 hcm_18 hlg_19 hcall_1 hp_23 htr_24
  let rt5 := rt3
  let rt7 := rt5
  let rt11 := rt9
  let rt12 := rt11
  let rt15 := rt12
  let rt19 := rt17
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_indent_L1162_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt12 rt15 rt17 rt19 k_3 arg1 arg3 arg4 g4 arg0 g6 call8 arg2 g14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (concrete_loadGlobal_of_read _ _ _ _ hlg_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_24)

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt1 : Rt) (rt2 : Rt) (rt3 : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (k_1 : Val) (k_4 : Val) (k_5 : Val) (arg0 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (arg9 : Val) (ev6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_iterparse_L1230_code k_1 k_4 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[6]? = some arg6) →
    (f.fast[7]? = some arg7) →
    (f.fast[8]? = some arg8) →
    (f.fast[9]? = some arg9) →
    ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } = rt1) →
    (0 < f.fast.size) →
    ({ (rt1) with heap := (rt1).heap.push (.cell (arg6)) } = rt2) →
    (6 < f.fast.size) →
    ({ (rt2) with heap := (rt2).heap.push (.cell (arg7)) } = rt3) →
    (7 < f.fast.size) →
    ({ (rt3) with heap := (rt3).heap.push (.cell (arg8)) } = rt4) →
    (8 < f.fast.size) →
    ({ (rt4) with heap := (rt4).heap.push (.cell (arg9)) } = rt5) →
    (9 < f.fast.size) →
    (ConcreteGlobalMiss (rt5) (rt7) f "XMLPullParser" (ev6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .error (.exc (ev6)) (excFinalRt P { f with instrPtr := 7 } (ev6) (rt7))
private theorem b_27_thm : b_27_spec := by
  intro P f rt rt1 rt2 rt3 rt4 rt5 rt7 k_1 k_4 k_5 arg0 arg6 arg7 arg8 arg9 ev6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 hlge_15
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_iterparse_L1230_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt2 rt3 rt4 rt5 rt7 k_1 k_4 k_5 arg0 arg6 arg7 arg8 arg9 ev6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hp_9 hp_10 hp_11 hp_12 hp_13 hp_14 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_15)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (rt18 : Rt) (rt23 : Rt) (k_2 : Val) (arg1 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g9 : Val) (arg0 : Val) (call11 : Val) (m14 : Val) (arg3 : Val) (arg4 : Val) (arg2 : Val) (arg5 : Val) (callkw17 : Val) (m20 : Val) (call22 : Val) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_tostring_L1089_code k_2)) →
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
    (ConcreteCompare 88 (arg1) (.str "unicode") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "BytesIO" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteGlobalRead (rt8) f "ElementTree" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (call11) "write" (m14)) →
    (kwNames (k_2) (rt12) = .ok kw16 (rt12)) →
    (ConcreteExtCall2 ext (m14) ((withSelf (.null) [call7, arg1, arg3, arg4, arg2, arg5])) (kw16) (rt12) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    (ConcreteMethodRead (rt18) (call7) "getvalue" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt8 rt12 rt18 rt23 k_2 arg1 g3 a6 call7 g9 arg0 call11 m14 arg3 arg4 arg2 arg5 callkw17 m20 call22 kw16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hcm_6 hlg_7 hga_8 hcall_0 hp_12 hp_13 hlg_14 hcall_1 hp_18 hgm_19 hp_20 hcall_2 hp_24 hgm_25 hcall_3 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt10 := rt8
  let rt13 := rt12
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_etree_ElementTree_py_tostring_L1089_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt10 rt12 rt13 rt18 rt19 rt23 k_2 arg1 g3 a6 call7 g9 arg0 call11 m14 .null arg3 arg4 arg2 arg5 callkw17 m20 .null call22 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt11 : Rt) (rt16 : Rt) (rt20 : Rt) (rt26 : Rt) (rt36 : Rt) (rt38 : Rt) (rt43 : Rt) (mod1 : Val) (arg2 : Val) (g3 : Val) (call5 : Val) (m8 : Val) (arg1 : Val) (call10 : Val) (m13 : Val) (call15 : Val) (g17 : Val) (call19 : Val) (g21 : Val) (arg0 : Val) (g23 : Val) (call25 : Val) (m30 : Val) (m33 : Val) (call35 : Val) (call37 : Val) (m40 : Val) (call42 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax___init___py_parseString_L40_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "io" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (3 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalRead (rt2) f "make_parser" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt6) (call5) "setContentHandler" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteMethodRead (rt11) (call5) "setErrorHandler" (m13)) →
    (ConcreteExtCall2 ext (m13) ((withSelf (.null) [arg2])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteGlobalRead (rt16) f "InputSource" (g17)) →
    (ConcreteExtCall2 ext (g17) ((withSelf (.null) [])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "isinstance" (g21)) →
    (ConcreteGlobalRead (rt20) f "str" (g23)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg0, g23])) ([]) (rt20) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteMethodRead (rt26) (call19) "setByteStream" (m30)) →
    (ConcreteMethodRead (rt26) (mod1) "BytesIO" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [arg0])) ([]) (rt26) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [call35])) ([]) (rt36) (rt38) (call37)) →
    (rt38.pendingExc = .null) →
    (ConcreteMethodRead (rt38) (call5) "parse" (m40)) →
    (ConcreteExtCall2 ext (m40) ((withSelf (.null) [call19])) ([]) (rt38) (rt43) (call42)) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 45) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt2 rt6 rt11 rt16 rt20 rt26 rt36 rt38 rt43 mod1 arg2 g3 call5 m8 arg1 call10 m13 call15 g17 call19 g21 arg0 g23 call25 m30 m33 call35 call37 m40 call42 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 him_3 hp_4 hp_5 hlg_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16 hgm_17 hcall_2 hp_21 hlg_22 hcall_3 hp_26 hp_27 hlg_28 hlg_29 hcall_4 hp_33 htr_34 hgm_35 hgm_36 hcall_5 hp_40 hcall_6 hp_44 hgm_45 hcall_7 hp_49
  let rt4 := rt2
  let rt7 := rt6
  let rt12 := rt11
  let rt18 := rt16
  let rt22 := rt20
  let rt24 := rt22
  let rt28 := rt26
  let rt29 := rt28
  let rt32 := rt29
  let rt39 := rt38
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax___init___py_parseString_L40_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt12 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt36 rt38 rt39 rt43 mod1 arg2 g3 call5 m8 .null arg1 call10 m13 .null call15 g17 call19 g21 arg0 g23 call25 m30 .null m33 .null call35 call37 m40 .null call42
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_3 fr)) hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 (concrete_loadGlobal_of_read _ _ _ _ hlg_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27 (concrete_loadGlobal_of_read _ _ _ _ hlg_28) (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_34) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_36) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_40 (concreteExtCall2_methodParts hcall_6 _) (concreteExtCall2_isFunction hcall_6 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_6) hp_44 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_45) (concreteExtCall2_methodParts hcall_7 _) (concreteExtCall2_isFunction hcall_7 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_7) hp_49

private def b_30_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt17 : Rt) (rt19 : Rt) (rt21 : Rt) (rt25 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (a23 : Val) (cv16 : String) (cv18 : String) (cv20 : String) (cv24 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax__exceptions_py_SAXParseException___str___L85_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getSystemId" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    ((call4 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt5) (arg0) "getLineNumber" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    ((call9 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt10) (arg0) "getColumnNumber" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call14 : Val) ≠ Val.none) →
    (ConcreteExtStr ext (call4) (rt15) (rt17) (.str cv16)) →
    (ConcreteExtStr ext (call9) (rt17) (rt19) (.str cv18)) →
    (ConcreteExtStr ext (call14) (rt19) (rt21) (.str cv20)) →
    (ConcreteAttrRead2 (rt21) (arg0) "_msg" (a23)) →
    (ConcreteExtStr ext (a23) (rt21) (rt25) (.str cv24)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 38) f none rt = .ok (.str (String.join (([Val.str cv16, Val.str ":", Val.str cv18, Val.str ":", Val.str cv20, Val.str ": ", Val.str cv24] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P ext f rt rt5 rt10 rt15 rt17 rt19 rt21 rt25 arg0 m2 call4 m7 call9 m12 call14 a23 cv16 cv18 cv20 cv24 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hp_14 hgm_15 hcall_2 hp_19 hp_20 hp_21 hst_22 hst_23 hst_24 hga_25 hst_26
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt22 := rt21
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax__exceptions_py_SAXParseException___str___L85_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt19 rt21 rt22 rt25 arg0 m2 .null call4 m7 .null call9 m12 .null call14 a23 cv16 cv18 cv20 cv24
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 hp_14 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 hp_21 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_22) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_23) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_26)

private def b_31_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (rt18 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val) (arg0 : Val) (a13 : Val) (m15 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_end_element_ns_L378_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "split" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "len" (g6)) →
    (ConcreteExtCall2 ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteCompare 88 (call8) (Val.int 1) (.bool true)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt9 with heap := (rt9).heap.push (.tuple ([.none, arg1] : List Val).toArray) }) (arg0) "_cont_handler" (a13)) →
    (ConcreteMethodRead ({ rt9 with heap := (rt9).heap.push (.tuple ([.none, arg1] : List Val).toArray) }) (a13) "endElementNS" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [.ref (rt9).heap.size, .none])) ([]) ({ rt9 with heap := (rt9).heap.push (.tuple ([.none, arg1] : List Val).toArray) }) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P ext f rt rt5 rt9 rt18 arg1 m2 call4 g6 call8 arg0 a13 m15 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hlg_8 hcall_1 hp_12 hcm_13 hp_14 hga_15 hgm_16 hcall_2 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt10 := rt9
  let rt12 := { rt10 with heap := (rt10).heap.push (.tuple ([.none, arg1] : List Val).toArray) }
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_end_element_ns_L378_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 rt10 rt12 rt14 rt18 arg1 m2 .null call4 g6 call8 arg0 a13 m15 .null call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_13) hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g1 : Val) (arg0 : Val) (a6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_getFeature_L122_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "feature_namespaces" (g1)) →
    (ConcreteCompare 88 (arg1) (g1) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_namespaces" (a6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a6) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt arg1 g1 arg0 a6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hga_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_getFeature_L122_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 arg1 g1 arg0 a6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (g1 : Val) (a4 : Val) (arg0 : Val) (a8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_getProperty_L164_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "handler" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "property_lexical_handler" (a4)) →
    (ConcreteCompare 88 (arg1) (a4) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_lex_handler_prop" (a8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 10) f none rt = .ok (a8) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg1 g1 a4 arg0 a8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hcm_4 hga_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_getProperty_L164_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 arg1 g1 a4 arg0 a8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (rt20 : Rt) (rt21 : Rt) (rt26 : Rt) (rt31 : Rt) (rt36 : Rt) (rt41 : Rt) (rt46 : Rt) (rt51 : Rt) (rt56 : Rt) (rt57 : Rt) (rt66 : Rt) (rt71 : Rt) (rt82 : Rt) (rt83 : Rt) (rt84 : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (g5 : Val) (a8 : Val) (a10 : Val) (m12 : Val) (call14 : Val) (a17 : Val) (callkw19 : Val) (a23 : Val) (a25 : Val) (a28 : Val) (a30 : Val) (m33 : Val) (call35 : Val) (a38 : Val) (a40 : Val) (a43 : Val) (a45 : Val) (a48 : Val) (a50 : Val) (a53 : Val) (a55 : Val) (a59 : Val) (a63 : Val) (a65 : Val) (a68 : Val) (a70 : Val) (a73 : Val) (m75 : Val) (g77 : Val) (a80 : Val) (call81 : Val) (kw18 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_reset_L282_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_namespaces" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "expat" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "ParserCreate" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_source" (a10)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "getEncoding" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteAttrRead2 (rt15) (arg0) "_interning" (a17)) →
    (kwNames (k_1) (rt15) = .ok kw18 (rt15)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [call14, a17])) (kw18) (rt15) (rt20) (callkw19)) →
    (rt20.pendingExc = .null) →
    (ConcreteAttrWrite (rt20) (rt21) (arg0) "_parser" (callkw19)) →
    (ConcreteAttrRead2 (rt21) (arg0) "start_element" (a23)) →
    (ConcreteAttrRead2 (rt21) (arg0) "_parser" (a25)) →
    (ConcreteAttrWrite (rt21) (rt26) (a25) "StartElementHandler" (a23)) →
    (ConcreteAttrRead2 (rt26) (arg0) "end_element" (a28)) →
    (ConcreteAttrRead2 (rt26) (arg0) "_parser" (a30)) →
    (ConcreteAttrWrite (rt26) (rt31) (a30) "EndElementHandler" (a28)) →
    (ConcreteMethodRead (rt31) (arg0) "_reset_cont_handler" (m33)) →
    (ConcreteExtCall2 ext (m33) ((withSelf (.null) [])) ([]) (rt31) (rt36) (call35)) →
    (rt36.pendingExc = .null) →
    (ConcreteAttrRead2 (rt36) (arg0) "unparsed_entity_decl" (a38)) →
    (ConcreteAttrRead2 (rt36) (arg0) "_parser" (a40)) →
    (ConcreteAttrWrite (rt36) (rt41) (a40) "UnparsedEntityDeclHandler" (a38)) →
    (ConcreteAttrRead2 (rt41) (arg0) "notation_decl" (a43)) →
    (ConcreteAttrRead2 (rt41) (arg0) "_parser" (a45)) →
    (ConcreteAttrWrite (rt41) (rt46) (a45) "NotationDeclHandler" (a43)) →
    (ConcreteAttrRead2 (rt46) (arg0) "start_namespace_decl" (a48)) →
    (ConcreteAttrRead2 (rt46) (arg0) "_parser" (a50)) →
    (ConcreteAttrWrite (rt46) (rt51) (a50) "StartNamespaceDeclHandler" (a48)) →
    (ConcreteAttrRead2 (rt51) (arg0) "end_namespace_decl" (a53)) →
    (ConcreteAttrRead2 (rt51) (arg0) "_parser" (a55)) →
    (ConcreteAttrWrite (rt51) (rt56) (a55) "EndNamespaceDeclHandler" (a53)) →
    (ConcreteAttrWrite (rt56) (rt57) (arg0) "_decl_handler_prop" (.none)) →
    (ConcreteAttrRead2 (rt57) (arg0) "_lex_handler_prop" (a59)) →
    (ConcreteTruthy (rt57) (a59) false) →
    (ConcreteAttrRead2 (rt57) (arg0) "external_entity_ref" (a63)) →
    (ConcreteAttrRead2 (rt57) (arg0) "_parser" (a65)) →
    (ConcreteAttrWrite (rt57) (rt66) (a65) "ExternalEntityRefHandler" (a63)) →
    (ConcreteAttrRead2 (rt66) (arg0) "skipped_entity_handler" (a68)) →
    (ConcreteAttrRead2 (rt66) (arg0) "_parser" (a70)) →
    (ConcreteAttrWrite (rt66) (rt71) (a70) "SkippedEntityHandler" (a68)) →
    (ConcreteAttrRead2 (rt71) (arg0) "_parser" (a73)) →
    (ConcreteMethodRead (rt71) (a73) "SetParamEntityParsing" (m75)) →
    (ConcreteGlobalRead (rt71) f "expat" (g77)) →
    (ConcreteAttrRead2 (rt71) (g77) "XML_PARAM_ENTITY_PARSING_UNLESS_STANDALONE" (a80)) →
    (ConcreteExtCall2 ext (m75) ((withSelf (.null) [a80])) ([]) (rt71) (rt82) (call81)) →
    (rt82.pendingExc = .null) →
    (ConcreteAttrWrite (rt82) (rt83) (arg0) "_parsing" (.bool false)) →
    (ConcreteAttrWrite ({ rt83 with heap := (rt83).heap.push (.list ([] : List Val).toArray) }) (rt84) (arg0) "_entity_stack" (.ref (rt83).heap.size)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 86) f none rt = .ok (.none) { rt84 with pyRecursionRemaining := (rt84).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt15 rt20 rt21 rt26 rt31 rt36 rt41 rt46 rt51 rt56 rt57 rt66 rt71 rt82 rt83 rt84 k_1 arg0 a2 g5 a8 a10 m12 call14 a17 callkw19 a23 a25 a28 a30 m33 call35 a38 a40 a43 a45 a48 a50 a53 a55 a59 a63 a65 a68 a70 a73 m75 g77 a80 call81 kw18 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2 hlg_3 hga_4 hga_5 hgm_6 hcall_0 hp_10 hga_11 hp_12 hcall_1 hp_16 hsa_17 hga_18 hga_19 hsa_20 hga_21 hga_22 hsa_23 hgm_24 hcall_2 hp_28 hga_29 hga_30 hsa_31 hga_32 hga_33 hsa_34 hga_35 hga_36 hsa_37 hga_38 hga_39 hsa_40 hsa_41 hga_42 htr_43 hga_44 hga_45 hsa_46 hga_47 hga_48 hsa_49 hga_50 hgm_51 hlg_52 hga_53 hcall_3 hp_57 hsa_58 hsa_59
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  let rt9 := rt7
  let rt11 := rt9
  let rt16 := rt15
  let rt22 := rt21
  let rt24 := rt22
  let rt27 := rt26
  let rt29 := rt27
  let rt32 := rt31
  let rt37 := rt36
  let rt39 := rt37
  let rt42 := rt41
  let rt44 := rt42
  let rt47 := rt46
  let rt49 := rt47
  let rt52 := rt51
  let rt54 := rt52
  let rt58 := rt57
  let rt61 := rt58
  let rt62 := rt61
  let rt64 := rt62
  let rt67 := rt66
  let rt69 := rt67
  let rt72 := rt71
  let rt74 := rt72
  let rt78 := rt74
  let rt79 := rt78
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_reset_L282_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt9 rt11 rt15 rt16 rt20 rt21 rt22 rt24 rt26 rt27 rt29 rt31 rt32 rt36 rt37 rt39 rt41 rt42 rt44 rt46 rt47 rt49 rt51 rt52 rt54 rt56 rt57 rt58 rt61 rt62 rt64 rt66 rt67 rt69 rt71 rt72 rt74 rt78 rt79 rt82 rt83 rt84 k_1 arg0 a2 g5 a8 a10 m12 .null call14 a17 callkw19 a23 a25 a28 a30 m33 .null call35 a38 a40 a43 a45 a48 a50 a53 a55 a59 a63 a65 a68 a70 a73 m75 .null g77 a80 call81 kw18
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_29) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_30) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_31) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_32) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_33) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_34) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_35) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_36) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_37) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_40) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_41) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_44) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_45) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_46) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_47) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_48) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_51) (concrete_loadGlobal_of_read _ _ _ _ hlg_52) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_53) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_57 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_58) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_59)

private def b_35_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (g5 : Val) (arg2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_setFeature_L134_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parsing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "feature_namespaces" (g5)) →
    (ConcreteCompare 88 (arg1) (g5) (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (arg0) "_namespaces" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P f rt rt9 arg0 a2 arg1 g5 arg2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hlg_5 hcm_6 hsa_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_setFeature_L134_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt6 rt7 rt9 arg0 a2 arg1 g5 arg2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_7)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt11 : Rt) (arg1 : Val) (g1 : Val) (a4 : Val) (g7 : Val) (arg2 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_setProperty_L182_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "handler" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "property_lexical_handler" (a4)) →
    (ConcreteCompare 88 (arg1) (a4) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "property_interning_dict" (g7)) →
    (ConcreteCompare 88 (arg1) (g7) (.bool true)) →
    (ConcreteAttrWrite ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (arg0) "_interning" (arg2)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt11 arg1 g1 a4 g7 arg2 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hcm_5 hlg_6 hcm_7 hsa_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_setProperty_L182_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt8 rt9 rt11 arg1 g1 a4 g7 arg2 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_7) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_8)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_start_element_ns_L344_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py_ExpatParser_start_element_ns_L344_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py___getattr___L447_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "version") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "version", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "0.20") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_expatreader_py___getattr___L447_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt9 : Rt) (k_1 : Val) (k_2 : Val) (k_6 : Val) (arg0 : Val) (mod3 : Val) (impv5 : Val) (callkw8 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_handler_py___getattr___L388_code k_1 k_2 k_6)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteCompare 88 (arg0) (.str "version") (.bool true)) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (mod3)) →
    (ConcreteExtIsLazyImport ext (mod3) (rt4) (rt4) false) →
    (ConcreteExtImportFrom ext (mod3) "_deprecated" (rt4) (rt6) (impv5)) →
    (1 < f.fast.size) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (ConcreteExtCall2 ext (impv5) ((withSelf (.null) [.str "version", k_6])) (kw7) (rt6) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str "2.0beta") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7 h0 hc hip hst hown hrec hexc hp_0 hcm_1 him_2 hlz_3 hif_4 hp_5 hp_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_handler_py___getattr___L388_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt9 k_1 k_2 k_6 arg0 mod3 impv5 callkw8 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_1) (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_saxutils_py_XMLGenerator_startElementNS_L184_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_finish_pending_start_element" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_40_thm : b_40_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_saxutils_py_XMLGenerator_startElementNS_L184_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (rt22 : Rt) (rt29 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (a6 : Val) (call7 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (g19 : Val) (call21 : Val) (m26 : Val) (call28 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_saxutils_py_prepare_input_source_L339_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "PathLike" (a6)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteGlobalRead (rt8) f "str" (g13)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, g13])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteGlobalRead (rt16) f "hasattr" (g19)) →
    (ConcreteExtCall2 ext (g19) ((withSelf (.null) [arg0, .str "read"])) ([]) (rt16) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteTruthy (rt22) (call21) false) →
    (ConcreteMethodRead (rt22) (arg0) "getCharacterStream" (m26)) →
    (ConcreteExtCall2 ext (m26) ((withSelf (.null) [])) ([]) (rt22) (rt29) (call28)) →
    (rt29.pendingExc = .null) →
    ((call28 : Val) ≠ Val.none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (arg0) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt8 rt16 rt22 rt29 g1 arg0 g3 a6 call7 g11 g13 call15 g19 call21 m26 call28 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 htr_8 hlg_9 hlg_10 hcall_1 hp_14 htr_15 hlg_16 hcall_2 hp_20 htr_21 hgm_22 hcall_3 hp_26 hp_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt24 := rt22
  let rt25 := rt24
  have hw := (PyLean.Bytecode.Wave22bu.w22bu_Lib_xml_sax_saxutils_py_prepare_input_source_L339_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt29 g1 arg0 g3 a6 call7 g11 g13 call15 g19 call21 m26 .null call28
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_15) (concrete_loadGlobal_of_read _ _ _ _ hlg_16) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_20 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_21) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_22) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_26 hp_27

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getNameByQName_L356_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_qnames" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_42_thm : b_42_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getNameByQName_L356_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getValueByQName_L349_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_qnames" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_AttributesNSImpl_getValueByQName_L349_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (rt19 : Rt) (rt26 : Rt) (rt33 : Rt) (k_1 : Val) (mod1 : Val) (impv3 : Val) (m6 : Val) (arg1 : Val) (call8 : Val) (arg0 : Val) (m11 : Val) (call13 : Val) (m16 : Val) (call18 : Val) (m21 : Val) (a24 : Val) (call25 : Val) (m30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_IncrementalParser_parse_L115_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "" (k_1) (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (ConcreteExtIsLazyImport ext (mod1) (rt2) (rt2) false) →
    (ConcreteExtImportFrom ext (mod1) "saxutils" (rt2) (rt4) (impv3)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (impv3) "prepare_input_source" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [arg1])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt9) (arg0) "prepareParser" (m11)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [call8])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (ConcreteMethodRead (rt14) (call8) "getCharacterStream" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    ((call18 : Val) ≠ Val.none) →
    (ConcreteMethodRead (rt19) (call18) "read" (m21)) →
    (ConcreteAttrRead2 (rt19) (arg0) "_bufsize" (a24)) →
    (ConcreteExtCall2 ext (m21) ((withSelf (.null) [a24])) ([]) (rt19) (rt26) (call25)) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteTruthy (rt26) (call25) false) →
    (ConcreteMethodRead (rt26) (arg0) "close" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [])) ([]) (rt26) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 39) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt2 rt4 rt9 rt14 rt19 rt26 rt33 k_1 mod1 impv3 m6 arg1 call8 arg0 m11 call13 m16 call18 m21 a24 call25 m30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hlz_3 hif_4 hp_5 hgm_6 hcall_0 hp_10 hp_11 hgm_12 hcall_1 hp_16 hgm_17 hcall_2 hp_21 hp_22 hp_23 hgm_24 hga_25 hcall_3 hp_29 hp_30 htr_31 hgm_32 hcall_4 hp_36
  let rt5 := rt4
  let rt10 := rt9
  let rt15 := rt14
  let rt20 := rt19
  let rt23 := rt20
  let rt28 := rt26
  let rt29 := rt28
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py_IncrementalParser_parse_L115_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 rt15 rt19 rt20 rt23 rt26 rt28 rt29 rt33 k_1 mod1 impv3 m6 .null arg1 call8 arg0 m11 .null call13 m16 .null call18 m21 .null a24 call25 m30 .null call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) (concreteOMExt2_isLazyImport_of_ext P ext hlz_3) (fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx hif_4) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_25) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_29 hp_30 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_31) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_32) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_36

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (g1 : Val) (call3 : Val) (g5 : Val) (call7 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py__test_L373_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "XMLReader" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "IncrementalParser" (g5)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteGlobalRead (rt8) f "Locator" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [])) ([]) (rt8) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt4 rt8 rt12 g1 call3 g5 call7 g9 call11 h0 hc hip hst hown hrec hexc hlg_0 hcall_0 hp_4 hlg_5 hcall_1 hp_9 hlg_10 hcall_2 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xml_sax_xmlreader_py__test_L373_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 call3 g5 call7 g9 call11
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_read _ _ _ _ hlg_0) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_14

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (res7 : Val) (arg2 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller___dump_L494_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "dispatch" (a2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteBinOp2 (rt6) 26 (a2) (call5) (res7)) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (res7) ((withSelf (.null) [arg0, arg1, arg2])) ([]) (rt6) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 18) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt6 rt10 arg0 a2 g3 arg1 call5 res7 arg2 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hlg_4 hcall_0 hp_8 hbo_9 hp_10 hcall_1 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller___dump_L494_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 arg0 a2 g3 arg1 call5 res7 arg2 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_14

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt8 : Rt) (arg2 : Val) (call1 : Val) (arg1 : Val) (call5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_bool_L518_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><boolean>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteTruthy (rt2) (arg1) false) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "0"])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</boolean></value>\n"])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt2 rt6 rt8 arg2 call1 arg1 call5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 htr_6 hcall_1 hp_10 hcall_2 hp_14
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_bool_L518_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 arg2 call1 arg1 call5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_14

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (arg2 : Val) (call1 : Val) (g3 : Val) (a6 : Val) (arg1 : Val) (call7 : Val) (m10 : Val) (call12 : Val) (call14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_bytes_L547_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><base64>\n"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteGlobalRead (rt2) f "base64" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "encodebytes" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg1])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt8) (call7) "decode" (m10)) →
    (ConcreteExtCall2 ext (m10) ((withSelf (.null) [.str "ascii"])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</base64></value>\n"])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt2 rt8 rt13 rt15 rt17 arg2 call1 g3 a6 arg1 call7 m10 call12 call14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hlg_6 hga_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17 hcall_3 hp_21 hcall_4 hp_25
  let rt4 := rt2
  let rt5 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_bytes_L547_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt9 rt13 rt15 rt17 arg2 call1 g3 a6 arg1 call7 m10 .null call12 call14 call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_17 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_21 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_25

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt8 : Rt) (rt10 : Rt) (arg2 : Val) (call1 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_datetime_L587_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><dateTime.iso8601>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteGlobalRead (rt2) f "_strftime" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</dateTime.iso8601></value>\n"])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt2 rt6 rt8 rt10 arg2 call1 g3 arg1 call5 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hlg_6 hcall_1 hp_10 hcall_2 hp_14 hcall_3 hp_18
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_datetime_L587_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 arg2 call1 g3 arg1 call5 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_14 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_18

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt6 : Rt) (rt8 : Rt) (rt10 : Rt) (arg2 : Val) (call1 : Val) (g3 : Val) (arg1 : Val) (call5 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_double_L535_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><double>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteGlobalRead (rt2) f "repr" (g3)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg1])) ([]) (rt2) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [call5])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</double></value>\n"])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt2 rt6 rt8 rt10 arg2 call1 g3 arg1 call5 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcall_0 hp_5 hlg_6 hcall_1 hp_10 hcall_2 hp_14 hcall_3 hp_18
  let rt4 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_double_L535_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 arg2 call1 g3 arg1 call5 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_14 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_18

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt10 : Rt) (rt16 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (arg1 : Val) (g1 : Val) (g5 : Val) (arg2 : Val) (call9 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (call17 : Val) (call19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_long_L524_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MAXINT" (g1)) →
    (ConcreteCompare 148 (arg1) (g1) (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "MININT" (g5)) →
    (ConcreteCompare 18 (arg1) (g5) (.bool false)) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><int>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteGlobalRead (rt10) f "str" (g11)) →
    (ConcreteGlobalRead (rt10) f "int" (g13)) →
    (ConcreteExtCall2 ext (g13) ((withSelf (.null) [arg1])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [call15])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [call17])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</int></value>\n"])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt10 rt16 rt18 rt20 rt22 arg1 g1 g5 arg2 call9 g11 g13 call15 call17 call19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcm_3 hlg_4 hcm_5 hcall_0 hp_9 hlg_10 hlg_11 hcall_1 hp_15 hcall_2 hp_19 hcall_3 hp_23 hcall_4 hp_27
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt7 := rt6
  let rt12 := rt10
  let rt14 := rt12
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_long_L524_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt20 rt22 arg1 g1 g5 arg2 call9 g11 g13 call15 call17 call19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_23 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_27

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_struct_L569_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "id" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_52_thm : b_52_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_struct_L569_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (arg2 : Val) (call1 : Val) (arg3 : Val) (arg1 : Val) (call3 : Val) (call5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_unicode_L541_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "<value><string>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (call1)) →
    (rt2.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg3) ((withSelf (.null) [arg1])) ([]) (rt2) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [call3])) ([]) (rt4) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtCall2 ext (arg2) ((withSelf (.null) [.str "</string></value>\n"])) ([]) (rt6) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 22) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt2 rt4 rt6 rt8 arg2 call1 arg3 arg1 call3 call5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hcall_0 hp_6 hcall_1 hp_10 hcall_2 hp_14 hcall_3 hp_18
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dump_unicode_L541_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 arg2 call1 arg3 arg1 call3 call5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_10 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_14 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_18

private def b_54_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dumps_L467_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_54_thm : b_54_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Marshaller_dumps_L467_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (k_0 : Val) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_SafeTransport___init___L1333_code k_0)) →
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
private theorem b_55_thm : b_55_spec := by
  intro P f rt rt4 k_0 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_SafeTransport___init___L1333_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 k_0 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val) (a6 : Val) (res7 : Val) (a12 : Val) (res13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_SafeTransport_make_connection_L1342_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_connection" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_connection" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a6) (Val.int 0) (res7)) →
    (ConcreteCompare 88 (arg1) (res7) (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_connection" (a12)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 (a12) (Val.int 1) (res13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (res13) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt arg0 a2 arg1 a6 res7 a12 res13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hbo_5 hcm_6 hga_7 hbo_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_SafeTransport_make_connection_L1342_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt9 rt11 rt14 arg0 a2 arg1 a6 res7 a12 res13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_3) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_6) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8)

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_ServerProxy___call___L1460_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "close") (.bool true)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ServerProxy__close" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt arg1 arg0 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_ServerProxy___call___L1460_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 arg1 arg0 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt16 : Rt) (rt30 : Rt) (rt34 : Rt) (k_0 : Val) (k_2 : Val) (g1 : Val) (arg2 : Val) (arg1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (callkw8 : Val) (m11 : Val) (a14 : Val) (call15 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (a25 : Val) (a27 : Val) (callkw29 : Val) (g31 : Val) (call33 : Val) (kw7 : List String) (kw28 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_ServerProxy___request_L1429_code k_0 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "dumps" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ServerProxy__encoding" (a4)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ServerProxy__allow_none" (a6)) →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw7 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg2, arg1, a4, a6])) (kw7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteMethodRead (rt9) (callkw8) "encode" (m11)) →
    (ConcreteAttrRead2 (rt9) (arg0) "_ServerProxy__encoding" (a14)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [a14, .str "xmlcharrefreplace"])) ([]) (rt9) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt16) (arg0) "_ServerProxy__transport" (a18)) →
    (ConcreteMethodRead (rt16) (a18) "request" (m20)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_ServerProxy__host" (a23)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_ServerProxy__handler" (a25)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_ServerProxy__verbose" (a27)) →
    (kwNames (k_2) (rt16) = .ok kw28 (rt16)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [a23, a25, call15, a27])) (kw28) (rt16) (rt30) (callkw29)) →
    (rt30.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteGlobalRead (rt30) f "len" (g31)) →
    (ConcreteExtCall2 ext (g31) ((withSelf (.null) [callkw29])) ([]) (rt30) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    (ConcreteCompare 88 (call33) (Val.int 1) (.bool false)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 37) f none rt = .ok (callkw29) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt9 rt16 rt30 rt34 k_0 k_2 g1 arg2 arg1 arg0 a4 a6 callkw8 m11 a14 call15 a18 m20 a23 a25 a27 callkw29 g31 call33 kw7 kw28 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hga_4 hga_5 hp_6 hcall_0 hp_10 hgm_11 hga_12 hcall_1 hp_16 hp_17 hga_18 hgm_19 hga_20 hga_21 hga_22 hp_23 hcall_2 hp_27 hp_28 hlg_29 hcall_3 hp_33 hcm_34
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  let rt13 := rt10
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt24 := rt22
  let rt26 := rt24
  let rt32 := rt30
  let rt35 := rt34
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_ServerProxy___request_L1429_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt9 rt10 rt13 rt16 rt17 rt19 rt22 rt24 rt26 rt30 rt32 rt34 rt35 k_0 k_2 g1 arg2 arg1 arg0 a4 a6 callkw8 m11 .null a14 call15 a18 m20 .null a23 a25 a27 callkw29 g31 call33 kw7 kw28
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 hp_17 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) hp_23 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 hp_28 (concrete_loadGlobal_of_read _ _ _ _ hlg_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_get_host_info_L1197_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "isinstance" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 rt5 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_2 hlge_3
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_get_host_info_L1197_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun e => concrete_dictFromItems_nil e _ _) hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_60_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_parse_response_L1303_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_60_thm : b_60_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_parse_response_L1303_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (rt20 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (a12 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_single_request_L1149_code)) →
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
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "send_request" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1, arg2, arg3, arg4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "getresponse" (m7)) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteAttrRead2 (rt10) (call9) "status" (a12)) →
    (ConcreteCompare 88 (a12) (Val.int 200) (.bool true)) →
    (ConcreteAttrWrite (rt10) (rt15) (arg0) "verbose" (arg4)) →
    (ConcreteMethodRead (rt15) (arg0) "parse_response" (m17)) →
    (ConcreteExtCall2 ext (m17) ((withSelf (.null) [call9])) ([]) (rt15) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt5 rt10 rt15 rt20 arg0 m2 arg1 arg2 arg3 arg4 call4 m7 call9 a12 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 hga_17 hcm_18 hsa_19 hgm_20 hcall_2 hp_24
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt13 := rt11
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Transport_single_request_L1149_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt10 rt11 rt13 rt15 rt16 rt20 arg0 m2 .null arg1 arg2 arg3 arg4 call4 m7 .null call9 a12 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_18) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt16 : Rt) (k_2 : Val) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (g11 : Val) (a14 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_close_L637_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_type" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_marks" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_type" (a8)) →
    (ConcreteCompare 88 (a8) (.str "fault") (.bool false)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_stack" (a14)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [a14])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt16 k_2 arg0 a2 a4 a8 g11 a14 call15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 htr_4 hga_5 hcm_6 hlg_7 hga_8 hcall_0 hp_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt12 := rt9
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_close_L637_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt16 k_2 arg0 a2 a4 a8 g11 a14 call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_data_L666_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_data" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "append" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_data_L666_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (rt15 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (a9 : Val) (sl10 : Val) (a13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_array_L747_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_marks" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "pop" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 (rt7) (arg0) "_stack" (a9)) →
    (ConcreteGetItem ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }) (a9) (.ref (rt7).heap.size) (sl10)) →
    (ConcreteAttrRead2 ({ { rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }).heap.push (.list ([sl10] : List Val).toArray) }) (arg0) "_stack" (a13)) →
    (ConcreteSetItem ({ { { rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }).heap.push (.list ([sl10] : List Val).toArray) } with heap := ({ { rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }).heap.push (.list ([sl10] : List Val).toArray) }).heap.push (.slice (call6) (.none) .none) }) (rt14) (a13) (.ref ({ { rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) } with heap := ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }).heap.push (.list ([sl10] : List Val).toArray) }).heap.size) (.ref ({ rt7 with heap := (rt7).heap.push (.slice (call6) (.none) .none) }).heap.size)) →
    (ConcreteAttrWrite (rt14) (rt15) (arg0) "_value" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt7 rt14 rt15 arg0 a2 m4 call6 a9 sl10 a13 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hga_8 hgi_9 hga_10 hsi_11 hsa_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  let rt11 := { rt8 with heap := (rt8).heap.push (.slice (call6) (.none) .none) }
  let rt12 := { rt11 with heap := (rt11).heap.push (.list ([sl10] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_array_L747_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 rt11 rt12 rt14 rt15 arg0 a2 m4 .null call6 a9 sl10 a13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_getItem_of_get P ext ctx _ _ _ _ hgi_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_11) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_12)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (rt8 : Rt) (arg1 : Val) (arg0 : Val) (m4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_boolean_L708_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompare 88 (arg1) (.str "0") (.bool true)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "append" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrWrite (rt7) (rt8) (arg0) "_value" (Val.int 0)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt7 rt8 arg1 arg0 m4 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hcm_2 hgm_3 hcall_0 hp_7 hsa_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_boolean_L708_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt7 rt8 arg1 arg0 m4 .null call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_8)

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_struct_L754_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_marks" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_66_thm : b_66_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_end_struct_L754_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_67_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt7 : Rt) (rt14 : Rt) (arg1 : Val) (arg0 : Val) (a9 : Val) (cmp13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_start_L655_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteContains ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (.str ":") false) →
    (ConcreteCompare 88 (arg1) (.str "array") (.bool false)) →
    (ConcreteCompare 88 (arg1) (.str "struct") (.bool false)) →
    (ConcreteAttrWrite ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt7) (arg0) "_data" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size)) →
    (ConcreteAttrRead2 (rt7) (arg0) "_value" (a9)) →
    (ConcreteTruthy (rt7) (a9) false) →
    (ConcreteCompare 72 (arg1) (.str "value") (cmp13)) →
    (ConcreteAttrWrite (rt7) (rt14) (arg0) "_value" (cmp13)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 28) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P f rt rt7 rt14 arg1 arg0 a9 cmp13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hct_2 hcm_3 hcm_4 hsa_5 hga_6 htr_7 hcm_8 hsa_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_Unmarshaller_start_L655_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 rt7 rt8 rt11 rt12 rt14 arg1 arg0 a9 cmp13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_contains_of_mem P HostExt2.empty ctx _ _ _ _ hct_2) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_3) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_4) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P HostExt2.empty ctx _ _ _ _ _ hcm_8) (fun ctx => concreteOMExt2_setAttr_of_write P HostExt2.empty ctx _ _ _ _ _ hsa_9)

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (rt28 : Rt) (rt33 : Rt) (rt41 : Rt) (rt46 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (g5 : Val) (call7 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (arg3 : Val) (g21 : Val) (g25 : Val) (arg4 : Val) (call27 : Val) (m30 : Val) (call32 : Val) (arg1 : Val) (g38 : Val) (call40 : Val) (m43 : Val) (call45 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_dumps_L918_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g3)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Fault" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([g3, g5] : List Val).toArray) }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteGlobalRead (rt8) f "Fault" (g13)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0, g13])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) true) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt16) (arg3) true) →
    (ConcreteGlobalRead (rt16) f "FastMarshaller" (g21)) →
    (ConcreteTruthy (rt16) (g21) false) →
    (ConcreteGlobalRead (rt16) f "Marshaller" (g25)) →
    (ConcreteExtCall2 ext (g25) ((withSelf (.null) [arg3, arg4])) ([]) (rt16) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt28) (call27) "dumps" (m30)) →
    (ConcreteExtCall2 ext (m30) ((withSelf (.null) [arg0])) ([]) (rt28) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteCompare 119 (arg3) (.str "utf-8") (.bool false)) →
    (7 < f.fast.size) →
    (ConcreteTruthy (rt33) (arg1) true) →
    (ConcreteGlobalRead (rt33) f "escape" (g38)) →
    (ConcreteExtCall2 ext (g38) ((withSelf (.null) [arg1])) ([]) (rt33) (rt41) (call40)) →
    (rt41.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteMethodRead ({ rt41 with heap := (rt41).heap.push (.tuple ([.str "<?xml version='1.0'?>\n", .str "<methodCall>\n<methodName>", call40, .str "</methodName>\n", call32, .str "</methodCall>\n"] : List Val).toArray) }) (.str "") "join" (m43)) →
    (ConcreteExtCall2 ext (m43) ((withSelf (.null) [.ref (rt41).heap.size])) ([]) ({ rt41 with heap := (rt41).heap.push (.tuple ([.str "<?xml version='1.0'?>\n", .str "<methodCall>\n<methodName>", call40, .str "</methodName>\n", call32, .str "</methodCall>\n"] : List Val).toArray) }) (rt46) (call45)) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 59) f none rt = .ok (call45) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt8 rt16 rt28 rt33 rt41 rt46 g1 arg0 g3 g5 call7 g11 g13 call15 arg3 g21 g25 arg4 call27 m30 call32 arg1 g38 call40 m43 call45 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hlg_5 hlg_6 hcall_0 hp_10 htr_11 hlg_12 hlg_13 hcall_1 hp_17 htr_18 hp_19 htr_20 hlg_21 htr_22 hlg_23 hcall_2 hp_27 hp_28 hgm_29 hcall_3 hp_33 hp_34 hcm_35 hp_36 htr_37 hlg_38 hcall_4 hp_42 hp_43 hgm_44 hcall_5 hp_48
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt20 := rt18
  let rt22 := rt20
  let rt24 := rt22
  let rt26 := rt24
  let rt29 := rt28
  let rt34 := rt33
  let rt37 := rt34
  let rt39 := rt37
  let rt42 := { rt41 with heap := (rt41).heap.push (.tuple ([.str "<?xml version='1.0'?>\n", .str "<methodCall>\n<methodName>", call40, .str "</methodName>\n", call32, .str "</methodCall>\n"] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_dumps_L918_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt33 rt34 rt37 rt39 rt41 rt42 rt46 g1 arg0 g3 g5 call7 g11 g13 call15 arg3 g21 g25 arg4 call27 m30 .null call32 arg1 g38 call40 m43 .null call45
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_18) hp_19 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_20) (concrete_loadGlobal_of_read _ _ _ _ hlg_21) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_22) (concrete_loadGlobal_of_read _ _ _ _ hlg_23) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_27 hp_28 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_29) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_33 hp_34 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_35) hp_36 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_37) (concrete_loadGlobal_of_read _ _ _ _ hlg_38) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_42 hp_43 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_44) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_48

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt15 : Rt) (rt18 : Rt) (rt21 : Rt) (rt23 : Rt) (rt30 : Rt) (rt32 : Rt) (k_2 : Val) (g1 : Val) (g5 : Val) (a8 : Val) (g9 : Val) (arg0 : Val) (call11 : Val) (callkw14 : Val) (sm16 : Val) (sself17 : Val) (sm19 : Val) (sself20 : Val) (call22 : Val) (arg1 : Val) (m27 : Val) (call29 : Val) (call31 : Val) (kw13 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_gzip_decode_L1039_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "gzip" (g1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) true) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "gzip" (g5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g5) "GzipFile" (a8)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesIO" (g9)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (kwNames (k_2) (rt12) = .ok kw13 (rt12)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [.str "rb", call11])) (kw13) (rt12) (rt15) (callkw14)) →
    (rt15.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw14) (specialName 1) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtLookupSpecial ext (callkw14) (specialName 0) (rt18) (rt21) (some (sm19, sself20))) →
    (ConcreteExtCall2 ext (sm19) ((withSelf (sself20) [])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteCompare 18 (arg1) (Val.int 0) (.bool true)) →
    (ConcreteMethodRead (rt23) (call22) "read" (m27)) →
    (ConcreteExtCall2 ext (m27) ((withSelf (.null) [])) ([]) (rt23) (rt30) (call29)) →
    (rt30.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [.none, .none, .none])) ([]) (rt30) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteCompare 188 (arg1) (Val.int 0) (.bool false)) →
    (((call29 : Val) == Val.null) = false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 42) f none rt = .ok (call29) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt12 rt15 rt18 rt21 rt23 rt30 rt32 k_2 g1 g5 a8 g9 arg0 call11 callkw14 sm16 sself17 sm19 sself20 call22 arg1 m27 call29 call31 kw13 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 htr_3 hlg_4 hga_5 hlg_6 hcall_0 hp_10 hp_11 hcall_1 hp_15 hls_16 hls_17 hcall_2 hp_21 hp_22 hcm_23 hgm_24 hcall_3 hp_28 hp_29 hcall_4 hp_33 hcm_34 hp_35
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt10 := rt7
  let rt24 := rt23
  let rt26 := rt24
  let rt33 := rt32
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_client_py_gzip_decode_L1039_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt10 rt12 rt15 rt18 rt21 rt23 rt24 rt26 rt30 rt32 rt33 k_2 g1 g5 a8 g9 arg0 call11 callkw14 sm16 sself17 sm19 sself20 call22 arg1 m27 .null call29 call31 kw13
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_23) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 hp_29 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_33 (fun ctx => concreteOMExt2_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_34) hp_35

private def b_70_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_CGIXMLRPCRequestHandler_handle_get_L655_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "BaseHTTPRequestHandler" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_70_thm : b_70_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hp_0 hlge_1
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_CGIXMLRPCRequestHandler_handle_get_L655_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1)

private def b_71_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt11 : Rt) (rt13 : Rt) (rt18 : Rt) (rt20 : Rt) (rt24 : Rt) (rt32 : Rt) (rt55 : Rt) (rt59 : Rt) (rt61 : Rt) (arg7 : Val) (res3 : Val) (arg2 : Val) (res5 : Val) (arg0 : Val) (m8 : Val) (call10 : Val) (m15 : Val) (call17 : Val) (g21 : Val) (arg1 : Val) (call23 : Val) (g27 : Val) (g29 : Val) (call31 : Val) (res35 : Val) (res39 : Val) (res43 : Val) (res47 : Val) (m50 : Val) (a53 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (call54 : Val) (cv12 : String) (cv19 : String) (cv58 : String) (cv60 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_docroutine_L748_code)) →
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
    (f.fast[7]? = some arg7) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg7) false) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (.str "") (.str "-") (res3)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (arg2) (res5)) →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "escape" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [res5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtStr ext (call10) (rt11) (rt13) (.str cv12)) →
    (ConcreteMethodRead (rt13) (arg0) "escape" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [arg2])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtStr ext (call17) (rt18) (rt20) (.str cv19)) →
    (10 < f.fast.size) →
    (ConcreteGlobalRead (rt20) f "callable" (g21)) →
    (ConcreteExtCall2 ext (g21) ((withSelf (.null) [arg1])) ([]) (rt20) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteTruthy (rt24) (call23) false) →
    (11 < f.fast.size) →
    (ConcreteGlobalRead (rt24) f "isinstance" (g27)) →
    (ConcreteGlobalRead (rt24) f "tuple" (g29)) →
    (ConcreteExtCall2 ext (g27) ((withSelf (.null) [arg1, g29])) ([]) (rt24) (rt32) (call31)) →
    (rt32.pendingExc = .null) →
    (ConcreteTruthy (rt32) (call31) true) →
    (ConcreteBinOp2 (rt32) 26 (arg1) (Val.int 0) (res35)) →
    (ConcreteTruthy (rt32) (res35) true) →
    (11 < f.fast.size) →
    (ConcreteBinOp2 (rt32) 26 (arg1) (Val.int 1) (res39)) →
    (ConcreteTruthy (rt32) (res39) true) →
    (12 < f.fast.size) →
    (ConcreteBinOp2 (rt32) 0 (.str (String.join (([Val.str "<a name=\"", Val.str cv12, Val.str "\"><strong>", Val.str cv19, Val.str "</strong></a>"] : List Val).map fun | Val.str sv => sv | _ => ""))) (res35) (res43)) →
    (ConcreteTruthy (rt32) (.str "") false) →
    (ConcreteBinOp2 (rt32) 0 (res43) (.str "") (res47)) →
    (13 < f.fast.size) →
    (ConcreteMethodRead (rt32) (arg0) "markup" (m50)) →
    (ConcreteAttrRead2 (rt32) (arg0) "preformat" (a53)) →
    (ConcreteExtCall2 ext (m50) ((withSelf (.null) [res39, a53, arg4, arg5, arg6])) ([]) (rt32) (rt55) (call54)) →
    (rt55.pendingExc = .null) →
    (14 < f.fast.size) →
    (ConcreteTruthy (rt55) (call54) false) →
    (14 < f.fast.size) →
    (ConcreteExtStr ext (res47) (rt55) (rt59) (.str cv58)) →
    (ConcreteExtStr ext (call54) (rt59) (rt61) (.str cv60)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 92) f none rt = .ok (.str (String.join (([Val.str "<dl><dt>", Val.str cv58, Val.str "</dt>", Val.str cv60, Val.str "</dl>\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 }
private theorem b_71_thm : b_71_spec := by
  intro P ext f rt rt11 rt13 rt18 rt20 rt24 rt32 rt55 rt59 rt61 arg7 res3 arg2 res5 arg0 m8 call10 m15 call17 g21 arg1 call23 g27 g29 call31 res35 res39 res43 res47 m50 a53 arg4 arg5 arg6 call54 cv12 cv19 cv58 cv60 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 htr_7 hbo_8 hbo_9 hp_10 hp_11 hgm_12 hcall_0 hp_16 hst_17 hgm_18 hcall_1 hp_22 hst_23 hp_24 hlg_25 hcall_2 hp_29 htr_30 hp_31 hlg_32 hlg_33 hcall_3 hp_37 htr_38 hbo_39 htr_40 hp_41 hbo_42 htr_43 hp_44 hbo_45 htr_46 hbo_47 hp_48 hgm_49 hga_50 hcall_4 hp_54 hp_55 htr_56 hp_57 hst_58 hst_59
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  let rt7 := rt6
  let rt14 := rt13
  let rt22 := rt20
  let rt26 := rt24
  let rt28 := rt26
  let rt30 := rt28
  let rt34 := rt32
  let rt36 := rt34
  let rt38 := rt36
  let rt40 := rt38
  let rt42 := rt40
  let rt44 := rt42
  let rt46 := rt44
  let rt48 := rt46
  let rt49 := rt48
  let rt52 := rt49
  let rt57 := rt55
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_docroutine_L748_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 rt49 rt52 rt55 rt57 rt59 rt61 arg7 res3 arg2 res5 arg0 m8 .null call10 m15 .null call17 g21 arg1 call23 g27 g29 call31 res35 res39 res43 res47 m50 .null a53 arg4 arg5 arg6 call54 cv12 cv19 cv58 cv60
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_16 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_17) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_23) hp_24 (concrete_loadGlobal_of_read _ _ _ _ hlg_25) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_29 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_30) hp_31 (concrete_loadGlobal_of_read _ _ _ _ hlg_32) (concrete_loadGlobal_of_read _ _ _ _ hlg_33) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_37 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_38) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_39) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_40) hp_41 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_42) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_43) hp_44 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_45) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_46) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_47) hp_48 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_49) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_50) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_54 hp_55 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_56) hp_57 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_58) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_59)

private def b_72_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_5 : Val) (mp1 : Val) (arg3 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_docserver_L777_code k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (4 < f.fast.size) →
    (ConcreteMethodErr (rt2) (rt5) (arg3) "items" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))
private theorem b_72_thm : b_72_spec := by
  intro P f rt rt2 rt5 k_5 mp1 arg3 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hgme_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_docserver_L777_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_5 mp1 arg3 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (res1 : Val) (arg1 : Val) (arg2 : Val) (cv3 : String) (cv5 : String) (cv7 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_page_L803_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (3 < f.fast.size) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<link rel=\"stylesheet\" type=\"text/css\" href=\"%s\">") (.str "/pydoc.css") (res1)) →
    (4 < f.fast.size) →
    (ConcreteExtStr ext (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (ConcreteExtStr ext (res1) (rt4) (rt6) (.str cv5)) →
    (ConcreteExtStr ext (arg2) (rt6) (rt8) (.str cv7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.str (String.join (([Val.str "<!DOCTYPE>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n<title>Python: ", Val.str cv3, Val.str "</title>\n", Val.str cv5, Val.str "</head><body>", Val.str cv7, Val.str "</body></html>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt4 rt6 rt8 res1 arg1 arg2 cv3 cv5 cv7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hbo_3 hp_4 hst_5 hst_6 hst_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_ServerHTMLDoc_page_L803_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 res1 arg1 arg2 cv3 cv5 cv7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) hp_4 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_5) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_6) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_7)

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt7 : Rt) (rt16 : Rt) (rt23 : Rt) (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_5 : Val) (ev1 : Val) (g3 : Val) (g8 : Val) (arg0 : Val) (a11 : Val) (a13 : Val) (callkw15 : Val) (m18 : Val) (a21 : Val) (call22 : Val) (kw14 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher__marshaled_dispatch_L244_code k_1 k_2 k_3 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "loads" (ev1)) →
    (ConcreteGlobalRead (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) f "Fault" (g3)) →
    (checkExceptTypeValid (g3) (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt7) f "dumps" (g8)) →
    (ConcreteAttrRead2 (rt7) (arg0) "allow_none" (a11)) →
    (ConcreteAttrRead2 (rt7) (arg0) "encoding" (a13)) →
    (kwNames (k_3) (rt7) = .ok kw14 (rt7)) →
    (ConcreteExtCall2 ext (g8) ((withSelf (.null) [ev1, a11, a13])) (kw14) (rt7) (rt16) (callkw15)) →
    (rt16.pendingExc = .null) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (7 < f.fast.size) →
    (ConcreteMethodRead (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt16)) (callkw15) "encode" (m18)) →
    (ConcreteAttrRead2 (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt16)) (arg0) "encoding" (a21)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [a21, .str "xmlcharrefreplace"])) ([]) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt16)) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt2 rt5 rt7 rt16 rt23 k_1 k_2 k_3 k_5 ev1 g3 g8 arg0 a11 a13 callkw15 m18 a21 call22 kw14 h0 hc hip hst hown hrec hexc hp_0 hlge_1 hlg_2 hp_3 hp_4 hp_5 hlg_6 hga_7 hga_8 hp_9 hcall_0 hp_13 hp_14 hp_15 hp_16 hp_17 hgm_18 hga_19 hcall_1 hp_23
  let rt4 := setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))
  let rt9 := rt7
  let rt10 := rt9
  let rt12 := rt10
  let rt17 := setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt16)
  let rt20 := rt17
  have hw := (PyLean.Bytecode.Wave22bv.w22bv_Lib_xmlrpc_server_py_SimpleXMLRPCDispatcher__marshaled_dispatch_L244_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt16 rt17 rt20 rt23 k_1 k_2 k_3 k_5 ev1 g3 g8 arg0 a11 a13 callkw15 m18 .null a21 call22 kw14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) hp_3 hp_4 hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 hp_14 hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_23

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard179_bridge_count : Nat := 75
def shard179_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard179_bridge_thm : shard179_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-179"
    pyFile := "Lib/xml/etree/ElementTree.py"
    pyFns := ["libBridgesExt_shard_179"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (59 ok, 16 err; 27 pure, 48 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt179.lean"
    status := .proven
    prop := ``shard179_bridge_spec
    thm := some ``shard179_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt179
