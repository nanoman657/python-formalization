import PyLean.Tier2.ConcreteBridgeExt2
import PyLean.Bytecode.Wave5c
import PyLean.Bytecode.Wave6a
import PyLean.Bytecode.Wave6b
import PyLean.Bytecode.Wave7a
import PyLean.Bytecode.Wave7b

/-!
PyLean.Tier2.LibBridgesExt193 — Auto-generated ConcreteBridgeExt2 Shards (Shard 193, 39 real `Lib` functions).
Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.
-/

namespace PyLean.Tier2.LibBridgesExt193

open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2

set_option linter.unusedVariables false

private def b_0_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 : Val) (k_5 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_header_py_Header_encode_code k_2 k_5)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_normalize" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_0_thm : b_0_spec := by
  intro P f rt rt2 k_2 k_5 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_header_py_Header_encode_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_2 k_5 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_1_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt15 : Rt) (m2 : Val) (arg0 : Val) (a5 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (a13 : Val) (call14 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_Address___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "{}(display_name={!r}, username={!r}, domain={!r})") "format" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "__name__" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display_name" (a9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "username" (a11)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "domain" (a13)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, a9, a11, a13])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 15) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_1_thm : b_1_spec := by
  intro P ext f rt rt15 m2 arg0 a5 a7 a9 a11 a13 call14 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hga_3 hga_4 hga_5 hga_6 hcall_0 hp_10
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  let rt12 := rt10
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_Address___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt12 rt15 m2 .null arg0 a5 a7 a9 a11 a13 call14
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10

private def b_2_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt13 : Rt) (m2 : Val) (arg0 : Val) (a5 : Val) (a7 : Val) (a9 : Val) (a11 : Val) (call12 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_Group___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (.str "{}(display_name={!r}, addresses={!r}") "format" (m2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a5)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a5) "__name__" (a7)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "display_name" (a9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "addresses" (a11)) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [a7, a9, a11])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 13) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }
private theorem b_2_thm : b_2_spec := by
  intro P ext f rt rt13 m2 arg0 a5 a7 a9 a11 call12 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hga_2 hga_3 hga_4 hga_5 hcall_0 hp_9
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt6 := rt4
  let rt8 := rt6
  let rt10 := rt8
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_Group___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt6 rt8 rt10 rt13 m2 .null arg0 a5 a7 a9 a11 call12
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9

private def b_3_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_SingleAddressHeader_address_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_3_thm : b_3_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_headerregistry_py_SingleAddressHeader_address_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_4_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_message_py_Message_set_param_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_4_thm : b_4_spec := by
  intro P f rt rt2 k_3 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_message_py_Message_set_param_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_5_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 : Val) (k_7 : Val) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_message_py_Message_set_type_code k_6 k_7)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg1) "count" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_5_thm : b_5_spec := by
  intro P f rt rt2 k_6 k_7 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_message_py_Message_set_type_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_6 k_7 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_6_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave5c.w5c_Lib_email_mime_nonmultipart_py_MIMENonMultipart_attach_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "errors" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_6_thm : b_6_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave5c.w5c_Lib_email_mime_nonmultipart_py_MIMENonMultipart_attach_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_7_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt11 : Rt) (rt12 : Rt) (rt13 : Rt) (rt14 : Rt) (k_2 : Val) (mod1 : Val) (m4 : Val) (g6 : Val) (callkw9 : Val) (arg1 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (arg4 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_argparse_py_FileType___init___code k_2)) →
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
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (5 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m4)) →
    (ConcreteGlobalRead (rt2) f "PendingDeprecationWarning" (g6)) →
    (kwNames (k_2) (rt2) = .ok kw8 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "FileType is deprecated. Simply open files after parsing arguments.", g6, Val.int 2])) (kw8) (rt2) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteAttrWrite (rt10) (rt11) (arg0) "_mode" (arg1)) →
    (ConcreteAttrWrite (rt11) (rt12) (arg0) "_bufsize" (arg2)) →
    (ConcreteAttrWrite (rt12) (rt13) (arg0) "_encoding" (arg3)) →
    (ConcreteAttrWrite (rt13) (rt14) (arg0) "_errors" (arg4)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 24) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }
private theorem b_7_thm : b_7_spec := by
  intro P ext f rt rt2 rt10 rt11 rt12 rt13 rt14 k_2 mod1 m4 g6 callkw9 arg1 arg0 arg2 arg3 arg4 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 him_5 hp_6 hgm_7 hlg_8 hp_9 hcall_0 hp_13 hsa_14 hsa_15 hsa_16 hsa_17
  let rt3 := rt2
  let rt7 := rt3
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_argparse_py_FileType___init___wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt11 rt12 rt13 rt14 k_2 mod1 m4 .null g6 callkw9 arg1 arg0 arg2 arg3 arg4 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hp_4 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_5 fr)) hp_6 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_7) (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_13 (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_14) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_15) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_16) (fun ctx => concreteOMExt2_setAttr_of_write P ext ctx _ _ _ _ _ hsa_17)

private def b_8_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt9 : Rt) (rt12 : Rt) (rt14 : Rt) (rt19 : Rt) (rt21 : Rt) (k_2 : Val) (arg0 : Val) (m2 : Val) (callkw5 : Val) (sm7 : Val) (sself8 : Val) (sm10 : Val) (sself11 : Val) (call13 : Val) (m16 : Val) (call18 : Val) (call20 : Val) (kw4 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_read_bytes_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "open" (m2)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw4 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (m2) ((withSelf (.null) [.str "rb", Val.int 0])) (kw4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (callkw5)) →
    (rt6.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw5) (specialName 1) (rt6) (rt9) (some (sm7, sself8))) →
    (ConcreteExtLookupSpecial ext (callkw5) (specialName 0) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [])) ([]) (rt12) (rt14) (call13)) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt14) (call13) "read" (m16)) →
    (ConcreteExtCall2 ext (m16) ((withSelf (.null) [])) ([]) (rt14) (rt19) (call18)) →
    (rt19.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm7) ((withSelf (sself8) [.none, .none, .none])) ([]) (rt19) (rt21) (call20)) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 26) f none rt = .ok (call18) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }
private theorem b_8_thm : b_8_spec := by
  intro P ext f rt rt6 rt9 rt12 rt14 rt19 rt21 k_2 arg0 m2 callkw5 sm7 sself8 sm10 sself11 call13 m16 call18 call20 kw4 h0 hc hip hst hown hrec hexc hp_0 hgm_1 hp_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hcall_3 hp_22
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_read_bytes_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt6 rt9 rt12 rt14 rt15 rt19 rt21 k_2 arg0 m2 .null callkw5 sm7 sself8 sm10 sself11 call13 m16 .null call18 call20 kw4
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22

private def b_9_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt12 : Rt) (rt15 : Rt) (rt18 : Rt) (rt20 : Rt) (rt25 : Rt) (rt27 : Rt) (k_2 : Val) (g1 : Val) (a4 : Val) (arg1 : Val) (call5 : Val) (arg0 : Val) (m8 : Val) (arg2 : Val) (arg3 : Val) (callkw11 : Val) (sm13 : Val) (sself14 : Val) (sm16 : Val) (sself17 : Val) (call19 : Val) (m22 : Val) (call24 : Val) (call26 : Val) (kw10 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_read_text_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "io" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (g1) "text_encoding" (a4)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (call5)) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt6) (arg0) "open" (m8)) →
    (kwNames (k_2) (rt6) = .ok kw10 (rt6)) →
    (ConcreteExtCall2 ext (m8) ((withSelf (.null) [.str "r", call5, arg2, arg3])) (kw10) (rt6) (rt12) (callkw11)) →
    (rt12.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw11) (specialName 1) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtLookupSpecial ext (callkw11) (specialName 0) (rt15) (rt18) (some (sm16, sself17))) →
    (ConcreteExtCall2 ext (sm16) ((withSelf (sself17) [])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt20) (call19) "read" (m22)) →
    (ConcreteExtCall2 ext (m22) ((withSelf (.null) [])) ([]) (rt20) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [.none, .none, .none])) ([]) (rt25) (rt27) (call26)) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 33) f none rt = .ok (call24) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }
private theorem b_9_thm : b_9_spec := by
  intro P ext f rt rt6 rt12 rt15 rt18 rt20 rt25 rt27 k_2 g1 a4 arg1 call5 arg0 m8 arg2 arg3 callkw11 sm13 sself14 sm16 sself17 call19 m22 call24 call26 kw10 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hga_5 hcall_0 hp_9 hp_10 hgm_11 hp_12 hcall_1 hp_16 hls_17 hls_18 hcall_2 hp_22 hp_23 hgm_24 hcall_3 hp_28 hcall_4 hp_32
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt7 := rt6
  let rt21 := rt20
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_read_text_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt7 rt12 rt15 rt18 rt20 rt21 rt25 rt27 k_2 g1 a4 arg1 call5 arg0 m8 .null arg2 arg3 callkw11 sm13 sself14 sm16 sself17 call19 m22 .null call24 call26 kw10
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_9 hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) hp_12 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_16 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_18) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_22 hp_23 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_24) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_28 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_32

private def b_10_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt10 : Rt) (rt13 : Rt) (rt16 : Rt) (rt18 : Rt) (rt23 : Rt) (rt25 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (arg0 : Val) (m6 : Val) (callkw9 : Val) (sm11 : Val) (sself12 : Val) (sm14 : Val) (sself15 : Val) (call17 : Val) (m20 : Val) (call22 : Val) (call24 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_write_bytes_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt4) (arg0) "open" (m6)) →
    (kwNames (k_2) (rt4) = .ok kw8 (rt4)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "wb"])) (kw8) (rt4) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw9) (specialName 1) (rt10) (rt13) (some (sm11, sself12))) →
    (ConcreteExtLookupSpecial ext (callkw9) (specialName 0) (rt13) (rt16) (some (sm14, sself15))) →
    (ConcreteExtCall2 ext (sm14) ((withSelf (sself15) [])) ([]) (rt16) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt18) (call17) "write" (m20)) →
    (ConcreteExtCall2 ext (m20) ((withSelf (.null) [call3])) ([]) (rt18) (rt23) (call22)) →
    (rt23.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm11) ((withSelf (sself12) [.none, .none, .none])) ([]) (rt23) (rt25) (call24)) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call22) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }
private theorem b_10_thm : b_10_spec := by
  intro P ext f rt rt4 rt10 rt13 rt16 rt18 rt23 rt25 k_2 g1 arg1 call3 arg0 m6 callkw9 sm11 sself12 sm14 sself15 call17 m20 call22 call24 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hgm_8 hp_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt5 := rt4
  let rt19 := rt18
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_pathlib___init___py_Path_write_bytes_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt5 rt10 rt13 rt16 rt18 rt19 rt23 rt25 k_2 g1 arg1 call3 arg0 m6 .null callkw9 sm11 sself12 sm14 sself15 call17 m20 .null call22 call24 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_8) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_11_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg1 : Val) (arg2 : Val) (res1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_shlex_py_shlex_error_leader_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (arg1 ≠ .none) →
    (arg2 ≠ .none) →
    (ConcreteBinOp2 ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) 6 (.str "\"%s\", line %d: ") (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (res1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 11) f none rt = .ok (res1) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }).pyRecursionRemaining + 1 }
private theorem b_11_thm : b_11_spec := by
  intro P f rt arg1 arg2 res1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hbo_4
  let rt2 := { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_shlex_py_shlex_error_leader_wp.2.2.2.2.2.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 arg2 res1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4)

private def b_12_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt4 : Rt) (mod1 : Val) (arg1 : Val) (ev3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6a.w6a_Lib_shlex_py_shlex_sourcehook_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "os.path" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteBinOpErr (rt2) (rt4) 26 (arg1) (Val.int 0) (ev3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 8) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 8 } (ev3) (rt4))
private theorem b_12_thm : b_12_spec := by
  intro P ext f rt rt2 rt4 mod1 arg1 ev3 h0 hc hip hst hown hrec hexc hp_0 him_1 hp_2 hboe_3
  have hw := (PyLean.Bytecode.Wave6a.w6a_Lib_shlex_py_shlex_sourcehook_wp) P (concreteOMExt2 P ext) f rt rt2 rt4 mod1 arg1 ev3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_1 fr)) hp_2 (fun ctx => concreteOMExt2_binaryOp_of_err P ext ctx _ _ _ _ _ _ hboe_3)

private def b_13_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_email_header_py_Header_append_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[2]? = some arg2) →
    (arg2 ≠ .none) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "isinstance" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))
private theorem b_13_thm : b_13_spec := by
  intro P f rt rt2 arg2 ev1 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlge_2
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_email_header_py_Header_append_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg2 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_2)

private def b_14_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt5 : Rt) (rt8 : Rt) (rt11 : Rt) (rt13 : Rt) (rt18 : Rt) (rt20 : Rt) (k_2 : Val) (g1 : Val) (arg0 : Val) (callkw4 : Val) (sm6 : Val) (sself7 : Val) (sm9 : Val) (sself10 : Val) (call12 : Val) (m15 : Val) (call17 : Val) (call19 : Val) (kw3 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__ReadablePath_read_bytes_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "vfsopen" (g1)) →
    (kwNames (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw3 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg0, .str "rb"])) (kw3) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt5) (callkw4)) →
    (rt5.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw4) (specialName 1) (rt5) (rt8) (some (sm6, sself7))) →
    (ConcreteExtLookupSpecial ext (callkw4) (specialName 0) (rt8) (rt11) (some (sm9, sself10))) →
    (ConcreteExtCall2 ext (sm9) ((withSelf (sself10) [])) ([]) (rt11) (rt13) (call12)) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteMethodRead (rt13) (call12) "read" (m15)) →
    (ConcreteExtCall2 ext (m15) ((withSelf (.null) [])) ([]) (rt13) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm6) ((withSelf (sself7) [.none, .none, .none])) ([]) (rt18) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 25) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_14_thm : b_14_spec := by
  intro P ext f rt rt5 rt8 rt11 rt13 rt18 rt20 k_2 g1 arg0 callkw4 sm6 sself7 sm9 sself10 call12 m15 call17 call19 kw3 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hcall_0 hp_6 hls_7 hls_8 hcall_1 hp_12 hp_13 hgm_14 hcall_2 hp_18 hcall_3 hp_22
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__ReadablePath_read_bytes_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt5 rt8 rt11 rt13 rt14 rt18 rt20 k_2 g1 arg0 callkw4 sm6 sself7 sm9 sself10 call12 m15 .null call17 call19 kw3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_7) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_8) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_12 hp_13 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_14) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_18 (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_22

private def b_15_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt24 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (arg2 : Val) (arg3 : Val) (callkw8 : Val) (sm10 : Val) (sself11 : Val) (sm13 : Val) (sself14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (call23 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__ReadablePath_read_text_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "text_encoding" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "vfsopen" (g5)) →
    (kwNames (k_2) (rt4) = .ok kw7 (rt4)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, .str "r", call3, arg2, arg3])) (kw7) (rt4) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 1) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 0) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (4 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call16) "read" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_15_thm : b_15_spec := by
  intro P ext f rt rt4 rt9 rt12 rt15 rt17 rt22 rt24 k_2 g1 arg1 call3 g5 arg0 arg2 arg3 callkw8 sm10 sself11 sm13 sself14 call16 m19 call21 call23 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 hlg_4 hcall_0 hp_8 hp_9 hlg_10 hp_11 hcall_1 hp_15 hls_16 hls_17 hcall_2 hp_21 hp_22 hgm_23 hcall_3 hp_27 hcall_4 hp_31
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__ReadablePath_read_text_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt9 rt12 rt15 rt17 rt18 rt22 rt24 k_2 g1 arg1 call3 g5 arg0 arg2 arg3 callkw8 sm10 sself11 sm13 sself14 call16 m19 .null call21 call23 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (concrete_loadGlobal_of_read _ _ _ _ hlg_4) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_8 hp_9 (concrete_loadGlobal_of_read _ _ _ _ hlg_10) hp_11 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_16) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_17) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_21 hp_22 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_23) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_27 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_31

private def b_16_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt9 : Rt) (rt12 : Rt) (rt15 : Rt) (rt17 : Rt) (rt22 : Rt) (rt24 : Rt) (k_2 : Val) (g1 : Val) (arg1 : Val) (call3 : Val) (g5 : Val) (arg0 : Val) (callkw8 : Val) (sm10 : Val) (sself11 : Val) (sm13 : Val) (sself14 : Val) (call16 : Val) (m19 : Val) (call21 : Val) (call23 : Val) (kw7 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__WritablePath_write_bytes_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "memoryview" (g1)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [arg1])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (call3)) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (ConcreteGlobalRead (rt4) f "vfsopen" (g5)) →
    (kwNames (k_2) (rt4) = .ok kw7 (rt4)) →
    (ConcreteExtCall2 ext (g5) ((withSelf (.null) [arg0, .str "wb"])) (kw7) (rt4) (rt9) (callkw8)) →
    (rt9.pendingExc = .null) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 1) (rt9) (rt12) (some (sm10, sself11))) →
    (ConcreteExtLookupSpecial ext (callkw8) (specialName 0) (rt12) (rt15) (some (sm13, sself14))) →
    (ConcreteExtCall2 ext (sm13) ((withSelf (sself14) [])) ([]) (rt15) (rt17) (call16)) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (ConcreteMethodRead (rt17) (call16) "write" (m19)) →
    (ConcreteExtCall2 ext (m19) ((withSelf (.null) [call3])) ([]) (rt17) (rt22) (call21)) →
    (rt22.pendingExc = .null) →
    (ConcreteExtCall2 ext (sm10) ((withSelf (sself11) [.none, .none, .none])) ([]) (rt22) (rt24) (call23)) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 30) f none rt = .ok (call21) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }
private theorem b_16_thm : b_16_spec := by
  intro P ext f rt rt4 rt9 rt12 rt15 rt17 rt22 rt24 k_2 g1 arg1 call3 g5 arg0 callkw8 sm10 sself11 sm13 sself14 call16 m19 call21 call23 kw7 h0 hc hip hst hown hrec hexc hp_0 hp_1 hlg_2 hcall_0 hp_6 hp_7 hlg_8 hp_9 hcall_1 hp_13 hls_14 hls_15 hcall_2 hp_19 hp_20 hgm_21 hcall_3 hp_25 hcall_4 hp_29
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt6 := rt4
  let rt18 := rt17
  have hw := (PyLean.Bytecode.Wave6b.w6b_Lib_pathlib_types_py__WritablePath_write_bytes_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt9 rt12 rt15 rt17 rt18 rt22 rt24 k_2 g1 arg1 call3 g5 arg0 callkw8 sm10 sself11 sm13 sself14 call16 m19 .null call21 call23 kw7
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (concrete_loadGlobal_of_read _ _ _ _ hlg_2) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_6 hp_7 (concrete_loadGlobal_of_read _ _ _ _ hlg_8) hp_9 (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_13 (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_14) (fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx hls_15) (concreteExtCall2_methodParts hcall_2 _) (concreteExtCall2_isFunction hcall_2 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_2) hp_19 hp_20 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_21) (concreteExtCall2_methodParts hcall_3 _) (concreteExtCall2_isFunction hcall_3 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_3) hp_25 (concreteExtCall2_methodParts hcall_4 _) (concreteExtCall2_isFunction hcall_4 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_4) hp_29

private def b_17_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime__fromtimestamp_code k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_math" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_17_thm : b_17_spec := by
  intro P f rt rt2 k_4 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime__fromtimestamp_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_4 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_18_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt2 : Rt) (rt10 : Rt) (rt15 : Rt) (k_2 : Val) (mod1 : Val) (m4 : Val) (g6 : Val) (callkw9 : Val) (arg0 : Val) (m12 : Val) (arg1 : Val) (call14 : Val) (kw8 : List String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_utcfromtimestamp_code k_2)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (∀ (fr : Frame), ConcreteExtImportName ext fr "warnings" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (mod1)) →
    (2 < f.fast.size) →
    (ConcreteMethodRead (rt2) (mod1) "warn" (m4)) →
    (ConcreteGlobalRead (rt2) f "DeprecationWarning" (g6)) →
    (kwNames (k_2) (rt2) = .ok kw8 (rt2)) →
    (ConcreteExtCall2 ext (m4) ((withSelf (.null) [.str "datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(t, datetime.UTC).", g6, Val.int 2])) (kw8) (rt2) (rt10) (callkw9)) →
    (rt10.pendingExc = .null) →
    (ConcreteMethodRead (rt10) (arg0) "_fromtimestamp" (m12)) →
    (ConcreteExtCall2 ext (m12) ((withSelf (.null) [arg1, .bool true, .none])) ([]) (rt10) (rt15) (call14)) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }
private theorem b_18_thm : b_18_spec := by
  intro P ext f rt rt2 rt10 rt15 k_2 mod1 m4 g6 callkw9 arg0 m12 arg1 call14 kw8 h0 hc hip hst hown hrec hexc hp_0 hp_1 him_2 hp_3 hgm_4 hlg_5 hp_6 hcall_0 hp_10 hgm_11 hcall_1 hp_15
  let rt3 := rt2
  let rt7 := rt3
  let rt11 := rt10
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_datetime_utcfromtimestamp_wp.2) P (concreteOMExt2 P ext) f rt rt2 rt3 rt7 rt10 rt11 rt15 k_2 mod1 m4 .null g6 callkw9 arg0 m12 .null arg1 call14 kw8
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 (fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx (him_2 fr)) hp_3 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_4) (concrete_loadGlobal_of_read _ _ _ _ hlg_5) hp_6 (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_10 (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_11) (concreteExtCall2_methodParts hcall_1 _) (concreteExtCall2_isFunction hcall_1 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_1) hp_15

private def b_19_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (res3 : Val) (a6 : Val) (res7 : Val) (res9 : Val) (a12 : Val) (res13 : Val) (res15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timedelta_total_seconds_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "days" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (a2) (.int (86400)) (res3)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "seconds" (a6)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res3) (a6) (res7)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 5 (res7) (.int (1000000)) (res9)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "microseconds" (a12)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 0 (res9) (a12) (res13)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 11 (res13) (.int (1000000)) (res15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 17) f none rt = .ok (res15) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_19_thm : b_19_spec := by
  intro P f rt arg0 a2 res3 a6 res7 res9 a12 res13 res15 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2 hga_3 hbo_4 hbo_5 hga_6 hbo_7 hbo_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  let rt5 := rt4
  let rt8 := rt5
  let rt10 := rt8
  let rt11 := rt10
  let rt14 := rt11
  let rt16 := rt14
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timedelta_total_seconds_wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 rt5 rt8 rt10 rt11 rt14 rt16 arg0 a2 res3 a6 res7 res9 a12 res13 res15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_5) (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_7) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_8)

private def b_20_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timezone___init_subclass___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TypeError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_20_thm : b_20_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__pydatetime_py_timezone___init_subclass___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_21_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib__strptime_py_LocaleTime___init___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "_getlang" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_21_thm : b_21_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib__strptime_py_LocaleTime___init___wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_22_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_body_encode_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[1]? = some arg1) →
    (ConcreteCompareErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) 18 (arg1) (Val.int 4) (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))
private theorem b_22_thm : b_22_spec := by
  intro P f rt rt2 arg1 ev1 h0 hc hip hst hown hrec hexc hp_0 hcme_1
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_quoprimime_py_body_encode_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg1 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_evalCompareOp_of_err P HostExt2.empty ctx _ _ _ _ _ _ hcme_1)

private def b_23_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_decode_rfc2231_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "split" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_23_thm : b_23_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_decode_rfc2231_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_24_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_unquote_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "len" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_24_thm : b_24_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_email_utils_py_unquote_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_25_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 : Val) (k_4 : Val) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7a.w7a_Lib_enum_py_bin_code k_3 k_4)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "__index__" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_25_thm : b_25_spec := by
  intro P f rt rt2 k_3 k_4 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave7a.w7a_Lib_enum_py_bin_wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 k_3 k_4 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_26_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt16 : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (g5 : Val) (call7 : Val) (a12 : Val) (a14 : Val) (fmt15 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py_InitVar___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "isinstance" (g1)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "type" (a4)) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "type" (g5)) →
    (ConcreteExtCall2 ext (g1) ((withSelf (.null) [a4, g5])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (call7)) →
    (rt8.pendingExc = .null) →
    (ConcreteTruthy (rt8) (call7) true) →
    (ConcreteAttrRead2 (rt8) (arg0) "type" (a12)) →
    (ConcreteAttrRead2 (rt8) (a12) "__name__" (a14)) →
    (1 < f.fast.size) →
    (∀ sv, (a14) ≠ .str sv) →
    (ConcreteExtFormat ext (a14) (.null) (rt8) (rt16) (fmt15)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str (String.join (([Val.str "dataclasses.InitVar[", fmt15, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }
private theorem b_26_thm : b_26_spec := by
  intro P ext f rt rt8 rt16 g1 arg0 a4 g5 call7 a12 a14 fmt15 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hga_2 hlg_3 hcall_0 hp_7 htr_8 hga_9 hga_10 hp_11 hp_12 hfm_13
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  let rt10 := rt8
  let rt11 := rt10
  let rt13 := rt11
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py_InitVar___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt16 g1 arg0 a4 g5 call7 a12 a14 fmt15
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (concrete_loadGlobal_of_read _ _ _ _ hlg_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) hp_11 hp_12 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_13)

private def b_27_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt8 : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt24 : Rt) (rt28 : Rt) (rt32 : Rt) (rt36 : Rt) (rt40 : Rt) (arg0 : Val) (a2 : Val) (a6 : Val) (a10 : Val) (a14 : Val) (a18 : Val) (a22 : Val) (a26 : Val) (a30 : Val) (a34 : Val) (a38 : Val) (cv3 : String) (cv7 : String) (cv11 : String) (cv15 : String) (cv19 : String) (cv23 : String) (cv27 : String) (cv31 : String) (cv35 : String) (cv39 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__DataclassParams___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "init" (a2)) →
    (ConcreteExtRepr ext (a2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (.str cv3)) →
    (ConcreteAttrRead2 (rt4) (arg0) "repr" (a6)) →
    (ConcreteExtRepr ext (a6) (rt4) (rt8) (.str cv7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "eq" (a10)) →
    (ConcreteExtRepr ext (a10) (rt8) (rt12) (.str cv11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "order" (a14)) →
    (ConcreteExtRepr ext (a14) (rt12) (rt16) (.str cv15)) →
    (ConcreteAttrRead2 (rt16) (arg0) "unsafe_hash" (a18)) →
    (ConcreteExtRepr ext (a18) (rt16) (rt20) (.str cv19)) →
    (ConcreteAttrRead2 (rt20) (arg0) "frozen" (a22)) →
    (ConcreteExtRepr ext (a22) (rt20) (rt24) (.str cv23)) →
    (ConcreteAttrRead2 (rt24) (arg0) "match_args" (a26)) →
    (ConcreteExtRepr ext (a26) (rt24) (rt28) (.str cv27)) →
    (ConcreteAttrRead2 (rt28) (arg0) "kw_only" (a30)) →
    (ConcreteExtRepr ext (a30) (rt28) (rt32) (.str cv31)) →
    (ConcreteAttrRead2 (rt32) (arg0) "slots" (a34)) →
    (ConcreteExtRepr ext (a34) (rt32) (rt36) (.str cv35)) →
    (ConcreteAttrRead2 (rt36) (arg0) "weakref_slot" (a38)) →
    (ConcreteExtRepr ext (a38) (rt36) (rt40) (.str cv39)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 55) f none rt = .ok (.str (String.join (([Val.str "_DataclassParams(init=", Val.str cv3, Val.str ",repr=", Val.str cv7, Val.str ",eq=", Val.str cv11, Val.str ",order=", Val.str cv15, Val.str ",unsafe_hash=", Val.str cv19, Val.str ",frozen=", Val.str cv23, Val.str ",match_args=", Val.str cv27, Val.str ",kw_only=", Val.str cv31, Val.str ",slots=", Val.str cv35, Val.str ",weakref_slot=", Val.str cv39, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }
private theorem b_27_thm : b_27_spec := by
  intro P ext f rt rt4 rt8 rt12 rt16 rt20 rt24 rt28 rt32 rt36 rt40 arg0 a2 a6 a10 a14 a18 a22 a26 a30 a34 a38 cv3 cv7 cv11 cv15 cv19 cv23 cv27 cv31 cv35 cv39 h0 hc hip hst hown hrec hexc hp_0 hga_1 hrp_2 hga_3 hrp_4 hga_5 hrp_6 hga_7 hrp_8 hga_9 hrp_10 hga_11 hrp_12 hga_13 hrp_14 hga_15 hrp_16 hga_17 hrp_18 hga_19 hrp_20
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
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__DataclassParams___repr___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt28 rt29 rt32 rt33 rt36 rt37 rt40 arg0 a2 a6 a10 a14 a18 a22 a26 a30 a34 a38 cv3 cv7 cv11 cv15 cv19 cv23 cv27 cv31 cv35 cv39
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_2) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_8) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_9) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_12) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_13) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_14) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_15) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_16) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_17) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_18) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_19) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_20)

private def b_28_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt4 : Rt) (rt6 : Rt) (rt8 : Rt) (arg0 : Val) (arg3 : Val) (fmt3 : Val) (arg1 : Val) (arg2 : Val) (fmt7 : Val) (cv5 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__field_assign_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (f.fast[1]? = some arg1) →
    (f.fast[2]? = some arg2) →
    (f.fast[3]? = some arg3) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) true) →
    (∀ sv, (arg3) ≠ .str sv) →
    (ConcreteExtFormat ext (arg3) (.null) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt4) (fmt3)) →
    (ConcreteExtRepr ext (arg1) (rt4) (rt6) (.str cv5)) →
    (∀ sv, (arg2) ≠ .str sv) →
    (ConcreteExtFormat ext (arg2) (.null) (rt6) (rt8) (fmt7)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 19) f none rt = .ok (.str (String.join (([Val.str "  __dataclass_builtins_object__.__setattr__(", fmt3, Val.str ",", Val.str cv5, Val.str ",", fmt7, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }
private theorem b_28_thm : b_28_spec := by
  intro P ext f rt rt4 rt6 rt8 arg0 arg3 fmt3 arg1 arg2 fmt7 cv5 h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 htr_4 hp_5 hfm_6 hrp_7 hp_8 hfm_9
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__field_assign_wp.2.1) P (concreteOMExt2 P ext) f rt rt2 rt4 rt6 rt8 arg0 arg3 fmt3 arg1 arg2 fmt7 cv5
  exact hw h0 hc hip hst hown hrec hexc hp_0 hp_1 hp_2 hp_3 (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_4) hp_5 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_6) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_7) hp_8 (fun ctx => concreteOMExt2_format_of_ext P ext ctx hfm_9)

private def b_29_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__hash_exception_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "TypeError" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_29_thm : b_29_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_dataclasses_py__hash_exception_wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_30_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___prepare___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteMethodErr ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) (arg0) "_check_for_existing_members_" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))
private theorem b_30_thm : b_30_spec := by
  intro P f rt rt2 arg0 ev1 h0 hc hip hst hown hrec hexc hp_0 hgme_1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___prepare___wp.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 arg0 ev1
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getMethod_of_err P HostExt2.empty ctx _ _ _ _ _ hgme_1)

private def b_31_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (g1 : Val) (arg0 : Val) (a4 : Val) (res5 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteGlobalRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) f "Flag" (g1)) →
    (g1 = .none) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__name__" (a4)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "<enum %r>") (a4) (res5)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 9) f none rt = .ok (res5) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_31_thm : b_31_spec := by
  intro P f rt g1 arg0 a4 res5 h0 hc hip hst hown hrec hexc hp_0 hlg_1 hp_2 hga_3 hbo_4
  let rt2 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt2
  let rt6 := rt3
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType___repr___wp.2.1) P (concreteOMExt2 P HostExt2.empty) f rt rt2 rt3 rt6 g1 arg0 a4 res5
  exact hw h0 hc hip hst hown hrec hexc hp_0 (concrete_loadGlobal_of_read _ _ _ _ hlg_1) hp_2 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_3) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_4)

private def b_32_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType__find_data_type__code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (ConcreteGlobalMiss ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt2) f "set" (ev1)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))
private theorem b_32_thm : b_32_spec := by
  intro P f rt rt2 ev1 h0 hc hip hst hown hrec hexc hlge_0
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_EnumType__find_data_type__wp) P (concreteOMExt2 P HostExt2.empty) f rt rt2 ev1
  exact hw h0 hc hip hst hown hrec hexc (concrete_loadGlobal_of_miss _ _ _ _ _ hlge_0)

private def b_33_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt12 : Rt) (rt16 : Rt) (rt20 : Rt) (rt22 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (a10 : Val) (a14 : Val) (a18 : Val) (call19 : Val) (cv11 : String) (cv15 : String) (cv21 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Enum___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "_value_repr_" (a4)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) true) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a8)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) "__name__" (a10)) →
    (ConcreteExtStr ext (a10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt12) (.str cv11)) →
    (ConcreteAttrRead2 (rt12) (arg0) "_name_" (a14)) →
    (ConcreteExtStr ext (a14) (rt12) (rt16) (.str cv15)) →
    (ConcreteAttrRead2 (rt16) (arg0) "_value_" (a18)) →
    (ConcreteExtCall2 ext (a4) ((withSelf (.null) [a18])) ([]) (rt16) (rt20) (call19)) →
    (rt20.pendingExc = .null) →
    (ConcreteExtStr ext (call19) (rt20) (rt22) (.str cv21)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 31) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv11, Val.str ".", Val.str cv15, Val.str ": ", Val.str cv21, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }
private theorem b_33_thm : b_33_spec := by
  intro P ext f rt rt12 rt16 rt20 rt22 arg0 a2 a4 a8 a10 a14 a18 call19 cv11 cv15 cv21 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 htr_3 hp_4 hga_5 hga_6 hst_7 hga_8 hst_9 hga_10 hcall_0 hp_14 hst_15
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt6 := rt3
  let rt7 := rt6
  let rt9 := rt7
  let rt13 := rt12
  let rt17 := rt16
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Enum___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt17 rt20 rt22 arg0 a2 a4 a8 a10 a14 a18 call19 cv11 cv15 cv21
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_3) hp_4 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_6) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_7) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_9) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_10) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_14 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_15)

private def b_34_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt6 : Rt) (rt10 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a8 : Val) (cv5 : String) (cv9 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Enum___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt6) (.str cv5)) →
    (ConcreteAttrRead2 (rt6) (arg0) "_name_" (a8)) →
    (ConcreteExtStr ext (a8) (rt6) (rt10) (.str cv9)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 14) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str ".", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }
private theorem b_34_thm : b_34_spec := by
  intro P ext f rt rt6 rt10 arg0 a2 a4 a8 cv5 cv9 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hst_3 hga_4 hst_5
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt7 := rt6
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Enum___str___wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt6 rt7 rt10 arg0 a2 a4 a8 cv5 cv9
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_3) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_5)

private def b_35_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt14 : Rt) (rt18 : Rt) (rt20 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a8 : Val) (a12 : Val) (a16 : Val) (call17 : Val) (cv13 : String) (cv19 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Flag___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a6)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a6) "_value_repr_" (a8)) →
    (ConcreteTruthy ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a8) true) →
    (2 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name_" (a12)) →
    (a12 = .none) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt14) (.str cv13)) →
    (ConcreteAttrRead2 (rt14) (arg0) "_value_" (a16)) →
    (ConcreteExtCall2 ext (a8) ((withSelf (.null) [a16])) ([]) (rt14) (rt18) (call17)) →
    (rt18.pendingExc = .null) →
    (ConcreteExtStr ext (call17) (rt18) (rt20) (.str cv19)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 32) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv13, Val.str ": ", Val.str cv19, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }
private theorem b_35_thm : b_35_spec := by
  intro P ext f rt rt14 rt18 rt20 arg0 a2 a4 a6 a8 a12 a16 call17 cv13 cv19 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hga_5 htr_6 hp_7 hga_8 hp_9 hst_10 hga_11 hcall_0 hp_15 hst_16
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt7 := rt5
  let rt10 := rt7
  let rt11 := rt10
  let rt15 := rt14
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Flag___repr___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt7 rt10 rt11 rt14 rt15 rt18 rt20 arg0 a2 a4 a6 a8 a12 a16 call17 cv13 cv19
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_5) (fun ctx => concreteOMExt2_isTrue_of_truthy P ext ctx _ _ _ htr_6) hp_7 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_8) hp_9 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_15 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_16)

private def b_36_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt8 : Rt) (rt12 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (a6 : Val) (a10 : Val) (cv7 : String) (cv11 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Flag___str___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__name__" (a4)) →
    (1 < f.fast.size) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "_name_" (a6)) →
    (a6 = .none) →
    (ConcreteExtStr ext (a4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt8) (.str cv7)) →
    (ConcreteAttrRead2 (rt8) (arg0) "_value_" (a10)) →
    (ConcreteExtRepr ext (a10) (rt8) (rt12) (.str cv11)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str (String.join (([Val.str cv7, Val.str "(", Val.str cv11, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }
private theorem b_36_thm : b_36_spec := by
  intro P ext f rt rt8 rt12 arg0 a2 a4 a6 a10 cv7 cv11 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hp_3 hga_4 hp_5 hst_6 hga_7 hrp_8
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt9 := rt8
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_Flag___str___wp.2.1) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt8 rt9 rt12 arg0 a2 a4 a6 a10 cv7 cv11
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) hp_3 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_4) hp_5 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_6) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_7) (fun ctx => concreteOMExt2_repr_of_ext P ext ctx hrp_8)

private def b_37_spec : Prop :=
  ∀ (P : Program) (f : Frame) (rt : Rt) (arg0 : Val) (a2 : Val) (res3 : Val),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_auto___repr___code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "value" (a2)) →
    (ConcreteBinOp2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) 6 (.str "auto(%r)") (a2) (res3)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P HostExt2.empty) (fuel + 7) f none rt = .ok (res3) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }
private theorem b_37_thm : b_37_spec := by
  intro P f rt arg0 a2 res3 h0 hc hip hst hown hrec hexc hp_0 hga_1 hbo_2
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt4 := rt1
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_auto___repr___wp.2) P (concreteOMExt2 P HostExt2.empty) f rt rt1 rt4 arg0 a2 res3
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P HostExt2.empty ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_binaryOp_of_op P HostExt2.empty ctx _ _ _ _ _ hbo_2)

private def b_38_spec : Prop :=
  ∀ (P : Program) (ext : HostExt2) (f : Frame) (rt : Rt) (rt9 : Rt) (rt13 : Rt) (rt17 : Rt) (arg0 : Val) (a2 : Val) (a4 : Val) (m6 : Val) (call8 : Val) (res10 : Val) (a15 : Val) (cv12 : String) (cv16 : String),
    (P[0]? = some WPDemo.trampolineCode) →
    (P[f.code]? = some (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_global_enum_repr_code)) →
    (f.instrPtr = 0) →
    (f.stack = []) →
    (f.owner = .thread) →
    (0 < rt.pyRecursionRemaining) →
    (rt.pendingExc = .null) →
    (f.fast[0]? = some arg0) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (arg0) "__class__" (a2)) →
    (ConcreteAttrRead2 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a2) "__module__" (a4)) →
    (ConcreteMethodRead ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (a4) "split" (m6)) →
    (ConcreteExtCall2 ext (m6) ((withSelf (.null) [.str "."])) ([]) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) (rt9) (call8)) →
    (rt9.pendingExc = .null) →
    (ConcreteBinOp2 (rt9) 26 (call8) (.int (-1)) (res10)) →
    (1 < f.fast.size) →
    (ConcreteExtStr ext (res10) (rt9) (rt13) (.str cv12)) →
    (ConcreteAttrRead2 (rt13) (arg0) "_name_" (a15)) →
    (ConcreteExtStr ext (a15) (rt13) (rt17) (.str cv16)) →
    ∀ fuel : Nat, evalFrame P (concreteOMExt2 P ext) (fuel + 21) f none rt = .ok (.str (String.join (([Val.str cv12, Val.str ".", Val.str cv16] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }
private theorem b_38_thm : b_38_spec := by
  intro P ext f rt rt9 rt13 rt17 arg0 a2 a4 m6 call8 res10 a15 cv12 cv16 h0 hc hip hst hown hrec hexc hp_0 hga_1 hga_2 hgm_3 hcall_0 hp_7 hbo_8 hp_9 hst_10 hga_11 hst_12
  let rt1 := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
  let rt3 := rt1
  let rt5 := rt3
  let rt11 := rt9
  let rt14 := rt13
  have hw := (PyLean.Bytecode.Wave7b.w7b_Lib_enum_py_global_enum_repr_wp.2) P (concreteOMExt2 P ext) f rt rt1 rt3 rt5 rt9 rt11 rt13 rt14 rt17 arg0 a2 a4 m6 .null call8 res10 a15 cv12 cv16
  exact hw h0 hc hip hst hown hrec hexc hp_0 (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_1) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_2) (fun ctx => concreteOMExt2_getMethod_of_read P ext ctx _ _ _ _ hgm_3) (concreteExtCall2_methodParts hcall_0 _) (concreteExtCall2_isFunction hcall_0 _) (fun ctx => concreteOMExt2_call_of_ext P ext ctx hcall_0) hp_7 (fun ctx => concreteOMExt2_binaryOp_of_op P ext ctx _ _ _ _ _ hbo_8) hp_9 (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_10) (fun ctx => concreteOMExt2_getAttr_of_read P ext ctx _ _ _ _ hga_11) (fun ctx => concreteOMExt2_str_of_ext P ext ctx hst_12)

private def chunk_0_spec : Prop := b_0_spec ∧ (b_1_spec ∧ (b_2_spec ∧ (b_3_spec ∧ (b_4_spec ∧ (b_5_spec ∧ (b_6_spec ∧ (b_7_spec ∧ (b_8_spec ∧ (b_9_spec ∧ (b_10_spec ∧ (b_11_spec ∧ (b_12_spec ∧ (b_13_spec ∧ (b_14_spec ∧ (b_15_spec ∧ (b_16_spec ∧ (b_17_spec ∧ (b_18_spec ∧ (b_19_spec)))))))))))))))))))
private theorem chunk_0_thm : chunk_0_spec := ⟨b_0_thm, ⟨b_1_thm, ⟨b_2_thm, ⟨b_3_thm, ⟨b_4_thm, ⟨b_5_thm, ⟨b_6_thm, ⟨b_7_thm, ⟨b_8_thm, ⟨b_9_thm, ⟨b_10_thm, ⟨b_11_thm, ⟨b_12_thm, ⟨b_13_thm, ⟨b_14_thm, ⟨b_15_thm, ⟨b_16_thm, ⟨b_17_thm, ⟨b_18_thm, b_19_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

private def chunk_1_spec : Prop := b_20_spec ∧ (b_21_spec ∧ (b_22_spec ∧ (b_23_spec ∧ (b_24_spec ∧ (b_25_spec ∧ (b_26_spec ∧ (b_27_spec ∧ (b_28_spec ∧ (b_29_spec ∧ (b_30_spec ∧ (b_31_spec ∧ (b_32_spec ∧ (b_33_spec ∧ (b_34_spec ∧ (b_35_spec ∧ (b_36_spec ∧ (b_37_spec ∧ (b_38_spec))))))))))))))))))
private theorem chunk_1_thm : chunk_1_spec := ⟨b_20_thm, ⟨b_21_thm, ⟨b_22_thm, ⟨b_23_thm, ⟨b_24_thm, ⟨b_25_thm, ⟨b_26_thm, ⟨b_27_thm, ⟨b_28_thm, ⟨b_29_thm, ⟨b_30_thm, ⟨b_31_thm, ⟨b_32_thm, ⟨b_33_thm, ⟨b_34_thm, ⟨b_35_thm, ⟨b_36_thm, ⟨b_37_thm, b_38_thm⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

def shard193_bridge_count : Nat := 39
def shard193_bridge_spec : Prop := chunk_0_spec ∧ (chunk_1_spec)
theorem shard193_bridge_thm : shard193_bridge_spec := ⟨chunk_0_thm, chunk_1_thm⟩

def entries : List Entry := [
  { id := "t2-lib-bridge-ext-shard-193"
    pyFile := "Lib/email/header.py"
    pyFns := ["libBridgesExt_shard_193"]
    statement := "ConcreteBridgeExt2 bridges for 39 real Lib functions (22 ok, 17 err; 20 pure, 19 HostExt2)"
    source := "lean/PyLean/Tier2/LibBridgesExt193.lean"
    status := .proven
    prop := ``shard193_bridge_spec
    thm := some ``shard193_bridge_thm }
]

end PyLean.Tier2.LibBridgesExt193
