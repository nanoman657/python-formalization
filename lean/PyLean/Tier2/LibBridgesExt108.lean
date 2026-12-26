import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave19a
import PyLean.Bytecode.Wave19b
import PyLean.Bytecode.Wave19c
import PyLean.Bytecode.Wave19d

/-!
PyLean.Tier2.LibBridgesExt108 — Auto-generated ConcreteBridgeExt2 Shards (Shard 108, 75 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt108

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt9 : Rt) (rt11 : Rt) (rt18 : Rt) (rt22 : Rt) (k_1 : Val) (k_2 : Val) (arg0 : Val) (arg1 : Val) (dv1 : Val) (g3 : Val) (arg2 : Val) (fn7 : Val) (dv10 : Val) (a13 : Val) (m15 : Val) (dv17 : Val) (a20 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19a.w19a_Lib_string___init___py_Template_substitute_code k_1 k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteGlobalRead (rt2) f "_sentinel_dict" (g3)) →
    (((((if pyIs (rt2) (dv1) (g3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteTruthy (rt2) (arg2) false) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (4 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt9) = .ok dv10 rt11) →
    ((dv10 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt11) (dv10) "pattern" (a13)) →
    (ConcreteMethodRead (rt11) (a13) "sub" (m15)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv17 rt18) →
    ((dv17 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt18) (dv17) "template" (a20)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [fn7, a20])) ([]) (rt18) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_0_thm : b_0_spec := by
  intro P ext f rt rt2 rt8 rt9 rt11 rt18 rt22 k_1 k_2 arg0 arg1 dv1 g3 arg2 fn7 dv10 a13 m15 dv17 a20 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlg_7 hp_8 htr_9 hp_10 hp_11 hp_12 hp_13 hp_14 hga_15 hgm_16 hp_17 hp_18 hga_19 hcall_0 hp_23
  let rt4 := rt2
  let rt6 := rt4
  let rt12 := rt11
  let rt14 := rt12
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave19a.w19a_Lib_string___init___py_Template_substitute_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt9 rt11 rt12 rt14 rt18 rt19 rt22 k_1 k_2 arg0 arg1 dv1 g3 arg2 fn7 dv10 a13 m15 .null dv17 a20 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) hp_10 hp_11 hp_12 hp_13 hp_14 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_16) hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_23

private def b_1_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_fill_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TextWrapper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_1_thm : b_1_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_fill_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_2_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_shorten_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TextWrapper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_2_thm : b_2_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_shorten_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_wrap_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TextWrapper" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 k_2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19a.w19a_Lib_textwrap_py_wrap_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (k_2 : Val) (k_3 : Val) (mp1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_dataclasses_py__create_slots_code k_2 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (4 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (5 < f.fast.size) →
    (ConcreteGlobalMiss (rt2) (rt5) f "itertools" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 6) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 6 } (ev4) (rt5))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 rt5 k_2 k_3 mp1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_3 hlge_4
  let rt3 := rt2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_dataclasses_py__create_slots_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_2 k_3 mp1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun e => concrete_dictFromItems_nil e _ _) hp_3 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_4)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_dataclasses_py__tuple_str_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.str "()") { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_5_thm : b_5_spec := by
  intro P f rt arg1 h0 hc hip hst hown hrec hexc hp_0 htr_1
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_dataclasses_py__tuple_str_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_headerregistry_py_AddressHeader_addresses_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_addresses" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_addresses" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_6_thm : b_6_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_headerregistry_py_AddressHeader_addresses_wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_7_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_EmailMessage_set_content_code)) →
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
private theorem b_7_thm : b_7_spec := by
  intro P f rt rt4 cf2 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlge_3
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_EmailMessage_set_content_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_3)

private def b_8_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_alternative_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_add_multipart" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_8_thm : b_8_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_alternative_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_9_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_attachment_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_add_multipart" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_9_thm : b_9_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_attachment_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_10_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_related_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_add_multipart" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_10_thm : b_10_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_add_related_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_get_content_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_content" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 29 } (ev1) (rt2))
private theorem b_11_thm : b_11_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_get_content_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_12_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_set_content_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    ((arg1 : Val) ≠ Val.none) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "set_content" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 29 } (ev1) (rt2))
private theorem b_12_thm : b_12_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgae_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_MIMEPart_set_content_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_2)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_Message_add_header_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) (rt2) (arg3) "items" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgme_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_Message_add_header_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_2)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (g1 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (arg2 : Val) (call8 : Val) (arg1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_Message_get_params_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "object" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "_get_params_preserve" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [call3, arg2])) ([]) (rt4) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    (((((if pyIs (rt9) (call8) (call3) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 16) f none rt = .ok (arg1) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt4 rt9 g1 call3 arg0 m6 arg2 call8 arg1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hgm_9 hcall_1 hp_13 hp_14 hp_15
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_message_py_Message_get_params_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 g1 call3 arg0 m6 .null arg2 call8 arg1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_9) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 hp_15

private def b_15_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_application_py_MIMEApplication___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "MIMENonMultipart" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 17 } (ev1) (rt2))
private theorem b_15_thm : b_15_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_application_py_MIMEApplication___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_16_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_audio_py_MIMEAudio___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_what" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_16_thm : b_16_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_audio_py_MIMEAudio___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_base_py_MIMEBase___init___code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    ((arg3 : Val) ≠ Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "message" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 32 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_1 arg3 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_base_py_MIMEBase___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg3 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_18_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_image_py_MIMEImage___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_what" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))
private theorem b_18_thm : b_18_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_image_py_MIMEImage___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_multipart_py_MIMEMultipart___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "MIMEBase" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_19_thm : b_19_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_mime_multipart_py_MIMEMultipart___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_policy_py_EmailPolicy_header_source_parse_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteBinOpErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 26 (arg1) (Val.int 0) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 k_2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hboe_1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_policy_py_EmailPolicy_header_source_parse_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_binaryOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hboe_1)

private def b_21_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt11 : Rt) (rt13 : Rt) (rt17 : Rt) (k_1 : Val) (k_3 : Val) (arg1 : Val) (g3 : Val) (m6 : Val) (fn8 : Val) (arg0 : Val) (call10 : Val) (call12 : Val) (g14 : Val) (call16 : Val) (a19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_email_utils_py_getaddresses_code k_1 k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "COMMASPACE" (g3)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "join" (m6)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn8 rt9) →
    (ConcreteExtCall2 ext (fn8) ((withSelf (arg0) [])) ([]) (rt9) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [call10])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt13) f "_AddressList" (g14)) →
    (ConcreteExtCall2 ext (g14) ((withSelf (.null) [call12])) ([]) (rt13) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt17) (call16) "addresslist" (a19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (a19) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_21_thm : b_21_spec := by
  intro P ext f rt rt9 rt11 rt13 rt17 k_1 k_3 arg1 g3 m6 fn8 arg0 call10 call12 g14 call16 a19 h0 hc hip hst hown hrec hexc hp_0 hp_1 htr_2 hlg_3 hgm_4 hp_5 hcall_0 hp_9 hcall_1 hp_13 hp_14 hlg_15 hcall_2 hp_19 hp_20 hga_21
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt2
  let rt5 := rt4
  let rt15 := rt13
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_email_utils_py_getaddresses_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt18 k_1 k_3 arg1 g3 m6 .null fn8 arg0 call10 call12 g14 call16 a19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_21)

private def b_22_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt5 : Rt) (rt10 : Rt) (rt11 : Rt) (rt13 : Rt) (rt18 : Rt) (rt20 : Rt) (rt22 : Rt) (k_1 : Val) (arg0 : Val) (arg1 : Val) (dv1 : Val) (a4 : Val) (m7 : Val) (fn9 : Val) (dv12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (call21 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_enum_py__dataclass_repr_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt2) (dv1) "__dataclass_fields__" (a4)) →
    (cellSet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (a4) (rt2) = .ok () rt5) →
    (ConcreteMethodRead (rt5) (.str ", ") "join" (m7)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt5 with heap := (rt5).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn9 rt10) →
    ((setFuncAttrBody 8 (.ref (rt5).heap.size) (fn9) : RM Unit) (rt10) = .ok () rt11) →
    (cellGet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt13) (dv12) "keys" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn9) ((withSelf (call17) [])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtCall2 ext (m7) ((withSelf (.null) [call19])) ([]) (rt20) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_22_thm : b_22_spec := by
  intro P ext f rt rt2 rt5 rt10 rt11 rt13 rt18 rt20 rt22 k_1 arg0 arg1 dv1 a4 m7 fn9 dv12 m15 call17 call19 call21 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hga_6 hp_7 hgm_8 hp_9 hp_10 hp_11 hp_12 hgm_13 hcall_0 hp_17 hcall_1 hp_21 hcall_2 hp_25
  let rt3 := rt2
  let rt6 := rt5
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_enum_py__dataclass_repr_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt5 rt6 rt10 rt11 rt13 rt14 rt18 rt20 rt22 k_1 arg0 arg1 dv1 a4 m7 .null fn9 dv12 m15 .null call17 call19 call21
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 hp_10 hp_11 hp_12 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_13) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_17 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_25

private def b_23_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt8 : Rt) (rt11 : Rt) (rt12 : Rt) (k_1 : Val) (fn1 : Val) (g3 : Val) (arg0 : Val) (g5 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_enum_py__make_class_unpicklable_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "isinstance" (g3)) →
    (ConcreteGlobalRead (rt2) f "dict" (g5)) →
    (ConcreteExtCall2 ext (g3) ((withSelf (.null) [arg0, g5])) ([]) (rt2) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteSetItem (rt8) (rt11) (arg0) (.str "__reduce_ex__") (fn1)) →
    (ConcreteSetItem (rt11) (rt12) (arg0) (.str "__module__") (.str "<unknown>")) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_23_thm : b_23_spec := by
  intro P ext f rt rt2 rt8 rt11 rt12 k_1 fn1 g3 arg0 g5 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hlg_4 hcall_0 hp_8 htr_9 hsi_10 hsi_11
  let rt4 := rt2
  let rt6 := rt4
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_enum_py__make_class_unpicklable_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 rt10 rt11 rt12 k_1 fn1 g3 arg0 g5 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_9) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_10) (fun ctx => concreteOMExt2_setItem_of_set P ext ctx _ _ _ _ _ hsi_11)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_pprint_py_pp_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "pprint" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_pprint_py_pp_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_25_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt14 : Rt) (rt21 : Rt) (g1 : Val) (arg1 : Val) (call3 : Val) (a6 : Val) (g9 : Val) (arg0 : Val) (res11 : Val) (call13 : Val) (m18 : Val) (arg2 : Val) (call20 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_reprlib_py_Repr_repr1_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteAttrRead2 (rt4) (call3) "__name__" (a6)) →
    (4 < f.fast.size) →
    (ConcreteContains (rt4) (a6) (.str " ") false) →
    (ConcreteGlobalRead (rt4) f "getattr" (g9)) →
    (ConcreteBinOp2 (rt4) 0 (.str "repr_") (a6) (res11)) →
    (ConcreteExtCall2 ext (g9) ((withSelf (.null) [arg0, res11, .none])) ([]) (rt4) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (6 < f.fast.size) →
    (ConcreteTruthy (rt14) (call13) false) →
    (ConcreteMethodRead (rt14) (arg0) "repr_instance" (m18)) →
    (ConcreteExtCall2 ext (m18) ((withSelf (.null) [arg1, arg2])) ([]) (rt14) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 29) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_25_thm : b_25_spec := by
  intro P ext f rt rt4 rt14 rt21 g1 arg1 call3 a6 g9 arg0 res11 call13 m18 arg2 call20 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hga_9 hp_10 hct_11 hlg_12 hbo_13 hcall_1 hp_17 hp_18 htr_19 hgm_20 hcall_2 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt12 := rt10
  let rt16 := rt14
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_reprlib_py_Repr_repr1_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt21 g1 arg1 call3 a6 g9 arg0 res11 call13 m18 .null arg2 call20
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) hp_10 (fun ctx => concreteOMExt2_contains_of_mem P ext ctx _ _ _ _ hct_11) (concrete_loadGlobal_of_read _ _ _ _ hlg_12) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_13) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_17 hp_18 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_19) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_20) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24

private def b_26_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (k_1 : Val) (arg0 : Val) (fn1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_reprlib_py_recursive_repr_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P f rt rt2 rt3 k_1 arg0 fn1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_reprlib_py_recursive_repr_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 k_1 arg0 fn1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4

private def b_27_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_cells_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__cells" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__cells" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_cells_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_28_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_frees_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__frees" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__frees" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_frees_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_globals_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (arg0) "_Function__globals" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (arg0) "_Function__globals" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } with pyRecursionRemaining := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).pyRecursionRemaining + 1 }
private theorem b_29_thm : b_29_spec := by
  intro P f rt k_1 arg2 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5
  let rt1 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_globals_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg2 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg2 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_locals_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (arg0) "_Function__locals" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (arg0) "_Function__locals" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (a4) { { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } with pyRecursionRemaining := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).pyRecursionRemaining + 1 }
private theorem b_30_thm : b_30_spec := by
  intro P f rt k_1 arg2 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 hp_4 hga_5
  let rt1 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_locals_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg2 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_5)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_nonlocals_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__nonlocals" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__nonlocals" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_nonlocals_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (k_1 : Val) (arg0 : Val) (a2 : Val) (a4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_parameters_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__params" (a2)) →
    ((a2 : Val) ≠ Val.none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_Function__params" (a4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (a4) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_32_thm : b_32_spec := by
  intro P f rt k_1 arg0 a2 a4 h0 hc hip hst hown hrec hexc hp_0 hga_1 hp_2 hga_3
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  have hw := (PyLean.Bytecode.Wave19b.w19b_Lib_symtable_py_Function_get_parameters_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt3 k_1 arg0 a2 a4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt16 : Rt) (k_2 : Val) (mod1 : Val) (m4 : Val) (g6 : Val) (callkw9 : Val) (arg2 : Val) (g11 : Val) (a14 : Val) (arg0 : Val) (arg1 : Val) (arg4 : Val) (call15 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_codecs_py_open_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[4]? = some arg4) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m4)) →
    (ConcreteGlobalRead (rt2) f "DeprecationWarning" (g6)) →
    (kwNames (k_2) (rt2) = .ok kw8 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "codecs.open() is deprecated. Use open() instead.", g6, Val.int 2])) (kw8) (rt2) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    ((arg2 : Val) = Val.none) →
    (ConcreteGlobalRead (rt10) f "builtins" (g11)) →
    (ConcreteAttrRead2 (rt10) (g11) "open" (a14)) →
    (ConcreteExtCall2 ext (a14) ((withSelf (.null) [arg0, arg1, arg4])) ([]) (rt10) (rt16) (call15)) →
    (rt16.pendingExc = .null) →
    (6 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 28) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt2 rt10 rt16 k_2 mod1 m4 g6 callkw9 arg2 g11 a14 arg0 arg1 arg4 call15 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 him_4 hp_5 hgm_6 hlg_7 hp_8 hcall_0 hp_12 hp_13 hlg_14 hga_15 hcall_1 hp_19 hp_20
  let rt3 := rt2
  let rt7 := rt3
  let rt12 := rt10
  let rt13 := rt12
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_codecs_py_open_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt12 rt13 rt16 k_2 mod1 m4 .null g6 callkw9 arg2 g11 a14 arg0 arg1 arg4 call15 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_4 fr)) hp_5 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_6) (concrete_loadGlobal_of_read _ _ _ _ hlg_7) hp_8 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_12 hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19 hp_20

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt17 : Rt) (k_1 : Val) (arg1 : Val) (g1 : Val) (arg0 : Val) (a4 : Val) (arg2 : Val) (g5 : Val) (arg3 : Val) (g7 : Val) (arg4 : Val) (g9 : Val) (g11 : Val) (call13 : Val) (callkw16 : Val) (kw15 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_Parameter_replace_code k_1)) →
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
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_void" (g1)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) (g1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name" (a4)) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_void" (g5)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg2) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_void" (g7)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg3) (g7) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_void" (g9)) →
    (((((if pyIs ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg4) (g9) then 1 else 0) ^^^ 0) != 0)) = false) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g11)) →
    (ConcreteExtCall2 ext (g11) ((withSelf (.null) [arg0])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (kwNames (k_1) (rt14) = .ok kw15 (rt14)) →
    (ConcreteExtCall2 ext (call13) ((withSelf (.null) [a4, arg2, arg4, arg3])) (kw15) (rt14) (rt17) (callkw16)) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (callkw16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt14 rt17 k_1 arg1 g1 arg0 a4 arg2 g5 arg3 g7 arg4 g9 g11 call13 callkw16 kw15 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hlg_5 hp_6 hga_7 hp_8 hlg_9 hp_10 hlg_11 hp_12 hlg_13 hp_14 hlg_15 hcall_0 hp_19 hp_20 hcall_1 hp_24
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_Parameter_replace_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt17 k_1 arg1 g1 arg0 a4 arg2 g5 arg3 g7 arg4 g9 g11 call13 callkw16 kw15
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) hp_8 (concrete_loadGlobal_of_read _ _ _ _ hlg_9) hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) hp_12 (concrete_loadGlobal_of_read _ _ _ _ hlg_13) hp_14 (concrete_loadGlobal_of_read _ _ _ _ hlg_15) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_19 hp_20 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt5 : Rt) (rt7 : Rt) (rt8 : Rt) (k_1 : Val) (arg2 : Val) (g1 : Val) (arg0 : Val) (call3 : Val) (fn6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_formatannotationrelativeto_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) f "getattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "__module__", .none])) ([]) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (cellSet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (call3) (rt4) = .ok () rt5) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt5 with heap := (rt5).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn6 rt7) →
    ((setFuncAttrBody 8 (.ref (rt5).heap.size) (fn6) : RM Unit) (rt7) = .ok () rt8) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (fn6) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt4 rt5 rt7 rt8 k_1 arg2 g1 arg0 call3 fn6 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hlg_3 hcall_0 hp_7 hp_8 hp_9 hp_10 hp_11
  let rt2 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_formatannotationrelativeto_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt8 k_1 arg2 g1 arg0 call3 fn6
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 hp_8 hp_9 hp_10 hp_11

private def b_36_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt3 : Rt) (rt5 : Rt) (k_1 : Val) (arg3 : Val) (arg4 : Val) (arg7 : Val) (fn1 : Val) (ev4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_formatargvalues_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (f.fast[4]? = some arg4) →
    (f.fast[7]? = some arg7) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg3, arg4, arg7] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 1 (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (8 < f.fast.size) →
    (9 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) (rt5) f "range" (ev4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 11 } (ev4) (rt5))
private theorem b_36_thm : b_36_spec := by
  intro P f rt rt2 rt3 rt5 k_1 arg3 arg4 arg7 fn1 ev4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 hlge_7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_formatargvalues_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt5 k_1 arg3 arg4 arg7 fn1 ev4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hp_5 hp_6 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_7)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_unwrap_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (2 < f.fast.size) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "id" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_37_thm : b_37_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_inspect_py_unwrap_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_critical_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "CRITICAL" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_critical_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_39_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_debug_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "DEBUG" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_39_thm : b_39_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_debug_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_40_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_error_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "ERROR" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_40_thm : b_40_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_error_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_41_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "error" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_41_thm : b_41_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_42_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_info_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "INFO" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_42_thm : b_42_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_info_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_43_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_warn_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "warnings" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_43_thm : b_43_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_warn_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_44_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt7 : Rt) (arg0 : Val) (m2 : Val) (g4 : Val) (call6 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_warning_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "isEnabledFor" (m2)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "WARNING" (g4)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [g4])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteTruthy (rt7) (call6) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }
private theorem b_44_thm : b_44_spec := by
  intro P ext f rt rt7 arg0 m2 g4 call6 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hlg_2 hcall_0 hp_6 htr_7
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt1
  let rt9 := rt7
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_Logger_warning_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt7 rt9 arg0 m2 .null g4 call6
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7)

private def b_45_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (arg0 : Val) (m2 : Val) (arg1 : Val) (call4 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_PercentStyle_format_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_format" (m2)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (call4)) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }
private theorem b_45_thm : b_45_spec := by
  intro P ext f rt rt5 arg0 m2 arg1 call4 h0 hc hip hst hown hrec hexc hp_0 hp_1 hgm_2 hcall_0 hp_6
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_PercentStyle_format_wp.1) P (concreteOMExt2 P ext) f rt rt1 rt5 arg0 m2 .null arg1 call4
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6

private def b_46_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StrFormatStyle__format_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_defaults" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_46_thm : b_46_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StrFormatStyle__format_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_47_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StrFormatStyle_validate_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_47_thm : b_47_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StrFormatStyle_validate_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_48_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StringTemplateStyle__format_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_defaults" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_48_thm : b_48_spec := by
  intro P f rt rt2 k_1 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_logging___init___py_StringTemplateStyle__format_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_1 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_49_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_MH__dump_sequences_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "get_sequences" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_49_thm : b_49_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_MH__dump_sequences_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_50_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_MH_unlock_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_locked" (a2)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 8) f none rt = .ok (.none) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_50_thm : b_50_spec := by
  intro P f rt arg0 a2 h0 hc hip hst hown hrec hexc hp_0 hga_1 htr_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_MH_unlock_wp.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg0 a2
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_isTrue_of_truthy P HostExt2.empty ctx _ _ _ htr_2)

private def b_51_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_Mailbox_update_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "hasattr" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_51_thm : b_51_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py_Mailbox_update_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_52_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py__PartialFile_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_file"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_52_thm : b_52_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py__PartialFile_close_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_53_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (g1 : Val) (arg0 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py__ProxyFile_close_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "hasattr" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "_file"])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 10) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_53_thm : b_53_spec := by
  intro P ext f rt rt4 g1 arg0 call3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hcall_0 hp_5 htr_6
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_mailbox_py__ProxyFile_close_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 g1 arg0 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_5 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6)

private def b_54_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (arg1 : Val) (a2 : Val) (g3 : Val) (a6 : Val) (arg2 : Val) (call7 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_TarFile_makedir_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg1) "mode" (a2)) →
    ((a2 : Val) = Val.none) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "os" (g3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g3) "mkdir" (a6)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [arg2])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_54_thm : b_54_spec := by
  intro P ext f rt rt8 arg1 a2 g3 a6 arg2 call7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hga_2 hp_3 hlg_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_TarFile_makedir_wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 arg1 a2 g3 a6 arg2 call7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_55_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_data_filter_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_filtered_attrs" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1, .bool true])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_55_thm : b_55_spec := by
  intro P ext f rt rt4 k_2 g1 arg0 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 htr_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_data_filter_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_2 g1 arg0 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_56_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (arg1 : Val) (call3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_tar_filter_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "_get_filtered_attrs" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, arg1, .bool false])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteTruthy (rt4) (call3) false) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 12) f none rt = .ok (arg0) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }
private theorem b_56_thm : b_56_spec := by
  intro P ext f rt rt4 k_2 g1 arg0 arg1 call3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 htr_8
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_tarfile_py_tar_filter_wp.2.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 k_2 g1 arg0 arg1 call3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8)

private def b_57_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt6 : Rt) (rt11 : Rt) (rt13 : Rt) (rt15 : Rt) (k_2 : Val) (arg2 : Val) (m2 : Val) (fn4 : Val) (arg0 : Val) (m8 : Val) (arg1 : Val) (call10 : Val) (call12 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__Extra_strip_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (2 < f.fast.size) →
    (ConcreteMethodRead ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }) (.bytes []) "join" (m2)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn4 rt5) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }).heap.size) (fn4) : RM Unit) (rt5) = .ok () rt6) →
    (ConcreteMethodRead (rt6) (arg0) "split" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [arg1])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (ConcreteExtCall2 ext (fn4) ((withSelf (call10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [call12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 17) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_57_thm : b_57_spec := by
  intro P ext f rt rt5 rt6 rt11 rt13 rt15 k_2 arg2 m2 fn4 arg0 m8 arg1 call10 call12 call14 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgm_4 hp_5 hp_6 hgm_7 hcall_0 hp_11 hcall_1 hp_15 hcall_2 hp_19
  let rt1 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg2)) }
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__Extra_strip_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt5 rt6 rt7 rt11 rt13 rt15 k_2 arg2 m2 .null fn4 arg0 m8 .null arg1 call10 call12 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19

private def b_58_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__SharedFile_read_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_58_thm : b_58_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__SharedFile_read_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_59_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__SharedFile_seek_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_lock" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_59_thm : b_59_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgae_1
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile___init___py__SharedFile_seek_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_err P HostExt2.empty ctx _ _ _ _ _ hgae_1)

private def b_60_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt7 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt18 : Rt) (rt20 : Rt) (k_3 : Val) (arg0 : Val) (arg2 : Val) (g1 : Val) (a4 : Val) (call5 : Val) (g8 : Val) (a11 : Val) (dv12 : Val) (call14 : Val) (fn16 : Val) (call19 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path__functools_py_save_method_args_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[2]? = some arg2) →
    (0 < f.fast.size) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }) f "collections" (g1)) →
    (ConcreteAttrRead2 ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }) (g1) "namedtuple" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [.str "args_and_kwargs", .str "args kwargs"])) ([]) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (cellSet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (call5) (rt6) = .ok () rt7) →
    (ConcreteGlobalRead (rt7) f "functools" (g8)) →
    (ConcreteAttrRead2 (rt7) (g8) "wraps" (a11)) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteExtCall2 ext (a11) ((withSelf (.null) [dv12])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_3) : RM Val) ({ rt15 with heap := (rt15).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn16 rt17) →
    ((setFuncAttrBody 8 (.ref (rt15).heap.size) (fn16) : RM Unit) (rt17) = .ok () rt18) →
    (ConcreteExtCall2 ext (call14) ((withSelf (fn16) [])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_60_thm : b_60_spec := by
  intro P ext f rt rt6 rt7 rt13 rt15 rt17 rt18 rt20 k_3 arg0 arg2 g1 a4 call5 g8 a11 dv12 call14 fn16 call19 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hlg_11 hga_12 hp_13 hp_14 hcall_1 hp_18 hp_19 hp_20 hcall_2 hp_24 hp_25
  let rt2 := { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg2)) }
  let rt3 := rt2
  let rt9 := rt7
  let rt10 := rt9
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path__functools_py_save_method_args_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt9 rt10 rt13 rt15 rt17 rt18 rt20 k_3 arg0 arg2 g1 a4 call5 g8 a11 dv12 call14 fn16 call19
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (concrete_loadGlobal_of_read _ _ _ _ hlg_11) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_12) hp_13 hp_14 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_18 hp_19 hp_20 (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_24 hp_25

private def b_61_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path_glob_py_Translator_restrict_rglob_code k_3)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "re" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_61_thm : b_61_spec := by
  intro P f rt rt2 k_3 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path_glob_py_Translator_restrict_rglob_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_62_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt12 : Rt) (rt18 : Rt) (k_1 : Val) (fn1 : Val) (g3 : Val) (a6 : Val) (arg0 : Val) (a8 : Val) (call9 : Val) (fmt11 : Val) (g13 : Val) (a16 : Val) (arg1 : Val) (call17 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path_glob_py_Translator_star_not_empty_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt2) f "re" (g3)) →
    (ConcreteAttrRead2 (rt2) (g3) "escape" (a6)) →
    (ConcreteAttrRead2 (rt2) (arg0) "seps" (a8)) →
    (ConcreteExtCall2 ext (a6) ((withSelf (.null) [a8])) ([]) (rt2) (rt10) (call9)) →
    (rt10.pendingExc = .null) →
    (∀ sv, (call9 : Val) ≠ Val.str sv) →
    (ConcreteExtFormat ext (call9) (.null) (rt10) (rt12) (fmt11)) →
    (3 < f.fast.size) →
    (ConcreteGlobalRead (rt12) f "re" (g13)) →
    (ConcreteAttrRead2 (rt12) (g13) "sub" (a16)) →
    (ConcreteExtCall2 ext (a16) ((withSelf (.null) [.str (String.join (([Val.str "[^", fmt11, Val.str "]+"] : List Val).map fun | Val.str sv => sv | _ => "")), fn1, arg1])) ([]) (rt12) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }
private theorem b_62_thm : b_62_spec := by
  intro P ext f rt rt2 rt10 rt12 rt18 k_1 fn1 g3 a6 arg0 a8 call9 fmt11 g13 a16 arg1 call17 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hga_6 hcall_0 hp_10 hp_11 hfm_12 hp_13 hlg_14 hga_15 hcall_1 hp_19
  let rt4 := rt2
  let rt5 := rt4
  let rt7 := rt5
  let rt14 := rt12
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave19c.w19c_Lib_zipfile__path_glob_py_Translator_star_not_empty_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt7 rt10 rt12 rt14 rt15 rt18 k_1 fn1 g3 a6 arg0 a8 call9 fmt11 g13 a16 arg1 call17
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 hp_11 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_12) hp_13 (concrete_loadGlobal_of_read _ _ _ _ hlg_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_19

private def b_63_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 : Val) (arg3 : Val) (ev3 : Val) (fnobj1 : FuncObj),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__apple_support_py_SystemLog___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[3]? = some arg3) →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (arg3) "setdefault" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_63_thm : b_63_spec := by
  intro P f rt rt4 cf2 arg3 ev3 fnobj1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__apple_support_py_SystemLog___init___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt4 cf2 arg3 ev3 fnobj1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_64_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Compare_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "require_parens" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_64_thm : b_64_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Compare_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_65_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt23 : Rt) (k_1 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (dv8 : Val) (m11 : Val) (fn13 : Val) (dv16 : Val) (a19 : Val) (arg1 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Delete_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "del "])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt9) (dv8) "interleave" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt9).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "traverse" (a19)) →
    (ConcreteAttrRead2 (rt17) (arg1) "targets" (a21)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [fn13, a19, a21])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_65_thm : b_65_spec := by
  intro P ext f rt rt2 rt7 rt9 rt14 rt15 rt17 rt23 k_1 arg0 dv1 m4 call6 dv8 m11 fn13 dv16 a19 arg1 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hp_11 hgm_12 hp_13 hp_14 hp_15 hp_16 hga_17 hga_18 hcall_1 hp_22
  let rt3 := rt2
  let rt10 := rt9
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Delete_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt20 rt23 k_1 arg0 dv1 m4 .null call6 dv8 m11 .null fn13 dv16 a19 arg1 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_66_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt23 : Rt) (rt25 : Rt) (rt31 : Rt) (rt33 : Rt) (rt35 : Rt) (rt40 : Rt) (rt42 : Rt) (rt49 : Rt) (k_2 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (dv16 : Val) (m19 : Val) (fn21 : Val) (dv24 : Val) (a27 : Val) (arg1 : Val) (a29 : Val) (call30 : Val) (call32 : Val) (dv34 : Val) (m37 : Val) (call39 : Val) (dv41 : Val) (m44 : Val) (a47 : Val) (call48 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_FunctionType_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "delimit" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "(", .str ")"])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt17) (dv16) "interleave" (m19)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt17 with heap := (rt17).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn21 rt22) →
    ((setFuncAttrBody 8 (.ref (rt17).heap.size) (fn21) : RM Unit) (rt22) = .ok () rt23) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt25) (dv24) "traverse" (a27)) →
    (ConcreteAttrRead2 (rt25) (arg1) "argtypes" (a29)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [fn21, a27, a29])) ([]) (rt25) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt33) = .ok dv34 rt35) →
    ((dv34 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt35) (dv34) "write" (m37)) →
    (ConcreteExtCall2 ext (m37) ((withSelf (.null) [.str " -> "])) ([]) (rt35) (rt40) (call39)) →
    (rt40.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt40) = .ok dv41 rt42) →
    ((dv41 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt42) (dv41) "traverse" (m44)) →
    (ConcreteAttrRead2 (rt42) (arg1) "returns" (a47)) →
    (ConcreteExtCall2 ext (m44) ((withSelf (.null) [a47])) ([]) (rt42) (rt49) (call48)) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 46) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }
private theorem b_66_thm : b_66_spec := by
  intro P ext f rt rt2 rt7 rt10 rt13 rt15 rt17 rt22 rt23 rt25 rt31 rt33 rt35 rt40 rt42 rt49 k_2 arg0 dv1 m4 call6 sm8 sself9 sm11 sself12 call14 dv16 m19 fn21 dv24 a27 arg1 a29 call30 call32 dv34 m37 call39 dv41 m44 a47 call48 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hls_10 hls_11 hcall_1 hp_15 hp_16 hp_17 hgm_18 hp_19 hp_20 hp_21 hp_22 hga_23 hga_24 hcall_2 hp_28 hcall_3 hp_32 hp_33 hp_34 hgm_35 hcall_4 hp_39 hp_40 hp_41 hgm_42 hga_43 hcall_5 hp_47
  let rt3 := rt2
  let rt18 := rt17
  let rt26 := rt25
  let rt28 := rt26
  let rt36 := rt35
  let rt43 := rt42
  let rt46 := rt43
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_FunctionType_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt13 rt15 rt17 rt18 rt22 rt23 rt25 rt26 rt28 rt31 rt33 rt35 rt36 rt40 rt42 rt43 rt46 rt49 k_2 arg0 dv1 m4 .null call6 sm8 sself9 sm11 sself12 call14 dv16 m19 .null fn21 dv24 a27 arg1 a29 call30 call32 dv34 m37 .null call39 dv41 m44 .null a47 call48
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 hp_20 hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32 hp_33 hp_34 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_35) (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_39 hp_40 hp_41 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_42) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_43) (concreteExtCall2_methodParts hcall_5 _) (concreteExtCall2_isFunction hcall_5 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_5) hp_47

private def b_67_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt23 : Rt) (k_1 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (dv8 : Val) (m11 : Val) (fn13 : Val) (dv16 : Val) (a19 : Val) (arg1 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Global_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "global "])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt9) (dv8) "interleave" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt9).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "write" (a19)) →
    (ConcreteAttrRead2 (rt17) (arg1) "names" (a21)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [fn13, a19, a21])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_67_thm : b_67_spec := by
  intro P ext f rt rt2 rt7 rt9 rt14 rt15 rt17 rt23 k_1 arg0 dv1 m4 call6 dv8 m11 fn13 dv16 a19 arg1 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hp_11 hgm_12 hp_13 hp_14 hp_15 hp_16 hga_17 hga_18 hcall_1 hp_22
  let rt3 := rt2
  let rt10 := rt9
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Global_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt20 rt23 k_1 arg0 dv1 m4 .null call6 dv8 m11 .null fn13 dv16 a19 arg1 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_68_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (rt13 : Rt) (rt24 : Rt) (rt30 : Rt) (rt35 : Rt) (rt37 : Rt) (rt42 : Rt) (rt43 : Rt) (rt45 : Rt) (rt51 : Rt) (k_4 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (arg1 : Val) (a7 : Val) (call10 : Val) (dv12 : Val) (m15 : Val) (a18 : Val) (res21 : Val) (call23 : Val) (a26 : Val) (dv29 : Val) (m32 : Val) (call34 : Val) (dv36 : Val) (m39 : Val) (fn41 : Val) (dv44 : Val) (a47 : Val) (a49 : Val) (call50 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_ImportFrom_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (ConcreteAttrRead2 (rt2) (arg1) "is_lazy" (a7)) →
    (ConcreteTruthy (rt2) (a7) false) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "from "])) ([]) (rt2) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt13) (dv12) "write" (m15)) →
    (ConcreteAttrRead2 (rt13) (arg1) "level" (a18)) →
    (ConcreteTruthy (rt13) (a18) true) →
    (ConcreteBinOp2 (rt13) 5 (.str ".") (a18) (res21)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [res21])) ([]) (rt13) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    (ConcreteAttrRead2 (rt24) (arg1) "module" (a26)) →
    (ConcreteTruthy (rt24) (a26) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt24) = .ok dv29 rt30) →
    ((dv29 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt30) (dv29) "write" (m32)) →
    (ConcreteExtCall2 ext (m32) ((withSelf (.null) [.str " import "])) ([]) (rt30) (rt35) (call34)) →
    (rt35.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt35) = .ok dv36 rt37) →
    ((dv36 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt37) (dv36) "interleave" (m39)) →
    ((makeFuncBody P f.globals f.builtins (k_4) : RM Val) ({ rt37 with heap := (rt37).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn41 rt42) →
    ((setFuncAttrBody 8 (.ref (rt37).heap.size) (fn41) : RM Unit) (rt42) = .ok () rt43) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt43) = .ok dv44 rt45) →
    ((dv44 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt45) (dv44) "traverse" (a47)) →
    (ConcreteAttrRead2 (rt45) (arg1) "names" (a49)) →
    (ConcreteExtCall2 ext (m39) ((withSelf (.null) [fn41, a47, a49])) ([]) (rt45) (rt51) (call50)) →
    (rt51.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 47) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }
private theorem b_68_thm : b_68_spec := by
  intro P ext f rt rt2 rt11 rt13 rt24 rt30 rt35 rt37 rt42 rt43 rt45 rt51 k_4 arg0 dv1 m4 arg1 a7 call10 dv12 m15 a18 res21 call23 a26 dv29 m32 call34 dv36 m39 fn41 dv44 a47 a49 call50 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hga_6 htr_7 hcall_0 hp_11 hp_12 hp_13 hgm_14 hga_15 htr_16 hbo_17 hcall_1 hp_21 hga_22 htr_23 hp_24 hp_25 hgm_26 hcall_2 hp_30 hp_31 hp_32 hgm_33 hp_34 hp_35 hp_36 hp_37 hga_38 hga_39 hcall_3 hp_43
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt6
  let rt14 := rt13
  let rt17 := rt14
  let rt20 := rt17
  let rt22 := rt20
  let rt25 := rt24
  let rt28 := rt25
  let rt31 := rt30
  let rt38 := rt37
  let rt46 := rt45
  let rt48 := rt46
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_ImportFrom_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt11 rt13 rt14 rt17 rt20 rt22 rt24 rt25 rt28 rt30 rt31 rt35 rt37 rt38 rt42 rt43 rt45 rt46 rt48 rt51 k_4 arg0 dv1 m4 .null arg1 a7 call10 dv12 m15 .null a18 res21 call23 a26 dv29 m32 .null call34 dv36 m39 .null fn41 dv44 a47 a49 call50
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_16) (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_17) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_21 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_22) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_23) hp_24 hp_25 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_26) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_30 hp_31 hp_32 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_33) hp_34 hp_35 hp_36 hp_37 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_38) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_39) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_43

private def b_69_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt11 : Rt) (rt13 : Rt) (rt18 : Rt) (rt19 : Rt) (rt21 : Rt) (rt27 : Rt) (k_2 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (arg1 : Val) (a7 : Val) (call10 : Val) (dv12 : Val) (m15 : Val) (fn17 : Val) (dv20 : Val) (a23 : Val) (a25 : Val) (call26 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Import_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (ConcreteAttrRead2 (rt2) (arg1) "is_lazy" (a7)) →
    (ConcreteTruthy (rt2) (a7) false) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "import "])) ([]) (rt2) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok dv12 rt13) →
    ((dv12 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt13) (dv12) "interleave" (m15)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt13 with heap := (rt13).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn17 rt18) →
    ((setFuncAttrBody 8 (.ref (rt13).heap.size) (fn17) : RM Unit) (rt18) = .ok () rt19) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt19) = .ok dv20 rt21) →
    ((dv20 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt21) (dv20) "traverse" (a23)) →
    (ConcreteAttrRead2 (rt21) (arg1) "names" (a25)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [fn17, a23, a25])) ([]) (rt21) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 27) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_69_thm : b_69_spec := by
  intro P ext f rt rt2 rt11 rt13 rt18 rt19 rt21 rt27 k_2 arg0 dv1 m4 arg1 a7 call10 dv12 m15 fn17 dv20 a23 a25 call26 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hga_6 htr_7 hcall_0 hp_11 hp_12 hp_13 hgm_14 hp_15 hp_16 hp_17 hp_18 hga_19 hga_20 hcall_1 hp_24
  let rt3 := rt2
  let rt6 := rt3
  let rt9 := rt6
  let rt14 := rt13
  let rt22 := rt21
  let rt24 := rt22
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Import_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt9 rt11 rt13 rt14 rt18 rt19 rt21 rt22 rt24 rt27 k_2 arg0 dv1 m4 .null arg1 a7 call10 dv12 m15 .null fn17 dv20 a23 a25 call26
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11 hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) hp_15 hp_16 hp_17 hp_18 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_20) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_24

private def b_70_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt23 : Rt) (rt25 : Rt) (rt31 : Rt) (rt33 : Rt) (k_2 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (dv16 : Val) (m19 : Val) (fn21 : Val) (dv24 : Val) (a27 : Val) (arg1 : Val) (a29 : Val) (call30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_List_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "delimit" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "[", .str "]"])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt17) (dv16) "interleave" (m19)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt17 with heap := (rt17).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn21 rt22) →
    ((setFuncAttrBody 8 (.ref (rt17).heap.size) (fn21) : RM Unit) (rt22) = .ok () rt23) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt25) (dv24) "traverse" (a27)) →
    (ConcreteAttrRead2 (rt25) (arg1) "elts" (a29)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [fn21, a27, a29])) ([]) (rt25) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_70_thm : b_70_spec := by
  intro P ext f rt rt2 rt7 rt10 rt13 rt15 rt17 rt22 rt23 rt25 rt31 rt33 k_2 arg0 dv1 m4 call6 sm8 sself9 sm11 sself12 call14 dv16 m19 fn21 dv24 a27 arg1 a29 call30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hls_10 hls_11 hcall_1 hp_15 hp_16 hp_17 hgm_18 hp_19 hp_20 hp_21 hp_22 hga_23 hga_24 hcall_2 hp_28 hcall_3 hp_32
  let rt3 := rt2
  let rt18 := rt17
  let rt26 := rt25
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_List_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt13 rt15 rt17 rt18 rt22 rt23 rt25 rt26 rt28 rt31 rt33 k_2 arg0 dv1 m4 .null call6 sm8 sself9 sm11 sself12 call14 dv16 m19 .null fn21 dv24 a27 arg1 a29 call30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 hp_20 hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32

private def b_71_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (k_0 : Val) (arg0 : Val) (dv1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_MatchOr_code k_0)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodErr (rt2) (rt4) (dv1) "require_parens" (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))
private theorem b_71_thm : b_71_spec := by
  intro P f rt rt2 rt4 k_0 arg0 dv1 ev3 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hgme_4
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_MatchOr_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt4 k_0 arg0 dv1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_4)

private def b_72_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt10 : Rt) (rt13 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt23 : Rt) (rt25 : Rt) (rt31 : Rt) (rt33 : Rt) (k_2 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (sm8 : Val) (sself9 : Val) (sm11 : Val) (sself12 : Val) (call14 : Val) (dv16 : Val) (m19 : Val) (fn21 : Val) (dv24 : Val) (a27 : Val) (arg1 : Val) (a29 : Val) (call30 : Val) (call32 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_MatchSequence_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "delimit" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "[", .str "]"])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 1) (rt7) (rt10) (some (sm8, sself9))) →
    (ConcreteExtLookupSpecial ext (call6) (specialName 0) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [])) ([]) (rt13) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt17) (dv16) "interleave" (m19)) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) ({ rt17 with heap := (rt17).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn21 rt22) →
    ((setFuncAttrBody 8 (.ref (rt17).heap.size) (fn21) : RM Unit) (rt22) = .ok () rt23) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt23) = .ok dv24 rt25) →
    ((dv24 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt25) (dv24) "traverse" (a27)) →
    (ConcreteAttrRead2 (rt25) (arg1) "patterns" (a29)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [fn21, a27, a29])) ([]) (rt25) (rt31) (call30)) →
    (rt31.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm8) ((withSelf (sself9) [.none, .none, .none])) ([]) (rt31) (rt33) (call32)) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 35) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }
private theorem b_72_thm : b_72_spec := by
  intro P ext f rt rt2 rt7 rt10 rt13 rt15 rt17 rt22 rt23 rt25 rt31 rt33 k_2 arg0 dv1 m4 call6 sm8 sself9 sm11 sself12 call14 dv16 m19 fn21 dv24 a27 arg1 a29 call30 call32 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hls_10 hls_11 hcall_1 hp_15 hp_16 hp_17 hgm_18 hp_19 hp_20 hp_21 hp_22 hga_23 hga_24 hcall_2 hp_28 hcall_3 hp_32
  let rt3 := rt2
  let rt18 := rt17
  let rt26 := rt25
  let rt28 := rt26
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_MatchSequence_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt13 rt15 rt17 rt18 rt22 rt23 rt25 rt26 rt28 rt31 rt33 k_2 arg0 dv1 m4 .null call6 sm8 sself9 sm11 sself12 call14 dv16 m19 .null fn21 dv24 a27 arg1 a29 call30 call32
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_10) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 hp_16 hp_17 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_18) hp_19 hp_20 hp_21 hp_22 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_23) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_24) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_28 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_32

private def b_73_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt7 : Rt) (rt9 : Rt) (rt14 : Rt) (rt15 : Rt) (rt17 : Rt) (rt23 : Rt) (k_1 : Val) (arg0 : Val) (dv1 : Val) (m4 : Val) (call6 : Val) (dv8 : Val) (m11 : Val) (fn13 : Val) (dv16 : Val) (a19 : Val) (arg1 : Val) (a21 : Val) (call22 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Nonlocal_code k_1)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv1 rt2) →
    ((dv1 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt2) (dv1) "fill" (m4)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "nonlocal "])) ([]) (rt2) (rt7) (call6)) →
    (rt7.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt7) = .ok dv8 rt9) →
    ((dv8 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt9) (dv8) "interleave" (m11)) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt9 with heap := (rt9).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn13 rt14) →
    ((setFuncAttrBody 8 (.ref (rt9).heap.size) (fn13) : RM Unit) (rt14) = .ok () rt15) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt15) = .ok dv16 rt17) →
    ((dv16 : Val) ≠ Val.null) →
    (ConcreteAttrRead2 (rt17) (dv16) "write" (a19)) →
    (ConcreteAttrRead2 (rt17) (arg1) "names" (a21)) →
    (ConcreteExtCall2 ext (m11) ((withSelf (.null) [fn13, a19, a21])) ([]) (rt17) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }
private theorem b_73_thm : b_73_spec := by
  intro P ext f rt rt2 rt7 rt9 rt14 rt15 rt17 rt23 k_1 arg0 dv1 m4 call6 dv8 m11 fn13 dv16 a19 arg1 a21 call22 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 hgm_5 hcall_0 hp_9 hp_10 hp_11 hgm_12 hp_13 hp_14 hp_15 hp_16 hga_17 hga_18 hcall_1 hp_22
  let rt3 := rt2
  let rt10 := rt9
  let rt18 := rt17
  let rt20 := rt18
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Nonlocal_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt20 rt23 k_1 arg0 dv1 m4 .null call6 dv8 m11 .null fn13 dv16 a19 arg1 a21 call22
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 hp_11 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_12) hp_13 hp_14 hp_15 hp_16 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_18) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_22

private def b_74_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt11 : Rt) (k_2 : Val) (arg0 : Val) (arg1 : Val) (a2 : Val) (dv5 : Val) (m8 : Val) (call10 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Set_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (0 < f.fast.size) →
    (ConcreteAttrRead2 ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (arg1) "elts" (a2)) →
    (ConcreteTruthy ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) (a2) false) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok dv5 rt6) →
    ((dv5 : Val) ≠ Val.null) →
    (ConcreteMethodRead (rt6) (dv5) "write" (m8)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "{*()}"])) ([]) (rt6) (rt11) (call10)) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }
private theorem b_74_thm : b_74_spec := by
  intro P ext f rt rt6 rt11 k_2 arg0 arg1 a2 dv5 m8 call10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hga_3 htr_4 hp_5 hp_6 hgm_7 hcall_0 hp_11
  let rt1 := { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }
  let rt4 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave19d.w19d_Lib__ast_unparse_py_Unparser_visit_Set_wp.2.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt7 rt11 k_2 arg0 arg1 a2 dv5 m8 .null call10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) hp_5 hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_11

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec ∧ (b_39_spec)))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, ⟨b_38_thm, b_39_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_2_spec : Prop := b_40_spec ∧ (b_41_spec ∧ (b_42_spec ∧ (b_43_spec ∧ (b_44_spec ∧ (b_45_spec ∧ (b_46_spec ∧ (b_47_spec ∧ (b_48_spec ∧ (b_49_spec ∧ (b_50_spec ∧ (b_51_spec ∧ (b_52_spec ∧ (b_53_spec ∧ (b_54_spec ∧ (b_55_spec ∧ (b_56_spec ∧ (b_57_spec ∧ (b_58_spec ∧ (b_59_spec)))))))))))))))))))
private theorem chunk_2_thm : chunk_2_spec := ⟨b_40_thm, ⟨b_41_thm, ⟨b_42_thm, ⟨b_43_thm, ⟨b_44_thm, ⟨b_45_thm, ⟨b_46_thm, ⟨b_47_thm, ⟨b_48_thm, ⟨b_49_thm, ⟨b_50_thm, ⟨b_51_thm, ⟨b_52_thm, ⟨b_53_thm, ⟨b_54_thm, ⟨b_55_thm, ⟨b_56_thm, ⟨b_57_thm, ⟨b_58_thm, b_59_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_3_spec : Prop := b_60_spec ∧ (b_61_spec ∧ (b_62_spec ∧ (b_63_spec ∧ (b_64_spec ∧ (b_65_spec ∧ (b_66_spec ∧ (b_67_spec ∧ (b_68_spec ∧ (b_69_spec ∧ (b_70_spec ∧ (b_71_spec ∧ (b_72_spec ∧ (b_73_spec ∧ (b_74_spec))))))))))))))
private theorem chunk_3_thm : chunk_3_spec := ⟨b_60_thm, ⟨b_61_thm, ⟨b_62_thm, ⟨b_63_thm, ⟨b_64_thm, ⟨b_65_thm, ⟨b_66_thm, ⟨b_67_thm, ⟨b_68_thm, ⟨b_69_thm, ⟨b_70_thm, ⟨b_71_thm, ⟨b_72_thm, ⟨b_73_thm, b_74_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard108_bridge_count : Nat := 75
def shard108_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec ∧ (chunk_2_spec ∧ (chunk_3_spec)))
theorem shard108_bridge_thm : shard108_bridge_spec := ⟨chunk_0_thm, ⟨chunk_1_thm, ⟨chunk_2_thm, chunk_3_thm⟩⟩⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-108"
    pyFile := "Lib/string/__init__.py"
    pyFns := ["libBridgesExt_shard_108"]
    statement := "ConcreteBridgeExt2 bridges for 75 real Lib functions (42 ok, 33 err; 43 pure, 32 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt108.lean"
    status := .proven
    prop := ``shard108_bridge_spec
    thm := some ``shard108_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt108
