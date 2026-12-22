import PyLean.Tier2.ConcreteBridgeExt
import PyLean.Bytecode.Wave6b
import PyLean.Bytecode.Wave7a
import PyLean.Bytecode.Wave7b
import PyLean.Bytecode.Wave7c
import PyLean.Bytecode.Wave7d

/-!
PyLean.Tier2.LibBridgesExt54 — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard 54, 68 real `Lib` functions).
Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.
-/

namespace PyLean.Tier2.LibBridgesExt54

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email__parseaddr_py_parsedate_tz_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_parsedate_tz" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 htr_7
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email__parseaddr_py_parsedate_tz_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt13 : Rt) (arg0 : Val) (a2 : Val) (g5 : Val) (arg1 : Val) (call7 : Val) (m10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_charset_py_Charset_header_encode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "output_codec" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_encode" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg1, a2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt8) (arg0) "_get_encoder" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [call7])) ([]) (rt8) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (call12 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 22) f none rt = .ok (arg1) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt8 rt13 arg0 a2 g5 arg1 call7 m10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3 hp_4 hlg_5 hcall_0 hp_9 hp_10 hgm_11 hcall_1 hp_15 hp_16 hp_17
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_charset_py_Charset_header_encode_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt8 rt9 rt13 arg0 a2 g5 arg1 call7 m10 .null call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_MIMEPart_is_attachment_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "content-disposition"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.bool false) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_MIMEPart_is_attachment_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7

private def b_3_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_attach_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_payload" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_payload" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "append" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_3_thm : b_3_spec := by
  intro P ext f rt rt9 arg0 a2 a4 m6 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hga_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_attach_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt9 arg0 a2 a4 m6 .null arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_4_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_boundary_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get_param" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "boundary", call3])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    (((((if pyIs (rt9) (call8) (call3) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 17) f none rt = .ok (arg1) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_4_thm : b_4_spec := by
  intro P ext f rt rt4 rt9 g1 call3 arg0 m6 call8 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hgm_8 hcall_1 hp_12 hp_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_boundary_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 g1 call3 arg0 m6 .null call8 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 hp_13 hp_14

private def b_5_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_content_disposition_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "get" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "content-disposition"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (call4 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hp_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_content_disposition_wp.2.1) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 hp_7

private def b_6_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt14 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (call8 : Val) (m11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_content_type_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "get" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [.str "content-type", call3])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (((((if pyIs (rt9) (call8) (call3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteMethodRead (rt9) (arg0) "get_default_type" (m11)) →
    (ConcreteExtCall ext (m11) ((withSelf (.null) [])) ([]) (rt9) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P ext f rt rt4 rt9 rt14 g1 call3 arg0 m6 call8 m11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 hp_13 hgm_14 hcall_2 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py_Message_get_content_type_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt10 rt14 g1 call3 arg0 m6 .null call8 m11 .null call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_18

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py__formatparam_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 6) f none rt = .ok (arg0) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P f rt arg1 arg0 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_message_py__formatparam_wp.1) P (concreteOM P) f rt arg1 arg0
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt9 : Rt) (arg0 : Val) (g1 : Val) (g3 : Val) (m6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib___init___py_PosixPath___new___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Path" (g1)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (g1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "__new__" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt9 arg0 g1 g3 m6 call8 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hlg_3 hgm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib___init___py_PosixPath___new___wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 arg0 g1 g3 m6 .null call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (arg1 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_fromtimestamp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_check_tzinfo_arg" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteMethodRead (rt4) (arg0) "_fromtimestamp" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg1, .bool (((if pyIs (rt4) (arg2) (.none) then 1 else 0) ^^^ 1) != 0), arg2])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt4 rt9 g1 arg2 call3 arg0 m6 arg1 call8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hgm_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_fromtimestamp_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 g1 arg2 call3 arg0 m6 .null arg1 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt11 : Rt) (arg0 : Val) (a2 : Val) (g3 : Val) (res5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_timestamp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_tzinfo" (a2)) →
    (a2 ≠ .none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_EPOCH" (g3)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 10 ((arg0)) ((g3)) (res5)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (res5) "total_seconds" (m8)) →
    (ConcreteExtCall ext (m8) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt11 arg0 a2 g3 res5 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hlg_3 hbo_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_timestamp_wp.2.2) P (concreteOMExt P ext) f rt rt1 rt4 rt6 rt7 rt11 arg0 a2 g3 res5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_1) hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_11_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (arg1 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_time_strftime_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_hour" (a2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_minute" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_second" (a6)) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.int (1900), Val.int 1, Val.int 1, a2, a4, a6, Val.int 0, Val.int 1, .int (-1)] : List Val).toArray) }) f "_wrap_strftime" (g7)) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [arg0, arg1, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size])) ([]) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.int (1900), Val.int 1, Val.int 1, a2, a4, a6, Val.int 0, Val.int 1, .int (-1)] : List Val).toArray) }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 21) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P ext f rt rt10 arg0 a2 a4 a6 g7 arg1 call9 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hga_3 hga_4 hp_5 hlg_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt8 := { rt5 with heap := (rt5).heap.push (.tuple ([.int (1900), Val.int 1, Val.int 1, a2, a4, a6, Val.int 0, Val.int 1, .int (-1)] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_time_strftime_wp.2) P (concreteOMExt P ext) f rt rt1 rt3 rt5 rt8 rt10 arg0 a2 a4 a6 g7 arg1 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timezone___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "utc" (a2)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.str "datetime.timezone.utc") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_12_thm : b_12_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timezone___repr___wp.2.1) P (concreteOM P) f rt rt1 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2

private def b_13_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesHeaderParser_parse_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesParser" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "parse" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .bool true])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (callkw7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_13_thm : b_13_spec := by
  intro P ext f rt rt8 k_1 g1 m4 arg0 arg1 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hp_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesHeaderParser_parse_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt8 k_1 g1 m4 .null arg0 arg1 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (k_1 : Val) (g1 : Val) (m4 : Val) (arg0 : Val) (arg1 : Val) (callkw7 : Val) (kw6 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesHeaderParser_parsebytes_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "BytesParser" (g1)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "parsebytes" (m4)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw6 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg0, arg1, .bool true])) (kw6) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (callkw7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (callkw7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt8 k_1 g1 m4 arg0 arg1 callkw7 kw6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hgm_3 hp_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesHeaderParser_parsebytes_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt8 k_1 g1 m4 .null arg0 arg1 callkw7 kw6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt12 : Rt) (rt17 : Rt) (k_3 : Val) (g1 : Val) (arg1 : Val) (callkw4 : Val) (arg0 : Val) (a7 : Val) (m9 : Val) (arg2 : Val) (call11 : Val) (m14 : Val) (call16 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesParser_parse_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "TextIOWrapper" (g1)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, .str "ascii", .str "surrogateescape"])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt5) (arg0) "parser" (a7)) →
    (ConcreteMethodRead (rt5) (a7) "parse" (m9)) →
    (ConcreteExtCall ext (m9) ((withSelf (.null) [callkw4, arg2])) ([]) (rt5) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    (ConcreteMethodRead (rt12) (callkw4) "detach" (m14)) →
    (ConcreteExtCall ext (m14) ((withSelf (.null) [])) ([]) (rt12) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call11) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt5 rt12 rt17 k_3 g1 arg1 callkw4 arg0 a7 m9 arg2 call11 m14 call16 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hp_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15 hgm_16 hcall_2 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  let rt8 := rt6
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesParser_parse_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt8 rt12 rt13 rt17 k_3 g1 arg1 callkw4 arg0 a7 m9 .null arg2 call11 m14 .null call16 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt13 : Rt) (k_3 : Val) (arg1 : Val) (m2 : Val) (callkw5 : Val) (arg0 : Val) (a8 : Val) (m10 : Val) (arg2 : Val) (call12 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesParser_parsebytes_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "decode" (m2)) →
    (kwNames (k_3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "ASCII", .str "surrogateescape"])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteAttrRead (rt6) (arg0) "parser" (a8)) →
    (ConcreteMethodRead (rt6) (a8) "parsestr" (m10)) →
    (ConcreteExtCall ext (m10) ((withSelf (.null) [callkw5, arg2])) ([]) (rt6) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt6 rt13 k_3 arg1 m2 callkw5 arg0 a8 m10 arg2 call12 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hp_4 hcall_0 hp_8 hp_9 hga_10 hgm_11 hcall_1 hp_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt6
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_parser_py_BytesParser_parsebytes_wp.2) P (concreteOMExt P ext) f rt rt1 rt6 rt7 rt9 rt13 k_3 arg1 m2 .null callkw5 arg0 a8 m10 .null arg2 call12 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_10) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_15

private def b_17_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (k_1 : Val) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (callkw5 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_fold_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_fold" (m2)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, .bool true])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (callkw5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }
private theorem b_17_thm : b_17_spec := by
  intro P ext f rt rt6 k_1 arg0 m2 arg1 arg2 callkw5 kw4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hp_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_fold_wp.2) P (concreteOMExt P ext) f rt rt1 rt6 k_1 arg0 m2 .null arg1 arg2 callkw5 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) hp_4 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg2 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_header_fetch_parse_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg2, .str "name"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (arg2) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt4 g1 arg2 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_header_fetch_parse_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg2 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_19_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt16 : Rt) (rt23 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg2 : Val) (call7 : Val) (g11 : Val) (g13 : Val) (call15 : Val) (arg0 : Val) (m20 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_header_store_parse_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "validate_header_name" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "hasattr" (g5)) →
    (ConcreteExtCall ext (g5) ((withSelf (.null) [arg2, .str "name"])) ([]) (rt4) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) false) →
    (ConcreteGlobalRead (rt8) f "isinstance" (g11)) →
    (ConcreteGlobalRead (rt8) f "str" (g13)) →
    (ConcreteExtCall ext (g11) ((withSelf (.null) [arg2, g13])) ([]) (rt8) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (ConcreteTruthy (rt16) (call15) false) →
    (ConcreteMethodRead (rt16) (arg0) "header_factory" (m20)) →
    (ConcreteExtCall ext (m20) ((withSelf (.null) [arg1, arg2])) ([]) (rt16) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 24) f none rt = .ok (.ref (rt23).heap.size) { { rt23 with heap := (rt23).heap.push (.tuple ([arg1, call22] : List Val).toArray) } with pyRecursionRemaining := ({ rt23 with heap := (rt23).heap.push (.tuple ([arg1, call22] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P ext f rt rt4 rt8 rt16 rt23 g1 arg1 call3 g5 arg2 call7 g11 g13 call15 arg0 m20 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hlg_8 hcall_1 hp_12 htr_13 hlg_14 hlg_15 hcall_2 hp_19 htr_20 hgm_21 hcall_3 hp_25
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt10 := rt8
  let rt12 := rt10
  let rt14 := rt12
  let rt18 := rt16
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_policy_py_EmailPolicy_header_store_parse_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt23 g1 arg1 call3 g5 arg2 call7 g11 g13 call15 arg0 m20 .null call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13) (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_19 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_20) (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_25

private def b_20_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt9 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (call8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py__unquote_match_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "group" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [Val.int 0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "unquote" (g6)) →
    (ConcreteExtCall ext (g6) ((withSelf (.null) [call4])) ([]) (rt5) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_20_thm : b_20_spec := by
  intro P ext f rt rt5 rt9 arg0 m2 call4 g6 call8 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hlg_7 hcall_1 hp_11
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py__unquote_match_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null call4 g6 call8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (res7 : Val) (cmp9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_body_check_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "chr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "_QUOPRI_BODY_MAP" (g5)) →
    (ConcreteBinOp (rt4) 26 ((g5)) ((arg0)) (res7)) →
    (ConcreteCompare 103 ((call3)) ((res7)) (cmp9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (cmp9) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 res7 cmp9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hbo_7 hcm_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_body_check_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 call3 g5 res7 cmp9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val) (g5 : Val) (res7 : Val) (cmp9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_header_check_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "chr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteGlobalRead (rt4) f "_QUOPRI_HEADER_MAP" (g5)) →
    (ConcreteBinOp (rt4) 26 ((g5)) ((arg0)) (res7)) →
    (ConcreteCompare 103 ((call3)) ((res7)) (cmp9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (cmp9) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt4 g1 arg0 call3 g5 res7 cmp9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hlg_6 hbo_7 hcm_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_header_check_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 g1 arg0 call3 g5 res7 cmp9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (concrete_loadGlobal_of_read _ _ _ _ hlg_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_8)

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt18 : Rt) (k_4 : Val) (arg0 : Val) (m2 : Val) (call4 : Val) (g6 : Val) (a9 : Val) (g10 : Val) (g12 : Val) (a15 : Val) (callkw17 : Val) (kw16 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_header_decode_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "replace" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [.str "_", .str " "])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "re" (g6)) →
    (ConcreteAttrRead (rt5) (g6) "sub" (a9)) →
    (ConcreteGlobalRead (rt5) f "_unquote_match" (g10)) →
    (ConcreteGlobalRead (rt5) f "re" (g12)) →
    (ConcreteAttrRead (rt5) (g12) "ASCII" (a15)) →
    (kwNames (k_4) (rt5) = .ok kw16 (rt5)) →
    (ConcreteExtCall ext (a9) ((withSelf (.null) [.str "=[a-fA-F0-9]{2}", g10, call4, a15])) (kw16) (rt5) (rt18) (callkw17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 19) f none rt = .ok (callkw17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt5 rt18 k_4 arg0 m2 call4 g6 a9 g10 g12 a15 callkw17 kw16 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hp_6 hlg_7 hga_8 hlg_9 hlg_10 hga_11 hp_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  let rt13 := rt11
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_header_decode_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt13 rt14 rt18 k_4 arg0 m2 .null call4 g6 a9 g10 g12 a15 callkw17 kw16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_8) (concrete_loadGlobal_of_read _ _ _ _ hlg_9) (concrete_loadGlobal_of_read _ _ _ _ hlg_10) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_11) hp_12 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_24_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (k_1 : Val) (g1 : Val) (g3 : Val) (arg0 : Val) (res5 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_unquote_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "chr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "int" (g3)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg0)) ((k_1)) (res5)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [res5, Val.int 16])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_24_thm : b_24_spec := by
  intro P ext f rt rt8 rt10 k_1 g1 g3 arg0 res5 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hbo_3 hcall_0 hp_7 hcall_1 hp_11
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_unquote_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 k_1 g1 g3 arg0 res5 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (g3 : Val) (call5 : Val) (g9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_collapse_rfc2231_value_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "tuple" (g3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, g3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteTruthy (rt6) (call5) false) →
    (ConcreteGlobalRead (rt6) f "unquote" (g9)) →
    (ConcreteExtCall ext (g9) ((withSelf (.null) [arg0])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt6 rt12 g1 arg0 g3 call5 g9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hcall_0 hp_6 htr_7 hlg_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_collapse_rfc2231_value_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 arg0 g3 call5 g9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt13 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (arg1 : Val) (a9 : Val) (g10 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_format_datetime_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "timetuple" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt5) (arg1) false) →
    (ConcreteAttrRead (rt5) (arg0) "tzinfo" (a9)) →
    (a9 = .none) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt5) f "_format_timetuple_and_zone" (g10)) →
    (ConcreteExtCall ext (g10) ((withSelf (.null) [call4, .str "-0000"])) ([]) (rt5) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 20) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt5 rt13 arg0 m2 call4 arg1 a9 g10 call12 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6 hp_7 htr_8 hga_9 hp_10 hp_11 hlg_12 hcall_1 hp_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt8 := rt7
  let rt11 := rt8
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_format_datetime_wp.2.2.1) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt8 rt11 rt13 arg0 m2 .null call4 arg1 a9 g10 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 hp_11 (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_16

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_localtime_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (arg0 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "astimezone" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt5 arg0 m2 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_localtime_wp.2.2.2) P (concreteOMExt P ext) f rt rt1 rt5 arg0 m2 .null call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_enum_py__is_descriptor_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .str "__get__"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 10) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_enum_py__is_descriptor_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_29_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (g1 : Val) (g3 : Val) (arg0 : Val) (a6 : Val) (call7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py_Field___set_name___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "getattr" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "default" (a6)) →
    (ConcreteExtCall ext (g3) ((withSelf (.null) [a6])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call7, .str "__set_name__", .none])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteTruthy (rt10) (call9) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 16) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P ext f rt rt8 rt10 g1 g3 arg0 a6 call7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hp_12 htr_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py_Field___set_name___wp.2.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 g1 g3 arg0 a6 call7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_isTrue_of_truthy P ext ctx _ _ _ htr_13)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__HAS_DEFAULT_FACTORY_CLASS___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.str "<factory>") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__HAS_DEFAULT_FACTORY_CLASS___repr___wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_classvar_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "ClassVar" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt arg0 arg1 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_classvar_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 arg1 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_initvar_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "InitVar" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt arg0 arg1 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 htr_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_initvar_wp.2.1) P (concreteOM P) f rt rt1 rt4 arg0 arg1 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_3)

private def b_33_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (arg1 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_kw_only_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "KW_ONLY" (a2)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 6) f none rt = .ok (.bool (((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) (a2) then 1 else 0) ^^^ 0) != 0)) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P f rt arg0 arg1 a2 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__is_kw_only_wp.2) P (concreteOM P) f rt rt1 arg0 arg1 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_2)

private def b_34_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___bool___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___bool___wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (call4 : Val) (res6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py__high_bit_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "bit_length" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp (rt5) 10 ((call4)) ((Val.int 1)) (res6)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (res6) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt5 arg0 m2 call4 res6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hbo_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py__high_bit_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 arg0 m2 .null call4 res6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6)

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_global_str_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name_" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name_" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P f rt arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_global_str_wp.2.2) P (concreteOM P) f rt rt1 rt3 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3)

private def b_37_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___delete___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fdel" (a2)) →
    (a2 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fdel" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hgm_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___delete___wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_38_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___get___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (arg1 = .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "member" (a2)) →
    (a2 ≠ .none) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "member" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 12) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P f rt arg1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___get___wp.2.2.2.1) P (concreteOM P) f rt rt1 rt3 arg1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_5)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (a2 : Val) (m4 : Val) (arg1 : Val) (arg2 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___set___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fset" (a2)) →
    (a2 ≠ .none) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "fset" (m4)) →
    (ConcreteExtCall ext (m4) ((withSelf (.null) [arg1, arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt7 arg0 a2 m4 arg1 arg2 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hgm_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_property___set___wp.2.2) P (concreteOMExt P ext) f rt rt1 rt3 rt7 arg0 a2 m4 .null arg1 arg2 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_9

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (call9 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_pprint_py_pformat_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PrettyPrinter" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, arg2, arg3, arg4, arg5, arg6, arg7])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (ConcreteMethodRead (rt5) (callkw4) "pformat" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt5 rt10 k_1 g1 arg1 arg2 arg3 arg4 arg5 arg6 arg7 callkw4 m7 arg0 call9 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hlg_8 hp_9 hcall_0 hp_13 hgm_14 hcall_1 hp_18
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_pprint_py_pformat_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt10 k_1 g1 arg1 arg2 arg3 arg4 arg5 arg6 arg7 callkw4 m7 .null arg0 call9 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_18

private def b_41_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (rt10 : Rt) (k_1 : Val) (g1 : Val) (arg1 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (arg5 : Val) (arg6 : Val) (arg7 : Val) (arg8 : Val) (callkw4 : Val) (m7 : Val) (arg0 : Val) (call9 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_pprint_py_pprint_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "PrettyPrinter" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (9 < f.fast.size) →
    (ConcreteMethodRead (rt5) (callkw4) "pprint" (m7)) →
    (ConcreteExtCall ext (m7) ((withSelf (.null) [arg0])) ([]) (rt5) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 18) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_41_thm : b_41_spec := by
  intro P ext f rt rt5 rt10 k_1 g1 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg8 callkw4 m7 arg0 call9 kw3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 hlg_9 hp_10 hcall_0 hp_14 hp_15 hgm_16 hcall_1 hp_20
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt5
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_pprint_py_pprint_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 rt6 rt10 k_1 g1 arg1 arg2 arg3 arg4 arg5 arg6 arg7 arg8 callkw4 m7 .null arg0 call9 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hp_7 hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_14 hp_15 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_16) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_20

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (g1 : Val) (arg0 : Val) (res3 : Val) (call5 : Val) (g7 : Val) (res9 : Val) (call11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_pprint_py__safe_tuple_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_safe_key" (g1)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 26 ((arg0)) ((Val.int 0)) (res3)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res3])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (ConcreteGlobalRead (rt6) f "_safe_key" (g7)) →
    (ConcreteBinOp (rt6) 26 ((arg0)) ((Val.int 1)) (res9)) →
    (ConcreteExtCall ext (g7) ((withSelf (.null) [res9])) ([]) (rt6) (rt12) (call11)) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 14) f none rt = .ok (.ref (rt12).heap.size) { { rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) } with pyRecursionRemaining := ({ rt12 with heap := (rt12).heap.push (.tuple ([call5, call11] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt6 rt12 g1 arg0 res3 call5 g7 res9 call11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hbo_2 hcall_0 hp_6 hlg_7 hbo_8 hcall_1 hp_12
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_pprint_py__safe_tuple_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt6 rt8 rt10 rt12 g1 arg0 res3 call5 g7 res9 call11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_2) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_12

private def b_43_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_deque_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_repr_iterable" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "maxdeque" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, .str "deque([", .str "])", a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_43_thm : b_43_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_deque_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 arg0 m2 .null arg1 arg2 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_list_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_repr_iterable" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "maxlist" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, .str "[", .str "]", a5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_list_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 arg0 m2 .null arg1 arg2 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (arg2 : Val) (a5 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_tuple_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_repr_iterable" (m2)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "maxtuple" (a5)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg1, arg2, .str "(", .str ")", a5, .str ","])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 12) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt7 arg0 m2 arg1 arg2 a5 call6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hgm_3 hga_4 hcall_0 hp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_reprlib_py_Repr_repr_tuple_wp.2) P (concreteOMExt P ext) f rt rt1 rt4 rt7 arg0 m2 .null arg1 arg2 a5 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_46_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt14 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (a6 : Val) (g7 : Val) (a10 : Val) (cmp11 : Val) (call13 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_SymbolTable_is_optimized_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_table" (a4)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "type" (a6)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_symtable" (g7)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g7) "TYPE_FUNCTION" (a10)) →
    (ConcreteCompare 72 ((a6)) ((a10)) (cmp11)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [cmp11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_46_thm : b_46_spec := by
  intro P ext f rt rt14 g1 arg0 a4 a6 g7 a10 cmp11 call13 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hga_3 hlg_4 hga_5 hcm_6 hcall_0 hp_10
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt5 := rt3
  let rt8 := rt5
  let rt9 := rt8
  let rt12 := rt9
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_SymbolTable_is_optimized_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt5 rt8 rt9 rt12 rt14 g1 arg0 a4 a6 g7 a10 cmp11 call13
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_6) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_10

private def b_47_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_Symbol_is_parameter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_PARAM" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_47_thm : b_47_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_Symbol_is_parameter_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_48_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_Symbol_is_referenced_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "USE" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_48_thm : b_48_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_symtable_py_Symbol_is_referenced_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_49_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (k_1 : Val) (g1 : Val) (arg0 : Val) (callkw4 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_generate_tokens_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_generate_tokens_from_c_tokenizer" (g1)) →
    (kwNames (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [arg0, .bool true])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 8) f none rt = .ok (callkw4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_49_thm : b_49_spec := by
  intro P ext f rt rt5 k_1 g1 arg0 callkw4 kw3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hcall_0 hp_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_generate_tokens_wp.2) P (concreteOMExt P ext) f rt rt2 rt5 k_1 g1 arg0 callkw4 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_6

private def b_50_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt5 : Rt) (m2 : Val) (arg0 : Val) (call4 : Val) (res6 : Val) (res8 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_group_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "|") "join" (m2)) →
    (ConcreteExtCall ext (m2) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    (ConcreteBinOp (rt5) 0 ((.str "(")) ((call4)) (res6)) →
    (ConcreteBinOp (rt5) 0 ((res6)) ((.str ")")) (res8)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 11) f none rt = .ok (res8) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P ext f rt rt5 m2 arg0 call4 res6 res8 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hcall_0 hp_5 hbo_6 hbo_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt7 := rt5
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_group_wp.2) P (concreteOMExt P ext) f rt rt1 rt5 rt7 rt9 m2 .null arg0 call4 res6 res8
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_6) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_7)

private def b_51_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (call3 : Val) (m6 : Val) (arg0 : Val) (call8 : Val) (a11 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_untokenize_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Untokenizer" (g1)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt4) (call3) "untokenize" (m6)) →
    (ConcreteExtCall ext (m6) ((withSelf (.null) [arg0])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteAttrRead (rt9) (call3) "encoding" (a11)) →
    (a11 = .none) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 15) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_51_thm : b_51_spec := by
  intro P ext f rt rt4 rt9 g1 call3 m6 arg0 call8 a11 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 hp_6 hgm_7 hcall_1 hp_11 hp_12 hga_13 hp_14
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave7c.w7c_Lib_tokenize_py_untokenize_wp.2.1) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt9 rt10 g1 call3 m6 .null arg0 call8 a11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_5 hp_6 (fun ctx => concreteOMExt_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 hp_12 (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_13) hp_14

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_annotated_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_ANNOT" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_annotated_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_assigned_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_LOCAL" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_assigned_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (cmp7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_cell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__scope" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "CELL" (g5)) →
    (ConcreteCompare 72 ((a4)) ((g5)) (cmp7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [cmp7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 cmp7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_cell_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 cmp7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_comp_cell_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_COMP_CELL" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_comp_cell_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_comp_iter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_COMP_ITER" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_comp_iter_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (cmp7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_declared_global_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__scope" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "GLOBAL_EXPLICIT" (g5)) →
    (ConcreteCompare 72 ((a4)) ((g5)) (cmp7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [cmp7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 cmp7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_declared_global_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 cmp7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_58_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_free_class_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_FREE_CLASS" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_58_thm : b_58_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_free_class_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_59_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (cmp7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_free_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__scope" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "FREE" (g5)) →
    (ConcreteCompare 72 ((a4)) ((g5)) (cmp7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [cmp7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_59_thm : b_59_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 cmp7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcm_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_free_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 cmp7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_evalCompareOp_of_cmp P ext ctx _ _ _ _ _ hcm_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_imported_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_IMPORT" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_imported_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_61_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_nonlocal_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_NONLOCAL" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_61_thm : b_61_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_nonlocal_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt10 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (res7 : Val) (call9 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_type_parameter_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "bool" (g1)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Symbol__flags" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEF_TYPE_PARAM" (g5)) →
    (ConcreteBinOp ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 1 ((a4)) ((g5)) (res7)) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [res7])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt10 g1 arg0 a4 g5 res7 call9 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hbo_4 hcall_0 hp_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_symtable_py_Symbol_is_type_parameter_wp.2) P (concreteOMExt P ext) f rt rt2 rt3 rt6 rt8 rt10 g1 arg0 a4 g5 res7 call9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_4) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_8

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_mode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.str "rb") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_63_thm : b_63_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_mode_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_readable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool true) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_64_thm : b_64_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_readable_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_65_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_writable_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 4) f none rt = .ok (.bool false) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P f rt h0 hc hip hst hown hrec hexc
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__FileInFile_writable_wp) P (concreteOM P) f rt
  exact hw h0 hc hip hst hown hrec hexc

private def b_66_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__Stream_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "closed" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) true) →
    ∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + 9) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py__Stream_close_wp.2) P (concreteOM P) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOM_getAttr_of_read P ctx _ _ _ _ hga_1) (fun ctx => concreteOM_isTrue_of_truthy P ctx _ _ _ htr_2)

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt) (f : Frame) (rt : Rt) (rt8 : Rt) (rt10 : Rt) (rt20 : Rt) (rt22 : Rt) (g1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (call7 : Val) (call9 : Val) (res11 : Val) (g13 : Val) (g15 : Val) (a18 : Val) (call19 : Val) (call21 : Val) (res23 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py_calc_chksums_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "sum" (g1)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "struct" (g3)) →
    (ConcreteAttrRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "unpack_from" (a6)) →
    (ConcreteExtCall ext (a6) ((withSelf (.null) [.str "148B8x356B", arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteExtCall ext (g1) ((withSelf (.null) [call7])) ([]) (rt8) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (ConcreteBinOp (rt10) 0 ((.int (256))) ((call9)) (res11)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt10) f "sum" (g13)) →
    (ConcreteGlobalRead (rt10) f "struct" (g15)) →
    (ConcreteAttrRead (rt10) (g15) "unpack_from" (a18)) →
    (ConcreteExtCall ext (a18) ((withSelf (.null) [.str "148b8x356b", arg0])) ([]) (rt10) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall ext (g13) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteBinOp (rt22) 0 ((.int (256))) ((call21)) (res23)) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt P ext) (fuel + 27) f none rt = .ok (.ref (rt22).heap.size) { { rt22 with heap := (rt22).heap.push (.tuple ([res11, res23] : List Val).toArray) } with pyRecursionRemaining := ({ rt22 with heap := (rt22).heap.push (.tuple ([res11, res23] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt8 rt10 rt20 rt22 g1 g3 a6 arg0 call7 call9 res11 g13 g15 a18 call19 call21 res23 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hlg_2 hga_3 hcall_0 hp_7 hcall_1 hp_11 hbo_12 hp_13 hlg_14 hlg_15 hga_16 hcall_2 hp_20 hcall_3 hp_24 hbo_25 hp_26
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt12 := rt10
  let rt14 := rt12
  let rt16 := rt14
  let rt17 := rt16
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave7d.w7d_Lib_tarfile_py_calc_chksums_wp.2) P (concreteOMExt P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt22 rt24 g1 g3 a6 arg0 call7 call9 res11 g13 g15 a18 call19 call21 res23
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_3) (concreteExtCall_methodParts hcall_0 _) (concreteExtCall_isFunction hcall_0 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_0) hp_7 (concreteExtCall_methodParts hcall_1 _) (concreteExtCall_isFunction hcall_1 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_1) hp_11 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (fun ctx => concreteOMExt_getAttr_of_read P ext ctx _ _ _ _ hga_16) (concreteExtCall_methodParts hcall_2 _) (concreteExtCall_isFunction hcall_2 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_2) hp_20 (concreteExtCall_methodParts hcall_3 _) (concreteExtCall_isFunction hcall_3 _) (fun ctx => concreteOMExt_call_of_ext P ext ctx hcall_3) hp_24 (fun ctx => concreteOMExt_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_25) hp_26

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec)))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, b_67_thm⟩⟩⟩⟩⟩⟩⟩

def shard54_bridge_count : Nat := 68
def shard54_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard54_bridge_thm : shard54_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-54"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["libBridgesExt_shard_54"]
    statement := "Concrete ObjModel bridges for 68 real Lib functions (13 pure concreteOM, 55 concreteOMExt)"
    source := "lean/PyLean/Tier2/LibBridgesExt54.lean"
    status := .proven
    prop := ``shard54_bridge_spec
    thm := some ``shard54_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt54
