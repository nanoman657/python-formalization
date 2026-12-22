import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave14k
import PyLean.Bytecode.Wave14l
import PyLean.Bytecode.Wave14m
import PyLean.Bytecode.Wave14n
import PyLean.Bytecode.Wave14o

/-!
PyLean.Tier2.LibBridgesExt17 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 17, 68 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt17

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "hasFeature" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .none])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_DOMImplementation_getInterface_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (arg1 : Val) (a2 : Val) (a6 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "namespaceURI" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "tagName" (a6)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_elem_info" (a8)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "get" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt13 arg1 a2 a6 arg0 a8 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hp_5 hga_6 hgm_7 hcall_0 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_Document__get_elem_info_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt9 rt13 arg1 a2 a6 arg0 a8 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_Document_unlink_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "doctype" (a2)) →
    (a2 = .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Node" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "unlink" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt9 arg0 a2 g3 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_Document_unlink_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt9 arg0 a2 g3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isElementContent_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isEmpty_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isIdNS_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_minidom_py_ElementInfo_isId_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getEvent" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt5) (call4) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream___next___wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "getEvent" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (ConcreteTruthy ({ rt5 with heap := (rt5).heap.push (.list ([arg1] : List Val).toArray) }) (call4) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { { rt5 with heap := (rt5).heap.push (.list ([arg1] : List Val).toArray) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.list ([arg1] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt5 arg0 m2 call4 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hp_8 htr_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := { rt5 with heap := (rt5).heap.push (.list ([arg1] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream_expandNode_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null call4 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 hp_8 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_9)

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt25 : Rt) (rt34 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (res5 : Val) (a10 : Val) (a12 : Val) (res13 : Val) (a18 : Val) (m20 : Val) (a23 : Val) (call24 : Val) (a29 : Val) (m31 : Val) (call33 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pulldom" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "firstEvent" (a4)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((a4)) ((Val.int 1)) (res5)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res5) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "pulldom" (a10)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a10) "firstEvent" (a12)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((a12)) ((Val.int 1)) (res13)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res13) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "stream" (a18)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a18) "read" (m20)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bufsize" (a23)) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [a23])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt25) (call24) false) →
    (ConcreteAttrRead (rt25) (arg0) "parser" (a29)) →
    (ConcreteMethodRead (rt25) (a29) "close" (m31)) →
    (ConcreteExtCall ext (m31) ((withSelf (.null) [])) ([]) (rt25) (rt34) (call33)) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 35) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt25 rt34 arg0 a2 a4 res5 a10 a12 res13 a18 m20 a23 call24 a29 m31 call33 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hbo_3 htr_4 hga_5 hga_6 hbo_7 htr_8 hga_9 hgm_10 hga_11 hcall_0 hp_15 hp_16 htr_17 hga_18 hgm_19 hcall_1 hp_23
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt8 := rt6
  let rt9 := rt8
  let rt11 := rt9
  let rt14 := rt11
  let rt16 := rt14
  let rt17 := rt16
  let rt19 := rt17
  let rt22 := rt19
  let rt27 := rt25
  let rt28 := rt27
  let rt30 := rt28
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_DOMEventStream_getEvent_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt16 rt17 rt19 rt22 rt25 rt27 rt28 rt30 rt34 arg0 a2 a4 res5 a10 a12 res13 a18 m20 .null a23 call24 a29 m31 .null call33
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_15 hp_16 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_17) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_18) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_19) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_23

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "documentFactory" (a2)) →
    (a2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 7) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_PullDOM_startDocument_wp.2.2) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt22 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (res12 : Val) (a15 : Val) (res16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PullDOM" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "processingInstruction" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "lastEvent" (a9)) →
    (ConcreteBinOp (rt7) 26 ((a9)) ((Val.int 0)) (res10)) →
    (ConcreteBinOp (rt7) 26 ((res10)) ((Val.int 1)) (res12)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a15)) →
    (ConcreteBinOp (rt7) 26 ((a15)) ((.int (-1))) (res16)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt7) (res16) "appendChild" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [res12])) ([]) (rt7) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt7 rt22 g1 m4 arg0 arg1 arg2 call6 a9 res10 res12 a15 res16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8 hga_9 hbo_10 hbo_11 hp_12 hga_13 hbo_14 hp_15 hgm_16 hcall_1 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_processingInstruction_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt14 rt17 rt18 rt22 g1 m4 .null arg0 arg1 arg2 call6 a9 res10 res12 a15 res16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_20

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt20 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (a13 : Val) (res14 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PullDOM" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "startElementNS" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, arg2, arg3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a9)) →
    (ConcreteBinOp (rt7) 26 ((a9)) ((.int (-1))) (res10)) →
    (4 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a13)) →
    (ConcreteBinOp (rt7) 26 ((a13)) ((.int (-2))) (res14)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt7) (res14) "appendChild" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [res10])) ([]) (rt7) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt7 rt20 g1 m4 arg0 arg1 arg2 arg3 call6 a9 res10 a13 res14 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hgm_5 hcall_0 hp_9 hga_10 hbo_11 hp_12 hga_13 hbo_14 hp_15 hgm_16 hcall_1 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElementNS_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt12 rt15 rt16 rt20 g1 m4 .null arg0 arg1 arg2 arg3 call6 a9 res10 a13 res14 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_11) hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_14) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_20

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt20 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (a13 : Val) (res14 : Val) (m17 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PullDOM" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "startElement" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a9)) →
    (ConcreteBinOp (rt7) 26 ((a9)) ((.int (-1))) (res10)) →
    (3 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a13)) →
    (ConcreteBinOp (rt7) 26 ((a13)) ((.int (-2))) (res14)) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt7) (res14) "appendChild" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [res10])) ([]) (rt7) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt7 rt20 g1 m4 arg0 arg1 arg2 call6 a9 res10 a13 res14 m17 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8 hga_9 hbo_10 hp_11 hga_12 hbo_13 hp_14 hgm_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt12 := rt11
  let rt15 := rt12
  let rt16 := rt15
  have hw := (PyLean.Bytecode.Wave14k.w14k_Lib_xml_dom_pulldom_py_SAX2DOM_startElement_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt12 rt15 rt16 rt20 g1 m4 .null arg0 arg1 arg2 call6 a9 res10 a13 res14 m17 .null call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt22 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (res12 : Val) (a15 : Val) (res16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_pulldom_py_SAX2DOM_characters_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PullDOM" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "characters" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "lastEvent" (a9)) →
    (ConcreteBinOp (rt7) 26 ((a9)) ((Val.int 0)) (res10)) →
    (ConcreteBinOp (rt7) 26 ((res10)) ((Val.int 1)) (res12)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a15)) →
    (ConcreteBinOp (rt7) 26 ((a15)) ((.int (-1))) (res16)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt7) (res16) "appendChild" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [res12])) ([]) (rt7) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt7 rt22 g1 m4 arg0 arg1 call6 a9 res10 res12 a15 res16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hga_8 hbo_9 hbo_10 hp_11 hga_12 hbo_13 hp_14 hgm_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_pulldom_py_SAX2DOM_characters_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt14 rt17 rt18 rt22 g1 m4 .null arg0 arg1 call6 a9 res10 res12 a15 res16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt22 : Rt) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (call6 : Val) (a9 : Val) (res10 : Val) (res12 : Val) (a15 : Val) (res16 : Val) (m19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_pulldom_py_SAX2DOM_ignorableWhitespace_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PullDOM" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "ignorableWhitespace" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteAttrRead (rt7) (arg0) "lastEvent" (a9)) →
    (ConcreteBinOp (rt7) 26 ((a9)) ((Val.int 0)) (res10)) →
    (ConcreteBinOp (rt7) 26 ((res10)) ((Val.int 1)) (res12)) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt7) (arg0) "elementStack" (a15)) →
    (ConcreteBinOp (rt7) 26 ((a15)) ((.int (-1))) (res16)) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt7) (res16) "appendChild" (m19)) →
    (ConcreteExtCall ext (m19) ((withSelf (.null) [res12])) ([]) (rt7) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 26) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt7 rt22 g1 m4 arg0 arg1 call6 a9 res10 res12 a15 res16 m19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hcall_0 hp_7 hga_8 hbo_9 hbo_10 hp_11 hga_12 hbo_13 hp_14 hgm_15 hcall_1 hp_19
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt14 := rt13
  let rt17 := rt14
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_pulldom_py_SAX2DOM_ignorableWhitespace_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt7 rt8 rt11 rt13 rt14 rt17 rt18 rt22 g1 m4 .null arg0 arg1 call6 a9 res10 res12 a15 res16 m19 .null call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_9) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_10) hp_11 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_12) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_19

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (a8 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMBuilder_getFeature_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_name_xform" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "getattr" (g5)) →
    (ConcreteAttrRead (rt4) (arg0) "_options" (a8)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [a8, call3])) ([]) (rt4) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt4 rt10 g1 arg1 call3 g5 arg0 a8 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hga_9 hcall_1 hp_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMBuilder_getFeature_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt7 rt10 g1 arg1 call3 g5 arg0 a8 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (rt16 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (call10 : Val) (m13 : Val) (call15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMBuilder_parseURI_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "entityResolver" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "entityResolver" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "resolveEntity" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [.none, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt11) (arg0) "parse" (m13)) →
    (ConcreteExtCall ext (m13) ((withSelf (.null) [call10])) ([]) (rt11) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt11 rt16 arg0 a2 a6 m8 arg1 call10 m13 call15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hga_4 hgm_5 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  let rt12 := rt11
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMBuilder_parseURI_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 rt12 rt16 arg0 a2 a6 m8 .null arg1 call10 m13 .null call15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg1 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMEntityResolver__guess_media_encoding_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "byteStream" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "info" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt7) (call6) "get_param" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [.str "charset"])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (call11 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt7 rt12 arg1 a2 m4 call6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hp_14
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DOMEntityResolver__guess_media_encoding_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt12 arg1 a2 m4 .null call6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 hp_14

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DocumentLS__get_async_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DocumentLS__get_async_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DocumentLS_saveXML_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "toxml" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 arg1 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py_DocumentLS_saveXML_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 arg1 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py__name_xform_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "lower" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [.str "-", .str "_"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt5 rt10 arg0 m2 call4 m7 call9 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hgm_6 hcall_1 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_dom_xmlbuilder_py__name_xform_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 arg0 m2 .null call4 m7 .null call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_10

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QName" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "text" (a10)) →
    (ConcreteCompare 72 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___eq___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___ge___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QName" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "text" (a10)) →
    (ConcreteCompare 172 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___ge___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___gt___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QName" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "text" (a10)) →
    (ConcreteCompare 132 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___gt___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___le___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QName" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "text" (a10)) →
    (ConcreteCompare 42 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___le___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___lt___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "QName" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "text" (a10)) →
    (ConcreteCompare 2 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_QName___lt___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_iselement_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "tag"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 7) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14l.w14l_Lib_xml_etree_ElementTree_py_iselement_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_comment_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_with_comments" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_comment_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_data_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ignored_depth" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_data_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_pi_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ignored_depth" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_pi_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_start_ns_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ignored_depth" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_start_ns_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_32_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt13 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (m10 : Val) (call12 : Val) (a15 : Val) (m17 : Val) (arg1 : Val) (arg2 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_start_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_exclude_tags" (a2)) →
    (a2 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_data" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) false) →
    (3 < f.fast.size) →
    (ConcreteAttrRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (arg0) "_declared_ns_stack" (a8)) →
    (ConcreteMethodRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (a8) "append" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteAttrRead (rt13) (arg0) "_qname_aware_tags" (a15)) →
    (a15 = .none) →
    (ConcreteMethodRead (rt13) (arg0) "_start" (m17)) →
    (ConcreteExtCall ext (m17) ((withSelf (.null) [arg1, arg2, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) (rt13) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 28) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P ext f rt rt13 rt20 arg0 a2 a4 a8 m10 call12 a15 m17 arg1 arg2 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5 htr_6 hp_7 hga_8 hgm_9 hcall_0 hp_13 hga_14 hp_15 hgm_16 hcall_1 hp_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := { rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }
  let rt9 := rt7
  let rt14 := rt13
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_C14NWriterTarget_start_wp.2.2.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt6 rt7 rt9 rt13 rt14 rt16 rt20 arg0 a2 a4 a8 m10 .null call12 a15 m17 .null arg1 arg2 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_14) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_20

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (callkw5 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_ElementTree_write_c14n_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "write" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, .str "c14n"])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (callkw5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt6 k_1 arg0 m2 arg1 callkw5 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hp_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_ElementTree_write_c14n_wp.2) P (concreteOMExt P ext) f rt rt1 rt6 k_1 arg0 m2 .null arg1 callkw5 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) hp_3 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_XMLPullParser_feed_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (a2 ≠ .none) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt arg0 a2 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 htr_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_XMLPullParser_feed_wp.2.2.2) P (concreteOM P) f rt rt1 rt4 arg0 a2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_4)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_XMLPullParser_flush_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "flush" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_XMLPullParser_flush_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py__ListDataStream_seekable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py__ListDataStream_seekable_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py__ListDataStream_writable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py__ListDataStream_writable_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt14 : Rt) (k_0 : Val) (g1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (call7 : Val) (m10 : Val) (arg1 : Val) (arg3 : Val) (arg4 : Val) (arg2 : Val) (arg5 : Val) (callkw13 : Val) (kw12 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_tostringlist_code k_0)) →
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
    (6 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) f "_ListDataStream" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (7 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "ElementTree" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg0])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteMethodRead (rt8) (call7) "write" (m10)) →
    (kwNames (k_0) (rt8) = .ok kw12 (rt8)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [call3, arg1, arg3, arg4, arg2, arg5])) (kw12) (rt8) (rt14) (callkw13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt4 rt8 rt14 k_0 g1 call3 g5 arg0 call7 m10 arg1 arg3 arg4 arg2 arg5 callkw13 kw12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hcall_0 hp_11 hp_12 hlg_13 hcall_1 hp_17 hgm_18 hp_19 hcall_2 hp_23
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }
  let rt6 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_etree_ElementTree_py_tostringlist_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt14 k_0 g1 call3 g5 arg0 call7 m10 .null arg1 arg3 arg4 arg2 arg5 callkw13 kw12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_11 hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_17 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_23

private def b_39_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getColumnNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ref" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_parser" (a4)) →
    (a4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P f rt arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getColumnNumber_wp.2.1) P (concreteOM P) f rt rt1 rt3 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) hp_4

private def b_40_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getLineNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ref" (a2)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_parser" (a4)) →
    (a4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (Val.int 1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P f rt arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3 hp_4
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getLineNumber_wp.2.1) P (concreteOM P) f rt rt1 rt3 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) hp_4

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getPublicId_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ref" (a2)) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getPublicId_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 hp_3

private def b_42_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getSystemId_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_ref" (a2)) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 10) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hp_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatLocator_getSystemId_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 hp_3

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatParser_prepareParser_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "getSystemId" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt5 arg1 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatParser_prepareParser_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 arg1 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (g1 : Val) (a4 : Val) (m6 : Val) (arg0 : Val) (arg1 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatParser_setContentHandler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "xmlreader" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "IncrementalParser" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "setContentHandler" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0, arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteAttrRead (rt9) (arg0) "_parsing" (a11)) →
    (ConcreteTruthy (rt9) (a11) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt9 g1 a4 m6 arg0 arg1 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hga_3 hgm_4 hcall_0 hp_8 hga_9 htr_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt10 := rt9
  let rt13 := rt10
  have hw := (PyLean.Bytecode.Wave14m.w14m_Lib_xml_sax_expatreader_py_ExpatParser_setContentHandler_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 rt10 rt13 g1 a4 m6 .null arg0 arg1 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_10)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (call6 : Val) (m9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser__close_source_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_source" (a2)) →
    (1 < f.fast.size) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "getCharacterStream" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (call6 = .none) →
    (ConcreteMethodRead (rt7) (a2) "getByteStream" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [])) ([]) (rt7) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (call11 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 rt12 arg0 a2 m4 call6 m9 call11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hgm_3 hcall_0 hp_7 hp_8 hp_9 hgm_10 hcall_1 hp_14 hp_15 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt8 := rt7
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser__close_source_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt3 rt7 rt8 rt12 arg0 a2 m4 .null call6 m9 .null call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_10) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_14 hp_15 hp_16

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (m8 : Val) (arg1 : Val) (arg2 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_feed_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parsing" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a6)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "Parse" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt11 arg0 a2 a6 m8 arg1 arg2 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hga_5 hgm_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_feed_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt5 rt7 rt11 arg0 a2 a6 m8 .null arg1 arg2 call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_flush_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_flush_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_getColumnNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_getColumnNumber_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_getLineNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (Val.int 1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_getLineNumber_wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg2 : Val) (arg0 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_skipped_entity_handler_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) false) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_cont_handler" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "skippedEntity" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt9 arg2 arg0 a4 m6 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 htr_3 hga_4 hgm_5 hcall_0 hp_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_expatreader_py_ExpatParser_skipped_entity_handler_wp.2.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt9 arg2 arg0 a4 m6 .null arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_XMLGenerator__finish_pending_start_element_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_pending_start_element" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_XMLGenerator__finish_pending_start_element_wp.2.2) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_52_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (res1 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_XMLGenerator__qname_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg1)) ((Val.int 0)) (res1)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res1) false) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg1)) ((Val.int 1)) (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 11) f none rt = .ok (res5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P f rt arg1 res1 res5 h0 hc hip hst hown hrec hexc hp_0 hbo_1 htr_2 hbo_3
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_XMLGenerator__qname_wp.2) P (concreteOM P) f rt rt2 rt4 rt6 arg1 res1 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2) (fun ctx => concreteOM_binaryOp_of_op P ctx _ _ _ _ _ hbo_3)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_escape_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "replace" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "&", .str "&amp;"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [.str ">", .str "&gt;"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call9) "replace" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [.str "<", .str "&lt;"])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt15) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 25) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt5 rt10 rt15 arg0 m2 call4 m7 call9 m12 call14 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hp_19 htr_20
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  let rt17 := rt15
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_escape_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 rt17 arg0 m2 .null call4 m7 .null call9 m12 .null call14 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18 hp_19 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_20)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt17 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (arg1 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_unescape_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "replace" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "&lt;", .str "<"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [.str "&gt;", .str ">"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteTruthy (rt10) (arg1) false) →
    (ConcreteMethodRead (rt10) (call9) "replace" (m14)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [.str "&amp;", .str "&"])) ([]) (rt10) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 23) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt5 rt10 rt17 arg0 m2 call4 m7 call9 arg1 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 htr_14 hgm_15 hcall_2 hp_19
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave14n.w14n_Lib_xml_sax_saxutils_py_unescape_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt12 rt13 rt17 arg0 m2 .null call4 m7 .null call9 arg1 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_14) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19

private def b_55_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_AttributesImpl_getType_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.str "CDATA") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_AttributesImpl_getType_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_56_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_Locator_getColumnNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.int (-1)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_Locator_getColumnNumber_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_57_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_Locator_getLineNumber_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.int (-1)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xml_sax_xmlreader_py_Locator_getLineNumber_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xml_utils_py_is_valid_name_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_re" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "fullmatch" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [.str "[:A-Z_a-zÀ-ÖØ-öø-˿Ͱ-ͽͿ-῿‌‍⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-󯿿][\\-.0-9:A-Z_a-z·À-ÖØ-öø-ͽͿ-῿‌‍‿⁀⁰-↏Ⰰ-⿯、-퟿豈-﷏ﷰ-�𐀀-󯿿]*+", arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.bool (((if pyIs (rt6) (call5) (.none) then 1 else 0) ^^^ 1) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xml_utils_py_is_valid_name_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (a4 : Val) (g5 : Val) (arg0 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xml_utils_py_is_valid_text_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_re" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "search" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_ILLEGAL_XML_CHAR" (g5)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [g5, arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.bool (((if pyIs (rt8) (call7) (.none) then 1 else 0) ^^^ 0) != 0)) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt8 g1 a4 g5 arg0 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xml_utils_py_is_valid_text_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 g1 a4 g5 arg0 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg1 : Val) (g3 : Val) (call5 : Val) (arg0 : Val) (a10 : Val) (cmp11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary___eq___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Binary" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteAttrRead (rt6) (arg0) "data" (a10)) →
    (ConcreteCompare 72 ((a10)) ((arg1)) (cmp11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 13) f none rt = .ok (cmp11) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 g1 arg1 g3 call5 arg0 a10 cmp11 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hcm_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary___eq___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt9 rt12 g1 arg1 g3 call5 arg0 a10 cmp11
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_10)

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "str" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "data" (a4)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [a4, .str "latin-1"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt6 g1 arg0 a4 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary___str___wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 g1 arg0 a4 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (rt21 : Rt) (rt23 : Rt) (rt28 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (arg0 : Val) (a11 : Val) (call12 : Val) (m15 : Val) (m18 : Val) (call20 : Val) (call22 : Val) (m25 : Val) (call27 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary_encode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "write" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "<value><base64>\n"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteGlobalRead (rt5) f "base64" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "encodebytes" (a9)) →
    (ConcreteAttrRead (rt5) (arg0) "data" (a11)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [a11])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt13) (arg1) "write" (m15)) →
    (ConcreteMethodRead (rt13) (call12) "decode" (m18)) →
    (ConcreteExtCall ext (m18) ((withSelf (.null) [.str "ascii"])) ([]) (rt13) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    (ConcreteExtCall ext (m15) ((withSelf (.null) [call20])) ([]) (rt21) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteMethodRead (rt23) (arg1) "write" (m25)) →
    (ConcreteExtCall ext (m25) ((withSelf (.null) [.str "</base64></value>\n"])) ([]) (rt23) (rt28) (call27)) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 29) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt5 rt13 rt21 rt23 rt28 arg1 m2 call4 g6 a9 arg0 a11 call12 m15 m18 call20 call22 m25 call27 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hlg_7 hga_8 hga_9 hcall_1 hp_13 hp_14 hgm_15 hgm_16 hcall_2 hp_20 hcall_3 hp_24 hgm_25 hcall_4 hp_29
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt10 := rt8
  let rt14 := rt13
  let rt17 := rt14
  let rt24 := rt23
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_Binary_encode_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt10 rt13 rt14 rt17 rt21 rt23 rt24 rt28 arg1 m2 .null call4 g6 a9 arg0 a11 call12 m15 .null m18 .null call20 call22 m25 .null call27
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_15) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_25) (concreteExtCall_methodParts hcall_4 _) (concreteExtCall_isFunction hcall_4 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_4) hp_29

private def b_63_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt17 : Rt) (arg1 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (arg0 : Val) (a10 : Val) (call11 : Val) (m14 : Val) (call16 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_DateTime_encode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "write" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "<value><dateTime.iso8601>"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (arg1) "write" (m7)) →
    (ConcreteAttrRead (rt5) (arg0) "value" (a10)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [a10])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (arg1) "write" (m14)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [.str "</dateTime.iso8601></value>\n"])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P ext f rt rt5 rt12 rt17 arg1 m2 call4 m7 arg0 a10 call11 m14 call16 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hgm_7 hga_8 hcall_1 hp_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt9 := rt6
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_DateTime_encode_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt9 rt12 rt13 rt17 arg1 m2 .null call4 m7 .null arg0 a10 call11 m14 .null call16
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def b_64_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (a6 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_DateTime_timetuple_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "time" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "strptime" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "value" (a6)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [a6, .str "%Y%m%dT%H:%M:%S"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P ext f rt rt8 g1 a4 arg0 a6 call7 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hcall_0 hp_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_DateTime_timetuple_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 g1 a4 arg0 a6 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_ExpatParser_feed_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_parser" (a2)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "Parse" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hgm_3 hcall_0 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_ExpatParser_feed_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (g1 : Val) (a4 : Val) (arg0 : Val) (call5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py__datetime_type_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "datetime" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "strptime" (a4)) →
    (ConcreteExtCall ext (a4) ((withSelf (.null) [arg0, .str "%Y%m%dT%H:%M:%S"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt6 g1 a4 arg0 call5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py__datetime_type_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 g1 a4 arg0 call5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (rt15 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (m7 : Val) (call9 : Val) (m12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_escape_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "replace" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "&", .str "&amp;"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt5) (call4) "replace" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [.str "<", .str "&lt;"])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteMethodRead (rt10) (call9) "replace" (m12)) →
    (ConcreteExtCall ext (m12) ((withSelf (.null) [.str ">", .str "&gt;"])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt5 rt10 rt15 arg0 m2 call4 m7 call9 m12 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 hgm_13 hcall_2 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave14o.w14o_Lib_xmlrpc_client_py_escape_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt6 rt10 rt11 rt15 arg0 m2 .null call4 m7 .null call9 m12 .null call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_17

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec)))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, b_67_thm⟩⟩⟩⟩⟩⟩⟩

def shard17_bridge_count : Nat := 68
def shard17_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard17_bridge_thm : shard17_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-17"
    pyFile := "Lib/xml/dom/minidom.py"
    pyFns := ["libBridgesExt_shard_17"]
    statement := "Concrete ObjModel bridges for 68 real Lib functions (25 pure concreteOM, 43 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt17.lean"
    status := .proven
    prop := ``shard17_bridge_spec
    thm := some ``shard17_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt17
